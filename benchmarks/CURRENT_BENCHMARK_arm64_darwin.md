# nvarray full benchmark (arm64, darwin)

**2026-12-16 05:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.26× faster** · Average nvarray vs NumPy: **4.90× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 1,024 elements | 58.3 | 60.2 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 58.5 | 59.6 | 1.02× slower |
| exp **NumPy wins** | 1,024 elements | 2,752.1 | 2,800.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 58.5 | 59.2 | 1.01× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 58.5 | 59.0 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 38.0 | 38.1 | 1.00× slower |
| Output reuse: exp **NumPy wins** | 512 × 3, float64 | 3,968.8 | 3,979.2 | 1.00× slower |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 500.0 | 500.0 | same speed |
| Array protocol: len | 3 int64 elements | 38.0 | 38.0 | same speed |
| Output reuse: exp | 8 × 3, float64 | 304.2 | 304.1 | 1.00× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 10,016.7 | 9,925.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 209.2 | 207.1 | 1.01× faster |
| Output reuse: power | 512 × 3, float64 | 12,100.0 | 11,908.3 | 1.02× faster |
| Array method: reshape | 1,024 elements | 144.7 | 140.0 | 1.03× faster |
| Array protocol: reversed | 3 int64 elements | 207.4 | 194.4 | 1.07× faster |
| Array method: tobytes | 3 elements | 82.3 | 75.6 | 1.09× faster |
| Array method: tolist | 3 elements | 110.4 | 100.7 | 1.10× faster |
| Array method: tolist | 1,024 elements | 11,802.5 | 10,615.8 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 52,968.3 | 47,121.9 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 67,514.2 | 59,508.3 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 59,007.7 | 51,740.0 | 1.14× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,250.6 | 1,076.1 | 1.16× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 44,835.6 | 38,524.8 | 1.16× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,539.6 | 1,316.6 | 1.17× faster |
| Array method: transpose | 1,024 elements | 151.7 | 129.6 | 1.17× faster |
| Array method: transpose | 3 elements | 151.2 | 129.0 | 1.17× faster |
| Arguments: array copy | 8 × 3, float64 | 108.4 | 91.7 | 1.18× faster |
| Arguments: array copy | 512 × 3, float64 | 108.3 | 91.6 | 1.18× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,266.6 | 5,135.4 | 1.22× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 917.0 | 750.0 | 1.22× faster |
| Array method: reshape | 3 elements | 144.6 | 117.1 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 412.5 | 333.4 | 1.24× faster |
| Arguments: asarray copy | 8 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Arguments: asarray copy | 512 × 3, float64 | 108.3 | 87.5 | 1.24× faster |
| Array method: tolist.rows | 3 × 3 float64 | 170.0 | 135.6 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,743.8 | 5,275.0 | 1.28× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,675.0 | 8,339.6 | 1.28× faster |
| arcsinh | 1,024 elements | 7,265.0 | 5,582.5 | 1.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 22,042.0 | 16,917.0 | 1.30× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 134.8 | 103.3 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 758.3 | 575.0 | 1.32× faster |
| Array method: ravel | 3 elements | 98.4 | 74.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 98.4 | 74.0 | 1.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,292.0 | 16,750.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 116.6 | 87.5 | 1.33× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 14,956.3 | 11,083.3 | 1.35× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 14,987.5 | 11,085.5 | 1.35× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 15,177.1 | 11,154.1 | 1.36× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 709.0 | 520.5 | 1.36× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,477.0 | 1,079.4 | 1.37× faster |
| float64 | scalar 1,024 | 87.1 | 63.5 | 1.37× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 458.0 | 333.0 | 1.38× faster |
| zeros | 1,024 elements | 241.7 | 174.6 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 520.5 | 375.0 | 1.39× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 7,416.0 | 5,333.0 | 1.39× faster |
| float64 | scalar 3 | 86.5 | 61.9 | 1.40× faster |
| Arguments: transpose axes | 8 × 3, float64 | 329.2 | 225.0 | 1.46× faster |
| Arguments: transpose axes | 512 × 3, float64 | 329.2 | 225.0 | 1.46× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 1,708.0 | 1,167.0 | 1.46× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 458.0 | 312.5 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,041.0 | 1,382.4 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 320.9 | 216.7 | 1.48× faster |
| Output reuse: log10 | 8 × 3, float64 | 325.0 | 218.8 | 1.49× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 7,625.0 | 5,125.0 | 1.49× faster |
| Output reuse: log2 | 8 × 3, float64 | 316.7 | 212.5 | 1.49× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 500.0 | 333.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 7,520.5 | 5,000.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,735.4 | 2,481.2 | 1.51× faster |
| sqrt | 1,024 elements | 594.6 | 392.9 | 1.51× faster |
| nvarray | 1,024 elements | 242.2 | 158.9 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,333.4 | 873.0 | 1.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 904.2 | 591.6 | 1.53× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 542.0 | 354.5 | 1.53× faster |
| Output reuse: expm1 | 8 × 3, float64 | 312.5 | 204.2 | 1.53× faster |
| Output reuse: cos | 8 × 3, float64 | 308.3 | 200.0 | 1.54× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 583.0 | 375.0 | 1.55× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,166.0 | 750.0 | 1.55× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 583.5 | 375.0 | 1.56× faster |
| Output reuse: arctan | 8 × 3, float64 | 337.5 | 216.7 | 1.56× faster |
| Output reuse: sinh | 8 × 3, float64 | 325.0 | 208.4 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 312.5 | 200.0 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 1,729.5 | 1,104.5 | 1.57× faster |
| iterable | 3 elements | 92.7 | 59.2 | 1.57× faster |
| repeat | 1,024 elements | 1,288.5 | 821.2 | 1.57× faster |
| iterable | 1,024 elements | 92.9 | 59.2 | 1.57× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 7,750.0 | 4,937.5 | 1.57× faster |
| Output reuse: trunc | 512 × 3, float64 | 439.6 | 279.2 | 1.57× faster |
| Output reuse: arccos | 8 × 3, float64 | 341.7 | 216.6 | 1.58× faster |
| Output reuse: square | 512 × 3, float64 | 441.7 | 279.1 | 1.58× faster |
| Output reuse: log1p | 8 × 3, float64 | 350.0 | 220.9 | 1.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 9,625.0 | 6,062.5 | 1.59× faster |
| Output reuse: log | 512 × 3, float64 | 4,708.3 | 2,962.5 | 1.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,037.5 | 650.0 | 1.60× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,152.1 | 720.8 | 1.60× faster |
| Output reuse: cos | 512 × 3, float64 | 3,766.7 | 2,354.2 | 1.60× faster |
| maximum | 1,024 elements | 496.4 | 309.5 | 1.60× faster |
| empty | 1,024 elements | 145.2 | 90.2 | 1.61× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,041.5 | 645.5 | 1.61× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 9,375.0 | 5,791.0 | 1.62× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 541.0 | 334.0 | 1.62× faster |
| var | 1,024 elements | 5,180.6 | 3,196.7 | 1.62× faster |
| log | 1,024 elements | 3,248.5 | 2,000.2 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 325.0 | 200.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 1,863.8 | 1,144.6 | 1.63× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,070.9 | 1,266.6 | 1.64× faster |
| minimum | 1,024 elements | 497.3 | 304.1 | 1.64× faster |
| isnan | 1,024 elements | 386.7 | 233.1 | 1.66× faster |
| Output reuse: log2 | 512 × 3, float64 | 4,750.0 | 2,862.5 | 1.66× faster |
| array | 3 elements | 225.1 | 135.5 | 1.66× faster |
| isinf | 1,024 elements | 387.1 | 232.7 | 1.66× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 625.0 | 375.0 | 1.67× faster |
| Array method: copy | 1,024 elements | 334.3 | 200.5 | 1.67× faster |
| nvarray | 3 elements | 129.9 | 77.7 | 1.67× faster |
| sqrt out | 512 elements | 427.1 | 254.2 | 1.68× faster |
| var | 3 elements | 4,409.2 | 2,620.2 | 1.68× faster |
| Output reuse: invert | 512 × 3, int64 | 429.2 | 254.2 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 3,770.8 | 2,233.3 | 1.69× faster |
| Output reuse: arcsin | 8 × 3, float64 | 345.8 | 204.2 | 1.69× faster |
| empty | 3 elements | 119.6 | 70.6 | 1.69× faster |
| Output reuse: negative | 512 × 3, float64 | 445.8 | 262.5 | 1.70× faster |
| round.decimals | 1,024 elements | 1,954.2 | 1,147.9 | 1.70× faster |
| ndim | 1,024 elements | 120.0 | 70.4 | 1.70× faster |
| log2 | 1,024 elements | 3,302.3 | 1,936.9 | 1.70× faster |
| where(condition): 2d | 8 × 2 | 433.3 | 254.1 | 1.71× faster |
| Output reuse: abs | 512 × 3, float64 | 448.0 | 262.5 | 1.71× faster |
| ndim | 3 elements | 120.2 | 70.4 | 1.71× faster |
| Array method: flatten | 1,024 elements | 342.6 | 199.2 | 1.72× faster |
| around.decimals | 1,024 elements | 1,962.3 | 1,140.8 | 1.72× faster |
| zeros | 3 elements | 129.2 | 74.8 | 1.73× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 9,125.0 | 5,250.0 | 1.74× faster |
| frombuffer.writable | 1,024 elements | 142.9 | 82.1 | 1.74× faster |
| frombuffer.writable | 3 elements | 143.1 | 82.1 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,584.0 | 2,625.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 262.5 | 150.0 | 1.75× faster |
| Output reuse: rint | 512 × 3, float64 | 437.5 | 250.0 | 1.75× faster |
| Output reuse: log10 | 512 × 3, float64 | 5,200.0 | 2,960.5 | 1.76× faster |
| Arguments: empty like shape | 8 × 3, float64 | 270.9 | 154.2 | 1.76× faster |
| Output reuse: degrees | 8 × 3, float64 | 270.8 | 154.1 | 1.76× faster |
| trunc | 1,024 elements | 408.1 | 231.9 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 3,069.7 | 1,743.1 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,645.5 | 2,625.0 | 1.77× faster |
| Arguments: argsort descending | 512 × 3, float64 | 10,020.8 | 5,645.9 | 1.77× faster |
| Output reuse: power | 8 × 3, float64 | 577.1 | 325.0 | 1.78× faster |
| Output reuse: floor | 512 × 3, float64 | 437.5 | 245.8 | 1.78× faster |
| trunc | 3 elements | 238.3 | 133.5 | 1.79× faster |
| log10 | 1,024 elements | 3,574.4 | 2,000.6 | 1.79× faster |
| logical not | 1,024 elements | 640.0 | 358.0 | 1.79× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 723.0 | 404.2 | 1.79× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 10,375.0 | 5,791.0 | 1.79× faster |
| cos | 1,024 elements | 2,850.3 | 1,590.9 | 1.79× faster |
| Output reuse: ceil | 512 × 3, float64 | 441.7 | 245.9 | 1.80× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 750.0 | 417.0 | 1.80× faster |
| add | 1,024 elements | 457.6 | 253.9 | 1.80× faster |
| Output reuse: divide | 512 × 3, float64 | 683.3 | 379.1 | 1.80× faster |
| Output reuse: radians | 8 × 3, float64 | 270.8 | 150.0 | 1.81× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 10,083.5 | 5,583.5 | 1.81× faster |
| Array method: copy | 3 elements | 170.2 | 94.0 | 1.81× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 9,416.0 | 5,187.5 | 1.82× faster |
| multiply | 1,024 elements | 455.5 | 250.9 | 1.82× faster |
| Array method: flatten | 3 elements | 174.6 | 95.9 | 1.82× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,125.0 | 1,166.5 | 1.82× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 9,375.0 | 5,145.5 | 1.82× faster |
| subtract | 1,024 elements | 456.2 | 250.3 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 304.2 | 166.7 | 1.82× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 916.0 | 500.0 | 1.83× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 595.8 | 325.0 | 1.83× faster |
| concatenate | 1,024 elements | 701.5 | 382.1 | 1.84× faster |
| Output reuse: signbit | 512 × 3, float64 | 375.0 | 204.2 | 1.84× faster |
| sin | 1,024 elements | 2,772.6 | 1,509.3 | 1.84× faster |
| isfinite | 1,024 elements | 374.0 | 202.7 | 1.85× faster |
| square | 1,024 elements | 396.2 | 214.2 | 1.85× faster |
| fmax | 1,024 elements | 506.9 | 272.5 | 1.86× faster |
| mod | 3 elements | 269.1 | 143.7 | 1.87× faster |
| fmin | 1,024 elements | 509.4 | 271.9 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 625.0 | 333.0 | 1.88× faster |
| integer subtract | 1,024 elements, int64 | 463.4 | 246.7 | 1.88× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 12,291.0 | 6,541.0 | 1.88× faster |
| sin out | 8 elements | 266.7 | 141.6 | 1.88× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 816.7 | 433.3 | 1.88× faster |
| Output reuse: fmax | 512 × 3, float64 | 816.7 | 433.3 | 1.88× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 558.3 | 295.8 | 1.89× faster |
| remainder | 3 elements | 271.2 | 143.6 | 1.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 10,333.0 | 5,459.0 | 1.89× faster |
| Output reuse: fmin | 512 × 3, float64 | 820.8 | 433.4 | 1.89× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 820.8 | 433.3 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,583.0 | 2,416.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 312.5 | 164.6 | 1.90× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 792.0 | 417.0 | 1.90× faster |
| operator.right shift | 1,024 elements | 503.7 | 265.0 | 1.90× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 833.0 | 437.5 | 1.90× faster |
| Arguments: bincount weights | 8 elements | 350.0 | 183.4 | 1.91× faster |
| Arguments: empty like shape | 512 × 3, float64 | 302.1 | 158.3 | 1.91× faster |
| divide | 1,024 elements | 483.9 | 253.5 | 1.91× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,229.5 | 1,167.0 | 1.91× faster |
| right shift | 1,024 elements | 491.6 | 257.3 | 1.91× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 917.0 | 479.5 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 958.0 | 500.0 | 1.92× faster |
| true divide | 1,024 elements | 485.9 | 253.5 | 1.92× faster |
| fromiter | 3 elements | 347.5 | 181.2 | 1.92× faster |
| Output reuse: square | 8 × 3, float64 | 256.2 | 133.3 | 1.92× faster |
| Output reuse: tan | 512 × 3, float64 | 4,529.2 | 2,354.2 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,125.0 | 1,104.5 | 1.92× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,084.0 | 1,083.0 | 1.92× faster |
| fmin.different | 1,024 elements | 482.7 | 250.8 | 1.92× faster |
| rint | 1,024 elements | 399.8 | 206.5 | 1.94× faster |
| operator.left shift | 1,024 elements | 474.9 | 244.8 | 1.94× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,396.0 | 1,750.0 | 1.94× faster |
| sinh | 1,024 elements | 3,497.3 | 1,801.9 | 1.94× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 9,667.0 | 4,979.5 | 1.94× faster |
| bitwise or | 1,024 elements | 450.2 | 231.8 | 1.94× faster |
| bitwise and | 1,024 elements | 451.1 | 232.1 | 1.94× faster |
| integer multiply | 1,024 elements, int64 | 722.9 | 371.8 | 1.94× faster |
| bitwise xor | 1,024 elements | 451.7 | 232.0 | 1.95× faster |
| integer operator.matmul | 1,024 elements, int64 | 839.7 | 431.2 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,625.0 | 2,375.0 | 1.95× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 895.5 | 459.0 | 1.95× faster |
| left shift | 1,024 elements | 463.7 | 237.4 | 1.95× faster |
| Output reuse: expm1 | 512 × 3, float64 | 4,712.5 | 2,412.5 | 1.95× faster |
| bincount | 3 elements | 236.7 | 121.0 | 1.96× faster |
| size | 1,024 elements | 144.8 | 74.0 | 1.96× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,041.0 | 1,042.0 | 1.96× faster |
| expm1 | 1,024 elements | 3,234.0 | 1,645.0 | 1.97× faster |
| size | 3 elements | 145.2 | 73.8 | 1.97× faster |
| Output reuse: trunc | 8 × 3, float64 | 254.2 | 129.2 | 1.97× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 11,833.5 | 6,000.0 | 1.97× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,542.0 | 1,791.5 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,792.0 | 2,417.0 | 1.98× faster |
| arccos | 1,024 elements | 4,174.2 | 2,097.2 | 1.99× faster |
| integer operator.subtract | 1,024 elements, int64 | 478.9 | 240.1 | 1.99× faster |
| arange | 1,024 elements | 425.7 | 213.1 | 2.00× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,225.0 | 3,114.6 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,167.0 | 1,084.0 | 2.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 12,708.0 | 6,354.5 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,750.0 | 2,375.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 750.0 | 375.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 750.0 | 375.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 250.0 | 125.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 250.0 | 125.0 | 2.00× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 333.3 | 166.6 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 917.0 | 458.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 416.5 | 208.0 | 2.00× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 667.0 | 333.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 417.0 | 208.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 417.0 | 208.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 454.1 | 225.0 | 2.02× faster |
| where(condition): 2d | 512 × 2 | 4,435.5 | 2,195.9 | 2.02× faster |
| arcsinh | 3 elements | 251.9 | 124.6 | 2.02× faster |
| fabs | 3 elements | 236.5 | 116.7 | 2.03× faster |
| integer operator.multiply | 1,024 elements, int64 | 739.0 | 364.1 | 2.03× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 541.7 | 266.7 | 2.03× faster |
| empty like | 3 elements | 181.2 | 89.2 | 2.03× faster |
| Output reuse: isfinite | 512 × 3, float64 | 397.9 | 195.8 | 2.03× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 258.3 | 2.03× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 463.6 | 228.0 | 2.03× faster |
| Output reuse: concatenate | 8 × 3, float64 | 577.1 | 283.3 | 2.04× faster |
| copy | 1,024 elements | 444.8 | 218.1 | 2.04× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 464.8 | 227.9 | 2.04× faster |
| Output reuse: isnan | 512 × 3, float64 | 416.7 | 204.1 | 2.04× faster |
| Output reuse: isinf | 512 × 3, float64 | 416.7 | 204.1 | 2.04× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,042.0 | 1,000.0 | 2.04× faster |
| nanmin | 1,024 elements, finite/NaN | 1,620.8 | 790.0 | 2.05× faster |
| nanmax | 1,024 elements, finite/NaN | 1,627.9 | 793.1 | 2.05× faster |
| integer less | 1,024 elements, int64 | 429.5 | 209.1 | 2.05× faster |
| operator.xor | 1,024 elements | 467.5 | 227.6 | 2.05× faster |
| integer equal | 1,024 elements, int64 | 429.4 | 208.9 | 2.06× faster |
| integer negative | 1,024 elements, int64 | 404.0 | 196.5 | 2.06× faster |
| integer less equal | 1,024 elements, int64 | 430.0 | 209.1 | 2.06× faster |
| fmax | 3 elements | 268.1 | 130.2 | 2.06× faster |
| fmin | 3 elements | 268.3 | 130.2 | 2.06× faster |
| sin out | 512 elements | 1,770.8 | 858.3 | 2.06× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 13,333.5 | 6,459.0 | 2.06× faster |
| arctan | 1,024 elements | 3,982.3 | 1,926.5 | 2.07× faster |
| reshape | 1,024 elements | 406.5 | 196.5 | 2.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 5,483.4 | 2,650.0 | 2.07× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,850.0 | 2,825.0 | 2.07× faster |
| integer abs | 1,024 elements, int64 | 402.2 | 194.2 | 2.07× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 12,084.0 | 5,833.5 | 2.07× faster |
| signbit | 1,024 elements | 356.0 | 171.7 | 2.07× faster |
| integer greater | 1,024 elements, int64 | 433.4 | 209.0 | 2.07× faster |
| deg2rad | 3 elements | 227.3 | 109.6 | 2.07× faster |
| pow | 1,024 elements | 7,675.9 | 3,698.6 | 2.08× faster |
| power | 1,024 elements | 7,676.2 | 3,698.6 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,250.0 | 1,084.0 | 2.08× faster |
| integer greater equal | 1,024 elements, int64 | 434.7 | 209.0 | 2.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,041.0 | 979.5 | 2.08× faster |
| Array protocol: pickle | 3 int64 elements | 2,907.0 | 1,394.7 | 2.08× faster |
| floor divide | 3 elements | 268.9 | 128.9 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 958.0 | 2.09× faster |
| sqrt out | 8 elements | 243.8 | 116.7 | 2.09× faster |
| divmod | 1,024 elements | 5,249.2 | 2,511.6 | 2.09× faster |
| absolute | 1,024 elements | 411.0 | 196.4 | 2.09× faster |
| radians | 3 elements | 230.3 | 110.0 | 2.09× faster |
| divide | 3 elements | 251.3 | 120.0 | 2.09× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 875.0 | 417.0 | 2.10× faster |
| integer not equal | 1,024 elements, int64 | 440.3 | 209.5 | 2.10× faster |
| frombuffer | 3 elements | 160.8 | 76.5 | 2.10× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,667.0 | 791.5 | 2.11× faster |
| negative | 1,024 elements | 419.1 | 198.9 | 2.11× faster |
| frombuffer | 1,024 elements | 160.6 | 76.2 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 791.0 | 375.0 | 2.11× faster |
| arcsin | 3 elements | 241.5 | 114.4 | 2.11× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 375.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 375.0 | 2.11× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 375.0 | 2.11× faster |
| integer add | 3 elements, int64 | 252.1 | 119.2 | 2.11× faster |
| integer positive | 1,024 elements, int64 | 402.9 | 190.2 | 2.12× faster |
| arctan2 | 1,024 elements | 6,898.3 | 3,254.3 | 2.12× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 708.0 | 334.0 | 2.12× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 708.0 | 334.0 | 2.12× faster |
| true divide | 3 elements | 252.3 | 118.9 | 2.12× faster |
| Output reuse: sum | 512 × 3, float64 | 4,195.8 | 1,975.0 | 2.12× faster |
| integer operator.less equal | 1,024 elements, int64 | 445.4 | 209.3 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 229.3 | 107.7 | 2.13× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 709.0 | 333.0 | 2.13× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 709.0 | 333.0 | 2.13× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 709.0 | 333.0 | 2.13× faster |
| integer operator.less | 1,024 elements, int64 | 446.1 | 209.3 | 2.13× faster |
| Arguments: index range | 512 × 3, float64 | 16,852.0 | 7,906.3 | 2.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,042.0 | 958.0 | 2.13× faster |
| integer operator.equal | 1,024 elements, int64 | 446.0 | 209.2 | 2.13× faster |
| Output reuse: add | 512 × 3, float64 | 600.0 | 281.2 | 2.13× faster |
| abs | 1,024 elements | 417.0 | 195.4 | 2.13× faster |
| Output reuse: subtract | 512 × 3, float64 | 595.9 | 279.2 | 2.13× faster |
| logical or | 3 elements | 256.6 | 120.2 | 2.13× faster |
| Output reuse: remainder | 8 × 3, float64 | 525.0 | 245.8 | 2.14× faster |
| logical xor | 3 elements | 258.0 | 120.5 | 2.14× faster |
| integer add | 1,024 elements, int64 | 450.1 | 210.2 | 2.14× faster |
| Output reuse: multiply | 512 × 3, float64 | 597.9 | 279.2 | 2.14× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 750.0 | 350.0 | 2.14× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,395.5 | 1,583.0 | 2.14× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,779.2 | 829.2 | 2.15× faster |
| ceil | 1,024 elements | 403.8 | 188.0 | 2.15× faster |
| integer operator.add | 1,024 elements, int64 | 466.3 | 216.9 | 2.15× faster |
| integer operator.greater equal | 1,024 elements, int64 | 450.1 | 209.3 | 2.15× faster |
| integer operator.greater | 1,024 elements, int64 | 450.8 | 209.3 | 2.15× faster |
| concatenate | 3 elements | 385.8 | 179.0 | 2.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,416.0 | 1,583.0 | 2.16× faster |
| Array method: astype | 3 elements | 213.9 | 99.1 | 2.16× faster |
| floor | 1,024 elements | 402.1 | 186.1 | 2.16× faster |
| square | 3 elements | 232.3 | 107.5 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,459.0 | 5,291.5 | 2.17× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 13,583.0 | 6,270.5 | 2.17× faster |
| Output reuse: log1p | 512 × 3, float64 | 6,658.3 | 3,070.9 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,895.5 | 1,334.0 | 2.17× faster |
| log1p | 3 elements | 242.1 | 111.5 | 2.17× faster |
| bitwise invert | 1,024 elements | 406.3 | 186.9 | 2.17× faster |
| bitwise not | 1,024 elements | 405.6 | 186.5 | 2.17× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.3 | 209.7 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,250.0 | 5,167.0 | 2.18× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 459.0 | 2.18× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 354.2 | 162.5 | 2.18× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 458.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,188.0 | 4,208.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 1,583.0 | 2.18× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,375.0 | 4,291.5 | 2.18× faster |
| Arguments: reshape copy | 512 × 3, float64 | 883.3 | 404.2 | 2.19× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 391.7 | 179.2 | 2.19× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,917.0 | 1,334.0 | 2.19× faster |
| invert | 1,024 elements | 408.4 | 186.7 | 2.19× faster |
| integer maximum | 1,024 elements, int64 | 507.3 | 231.8 | 2.19× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 280.6 | 128.1 | 2.19× faster |
| integer absolute | 1,024 elements, int64 | 411.1 | 187.5 | 2.19× faster |
| integer operator.negative | 1,024 elements, int64 | 415.2 | 189.3 | 2.19× faster |
| integer minimum | 1,024 elements, int64 | 507.8 | 231.5 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,833.0 | 1,291.0 | 2.19× faster |
| sign | 1,024 elements | 980.2 | 446.6 | 2.19× faster |
| arctan | 3 elements | 242.3 | 110.0 | 2.20× faster |
| log1p | 1,024 elements | 4,583.7 | 2,074.8 | 2.21× faster |
| integer multiply | 3 elements, int64 | 254.3 | 115.1 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 9,583.0 | 4,334.0 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 199.6 | 90.2 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 258.3 | 116.7 | 2.21× faster |
| Output reuse: logical not | 8 × 3, float64 | 258.4 | 116.7 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 9,833.0 | 4,437.5 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 1,708.0 | 770.5 | 2.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 375.0 | 2.22× faster |
| integer subtract | 3 elements, int64 | 253.3 | 114.0 | 2.22× faster |
| sinh | 3 elements | 240.2 | 108.1 | 2.22× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 833.5 | 375.0 | 2.22× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 834.0 | 375.0 | 2.22× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 834.0 | 375.0 | 2.22× faster |
| rint | 3 elements | 232.3 | 104.4 | 2.23× faster |
| Array method: max | 1,024 elements | 472.1 | 212.1 | 2.23× faster |
| log | 3 elements | 240.6 | 107.7 | 2.23× faster |
| random.rand | 1,024 elements | 3,770.4 | 1,687.1 | 2.23× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 2,125.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,750.0 | 2,125.0 | 2.24× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,006.3 | 450.0 | 2.24× faster |
| integer floor divide | 1,024 elements, int64 | 1,596.5 | 713.5 | 2.24× faster |
| expm1 | 3 elements | 240.2 | 107.3 | 2.24× faster |
| tan | 1,024 elements | 3,561.9 | 1,591.1 | 2.24× faster |
| log2 | 3 elements | 239.8 | 107.1 | 2.24× faster |
| Array method: min | 1,024 elements | 473.1 | 211.0 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,500.0 | 5,125.0 | 2.24× faster |
| log10 | 3 elements | 240.8 | 107.3 | 2.24× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 375.0 | 167.0 | 2.25× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,750.0 | 5,229.5 | 2.25× faster |
| Output reuse: positive | 8 × 3, float64 | 262.5 | 116.7 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,000.0 | 2.25× faster |
| copysign | 3 elements | 259.0 | 115.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 750.0 | 333.0 | 2.25× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 750.0 | 333.0 | 2.25× faster |
| integer operator.positive | 1,024 elements, int64 | 420.2 | 186.4 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,208.5 | 4,958.0 | 2.26× faster |
| rad2deg | 3 elements | 230.1 | 101.7 | 2.26× faster |
| Output reuse: var | 512 × 3, float64 | 12,916.7 | 5,708.3 | 2.26× faster |
| empty like | 1,024 elements | 205.8 | 90.8 | 2.27× faster |
| exp | 3 elements | 238.1 | 105.0 | 2.27× faster |
| fmin.different | 3 elements | 245.6 | 108.3 | 2.27× faster |
| integer operator.absolute | 1,024 elements, int64 | 417.8 | 184.2 | 2.27× faster |
| Array method: all | 1,024 elements | 1,058.9 | 466.4 | 2.27× faster |
| operator.floordiv | 1,024 elements | 1,627.5 | 716.6 | 2.27× faster |
| degrees | 3 elements | 227.7 | 100.0 | 2.28× faster |
| logical and | 1,024 elements | 1,061.4 | 466.1 | 2.28× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 667.0 | 292.0 | 2.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,000.0 | 437.5 | 2.29× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 667.0 | 291.5 | 2.29× faster |
| operator.divmod | 3 elements | 606.9 | 264.9 | 2.29× faster |
| shape | 3 elements | 134.8 | 58.8 | 2.29× faster |
| integer true divide | 1,024 elements, int64 | 1,573.4 | 685.7 | 2.29× faster |
| integer pow | 3 elements, int64 | 254.3 | 110.7 | 2.30× faster |
| integer operator.invert | 1,024 elements, int64 | 415.8 | 181.0 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,208.0 | 4,875.0 | 2.30× faster |
| integer divide | 1,024 elements, int64 | 1,576.0 | 685.3 | 2.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,875.0 | 1,250.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,542.0 | 1,104.5 | 2.30× faster |
| integer divmod | 1,024 elements, int64 | 2,185.1 | 949.0 | 2.30× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 358.3 | 2.30× faster |
| shape | 1,024 elements | 135.4 | 58.8 | 2.30× faster |
| integer power | 3 elements, int64 | 254.3 | 110.4 | 2.30× faster |
| atleast 1d | 1,024 elements | 159.0 | 69.0 | 2.30× faster |
| operator.divmod | 1,024 elements | 2,244.4 | 973.0 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,834.0 | 5,125.0 | 2.31× faster |
| atleast 1d | 3 elements | 159.0 | 68.8 | 2.31× faster |
| vstack | 1,024 elements | 1,468.1 | 634.8 | 2.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,583.5 | 5,000.0 | 2.32× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,500.0 | 4,958.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 1,166.5 | 2.32× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 1,166.0 | 2.32× faster |
| signbit | 3 elements | 230.2 | 99.0 | 2.33× faster |
| Output reuse: sqrt | 8 × 3, float64 | 252.1 | 108.3 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 291.0 | 125.0 | 2.33× faster |
| Arguments: var correction | 512 × 3, float64 | 12,970.9 | 5,568.7 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 583.0 | 250.0 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 291.5 | 125.0 | 2.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 375.0 | 2.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 375.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 875.0 | 375.0 | 2.33× faster |
| Output reuse: sign | 8 × 3, float64 | 262.5 | 112.5 | 2.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 13,052.0 | 5,591.7 | 2.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 292.0 | 125.0 | 2.34× faster |
| integer divmod | 3 elements, int64 | 597.1 | 255.5 | 2.34× faster |
| Output reuse: floor | 8 × 3, float64 | 254.2 | 108.3 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,250.0 | 4,792.0 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,208.0 | 1,791.5 | 2.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 12,920.8 | 5,500.0 | 2.35× faster |
| Output reuse: std | 512 × 3, float64 | 13,445.8 | 5,720.9 | 2.35× faster |
| arctan2 | 3 elements | 268.0 | 113.9 | 2.35× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 1,750.0 | 2.36× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,594.2 | 676.3 | 2.36× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 792.0 | 334.0 | 2.37× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 792.0 | 334.0 | 2.37× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 791.5 | 333.5 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,770.5 | 1,167.0 | 2.37× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 791.5 | 333.0 | 2.38× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 792.0 | 333.0 | 2.38× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 333.0 | 2.38× faster |
| Arguments: tobytes order | 8 × 3, float64 | 258.3 | 108.3 | 2.39× faster |
| isnan | 3 elements | 235.2 | 98.5 | 2.39× faster |
| Output reuse: vecdot | 8 × 3, float64 | 587.5 | 245.8 | 2.39× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,235.4 | 516.6 | 2.39× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,792.0 | 1,167.0 | 2.39× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,167.0 | 4,667.0 | 2.39× faster |
| reshape | 3 elements | 415.2 | 173.3 | 2.40× faster |
| Output reuse: rint | 8 × 3, float64 | 250.0 | 104.2 | 2.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,000.0 | 833.0 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,958.0 | 3,729.5 | 2.40× faster |
| copy | 3 elements | 284.2 | 118.3 | 2.40× faster |
| interp.periodic | 1,024 elements | 22,165.0 | 9,220.8 | 2.40× faster |
| isfinite | 3 elements | 235.4 | 97.9 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,417.0 | 3,500.0 | 2.40× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,729.0 | 4,875.0 | 2.41× faster |
| left shift | 3 elements | 256.3 | 106.5 | 2.41× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,377.1 | 570.8 | 2.41× faster |
| Arguments: std correction | 512 × 3, float64 | 13,464.6 | 5,575.0 | 2.42× faster |
| isinf | 3 elements | 236.0 | 97.7 | 2.42× faster |
| right shift | 3 elements | 254.8 | 105.4 | 2.42× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,037.5 | 429.1 | 2.42× faster |
| Arguments: std ddof | 512 × 3, float64 | 13,541.7 | 5,595.9 | 2.42× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,183.4 | 902.1 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 272.0 | 112.3 | 2.42× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 292.0 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 709.0 | 292.0 | 2.43× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 8,854.0 | 3,645.5 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 8,604.0 | 3,542.0 | 2.43× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,083.5 | 4,562.5 | 2.43× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,541.0 | 4,750.0 | 2.43× faster |
| Arguments: std dtype | 512 × 3, float64 | 13,383.3 | 5,506.3 | 2.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 291.0 | 2.43× faster |
| 2D vector component-wise division | pre-existing rows | 259.8 | 106.7 | 2.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 291.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 1,729.5 | 709.0 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| Output reuse: isinf | 8 × 3, float64 | 254.2 | 104.2 | 2.44× faster |
| normalize | 1,024 elements | 1,479.1 | 606.0 | 2.44× faster |
| Output reuse: signbit | 8 × 3, float64 | 254.1 | 104.1 | 2.44× faster |
| 3D vector component-wise division | pre-existing rows | 267.7 | 109.4 | 2.45× faster |
| tan | 3 elements | 232.1 | 94.6 | 2.45× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 270.5 | 2.47× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 875.0 | 354.5 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,500.0 | 1,417.0 | 2.47× faster |
| sin | 3 elements | 231.0 | 93.5 | 2.47× faster |
| integer floor divide | 3 elements, int64 | 253.0 | 102.3 | 2.47× faster |
| Output reuse: isnan | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| Output reuse: isfinite | 8 × 3, float64 | 258.3 | 104.2 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,520.5 | 1,417.0 | 2.48× faster |
| copysign | 1,024 elements | 703.1 | 282.9 | 2.49× faster |
| integer operator.subtract | 3 elements, int64 | 266.4 | 107.1 | 2.49× faster |
| arccos | 3 elements | 236.1 | 94.9 | 2.49× faster |
| Arguments: interp period | 512 elements | 9,445.8 | 3,795.8 | 2.49× faster |
| hypot | 3 elements | 259.1 | 104.1 | 2.49× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 416.5 | 167.0 | 2.49× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,209.0 | 5,292.0 | 2.50× faster |
| integer mod | 3 elements, int64 | 253.5 | 101.5 | 2.50× faster |
| column stack | 1,024 elements | 1,868.5 | 748.1 | 2.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 416.0 | 166.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 625.0 | 250.0 | 2.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 625.0 | 250.0 | 2.50× faster |
| integer remainder | 3 elements, int64 | 253.8 | 101.5 | 2.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,083.0 | 833.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 333.0 | 2.50× faster |
| integer operator.multiply | 3 elements, int64 | 270.4 | 108.0 | 2.50× faster |
| unique: return counts | 512 elements | 7,322.9 | 2,920.8 | 2.51× faster |
| cos | 3 elements | 236.4 | 94.2 | 2.51× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 417.0 | 166.0 | 2.51× faster |
| count nonzero | 3 elements | 167.7 | 66.7 | 2.51× faster |
| unravel index | 3 elements | 467.9 | 185.8 | 2.52× faster |
| Output reuse: invert | 8 × 3, int64 | 252.1 | 100.0 | 2.52× faster |
| where(condition): 1d | 512 elements | 1,087.5 | 431.3 | 2.52× faster |
| logical not | 3 elements | 235.3 | 93.3 | 2.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 641.7 | 254.2 | 2.52× faster |
| atleast 2d | 1,024 elements | 301.5 | 119.0 | 2.53× faster |
| squared distance | 1,024 elements | 973.2 | 383.9 | 2.54× faster |
| logical and | 3 elements | 260.9 | 102.9 | 2.54× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 5,937.5 | 2,333.5 | 2.54× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,334.0 | 917.0 | 2.55× faster |
| Output reuse: clip | 512 × 3, float64 | 2,241.7 | 879.1 | 2.55× faster |
| atleast 2d | 3 elements | 302.3 | 118.5 | 2.55× faster |
| integer maximum | 3 elements, int64 | 253.0 | 99.1 | 2.55× faster |
| bitwise or | 3 elements | 256.6 | 100.5 | 2.55× faster |
| bitwise and | 3 elements | 256.3 | 100.2 | 2.56× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.8 | 575.0 | 2.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 645.8 | 252.1 | 2.56× faster |
| bitwise xor | 3 elements | 257.0 | 100.3 | 2.56× faster |
| positive | 3 elements | 233.2 | 91.0 | 2.56× faster |
| nonzero | 3 elements | 340.8 | 132.9 | 2.56× faster |
| integer operator.power | 3 elements, int64 | 266.3 | 103.8 | 2.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 750.0 | 292.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 750.0 | 292.0 | 2.57× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,250.0 | 875.0 | 2.57× faster |
| Output reuse: left shift | 512 × 3, int64 | 654.2 | 254.2 | 2.57× faster |
| integer minimum | 3 elements, int64 | 254.3 | 98.8 | 2.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,042.0 | 792.0 | 2.58× faster |
| isscalar | 3 elements | 467.3 | 181.0 | 2.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 645.5 | 250.0 | 2.58× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 591.7 | 229.1 | 2.58× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 645.8 | 250.0 | 2.58× faster |
| integer positive | 3 elements, int64 | 231.9 | 89.7 | 2.59× faster |
| sign | 3 elements | 237.5 | 91.8 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 541.5 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 541.5 | 209.0 | 2.59× faster |
| integer negative | 3 elements, int64 | 229.1 | 88.4 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 542.0 | 209.0 | 2.59× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 542.0 | 209.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,270.5 | 875.0 | 2.59× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 12,979.5 | 5,000.0 | 2.60× faster |
| integer absolute | 3 elements, int64 | 228.6 | 88.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,167.0 | 834.0 | 2.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 650.0 | 250.0 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,604.5 | 1,770.5 | 2.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,437.5 | 5,166.5 | 2.60× faster |
| integer abs | 3 elements, int64 | 229.4 | 88.1 | 2.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,062.5 | 792.0 | 2.60× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 368.8 | 141.6 | 2.60× faster |
| isscalar | 1,024 elements | 467.9 | 179.6 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 13,479.5 | 5,166.0 | 2.61× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 270.5 | 2.62× faster |
| Arguments: reshape copy | 8 × 3, float64 | 687.5 | 262.5 | 2.62× faster |
| result type | 3 elements | 134.1 | 51.2 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,292.0 | 875.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 875.0 | 334.0 | 2.62× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 437.5 | 167.0 | 2.62× faster |
| Output reuse: fmax | 8 × 3, float64 | 404.2 | 154.2 | 2.62× faster |
| result type | 1,024 elements | 134.3 | 51.2 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 1,750.0 | 667.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,500.0 | 4,000.0 | 2.62× faster |
| bitwise not | 3 elements | 230.8 | 87.9 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 13,250.0 | 5,042.0 | 2.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,708.0 | 1,791.0 | 2.63× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,083.5 | 792.0 | 2.63× faster |
| Arguments: astype dtype | 8 × 3, float64 | 241.7 | 91.7 | 2.64× faster |
| operator.right shift | 3 elements | 270.2 | 102.5 | 2.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 770.5 | 292.0 | 2.64× faster |
| Output reuse: fabs | 8 × 3, float64 | 275.0 | 104.2 | 2.64× faster |
| integer not equal | 3 elements, int64 | 254.7 | 96.5 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 12,833.0 | 4,854.5 | 2.64× faster |
| Output reuse: mean | 512 × 3, float64 | 5,229.2 | 1,975.0 | 2.65× faster |
| integer less | 3 elements, int64 | 255.3 | 96.4 | 2.65× faster |
| integer less equal | 3 elements, int64 | 254.7 | 96.1 | 2.65× faster |
| integer equal | 3 elements, int64 | 255.0 | 96.1 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 9,958.5 | 3,750.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,292.0 | 3,875.0 | 2.66× faster |
| linalg.norm | 1,024 elements | 824.3 | 310.1 | 2.66× faster |
| invert | 3 elements | 233.7 | 87.9 | 2.66× faster |
| integer greater equal | 3 elements, int64 | 256.3 | 96.4 | 2.66× faster |
| integer remainder | 1,024 elements, int64 | 1,787.3 | 672.0 | 2.66× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,979.0 | 3,375.0 | 2.66× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 410.4 | 154.2 | 2.66× faster |
| bitwise invert | 3 elements | 233.7 | 87.8 | 2.66× faster |
| count nonzero | 1,024 elements | 512.1 | 192.3 | 2.66× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 250.0 | 2.66× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 250.0 | 2.67× faster |
| arcsin | 1,024 elements | 4,509.4 | 1,690.8 | 2.67× faster |
| operator.left shift | 3 elements | 271.6 | 101.8 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 250.0 | 2.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 250.0 | 2.67× faster |
| in-place power | 1,024 elements | 667.0 | 250.0 | 2.67× faster |
| diag | 32 elements | 883.3 | 330.8 | 2.67× faster |
| unravel index | 1,024 elements | 1,891.0 | 707.9 | 2.67× faster |
| integer greater | 3 elements, int64 | 256.0 | 95.8 | 2.67× faster |
| integer mod | 1,024 elements, int64 | 1,790.8 | 669.9 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 9,917.0 | 3,708.0 | 2.67× faster |
| integer power | 1,024 elements, int64 | 1,782.7 | 666.4 | 2.68× faster |
| searchsorted | 1,024 elements | 8,116.5 | 3,033.3 | 2.68× faster |
| maximum | 3 elements | 260.5 | 97.1 | 2.68× faster |
| integer pow | 1,024 elements, int64 | 1,781.7 | 663.4 | 2.69× faster |
| integer operator.power | 1,024 elements, int64 | 1,801.0 | 670.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,750.0 | 3,250.0 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 404.2 | 150.0 | 2.69× faster |
| minimum | 3 elements | 260.5 | 96.5 | 2.70× faster |
| transpose | 1 × 3 | 260.8 | 96.5 | 2.70× faster |
| less equal | 3 elements | 263.0 | 97.3 | 2.70× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 406.3 | 150.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 791.0 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 292.0 | 2.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 292.0 | 2.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 792.0 | 292.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 292.0 | 2.71× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,375.0 | 875.0 | 2.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 875.0 | 2.71× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 791.0 | 291.0 | 2.72× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 791.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,479.0 | 4,958.0 | 2.72× faster |
| greater | 3 elements | 260.5 | 95.8 | 2.72× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 291.0 | 2.72× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 792.0 | 291.0 | 2.72× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 291.0 | 2.72× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,583.0 | 4,250.0 | 2.73× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,754.2 | 2,477.1 | 2.73× faster |
| integer operator.remainder | 3 elements, int64 | 265.6 | 97.4 | 2.73× faster |
| Output reuse: maximum | 512 × 3, float64 | 966.7 | 354.2 | 2.73× faster |
| greater equal | 3 elements | 263.1 | 96.4 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 8,416.0 | 3,083.5 | 2.73× faster |
| less | 3 elements | 262.6 | 96.2 | 2.73× faster |
| operator.floordiv | 3 elements | 266.7 | 97.7 | 2.73× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,833.0 | 4,334.0 | 2.73× faster |
| around.decimals | 3 elements | 1,418.5 | 517.9 | 2.74× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 2,625.0 | 958.0 | 2.74× faster |
| negative | 3 elements | 230.5 | 84.1 | 2.74× faster |
| Output reuse: minimum | 512 × 3, float64 | 970.8 | 354.2 | 2.74× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 458.0 | 167.0 | 2.74× faster |
| Array method: sum | 1,024 elements | 575.1 | 209.5 | 2.75× faster |
| equal | 3 elements | 264.0 | 96.1 | 2.75× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,666.0 | 1,333.5 | 2.75× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 687.5 | 250.0 | 2.75× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 687.5 | 250.0 | 2.75× faster |
| not equal | 3 elements | 264.4 | 96.1 | 2.75× faster |
| transpose | 16 × 64 | 265.6 | 96.5 | 2.75× faster |
| arange | 3 elements | 257.7 | 93.6 | 2.75× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,837.0 | 666.8 | 2.75× faster |
| diagonal | 32 × 32 | 402.9 | 146.2 | 2.76× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 166.0 | 2.77× faster |
| pow | 3 elements | 273.5 | 98.9 | 2.77× faster |
| flip | 1,024 elements | 270.4 | 97.7 | 2.77× faster |
| bool | scalar 1,024 | 162.5 | 58.7 | 2.77× faster |
| power | 3 elements | 273.8 | 98.9 | 2.77× faster |
| Arguments: tobytes order | 512 × 3, float64 | 877.1 | 316.7 | 2.77× faster |
| sqrt | 3 elements | 227.4 | 82.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 13,292.0 | 4,792.0 | 2.77× faster |
| 3D vector absolute value | pre-existing rows | 231.6 | 83.4 | 2.78× faster |
| diagonal | 1 × 3 | 406.0 | 146.2 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 2,666.0 | 959.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 812.5 | 292.0 | 2.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 812.5 | 292.0 | 2.78× faster |
| column stack | 3 elements | 1,077.3 | 387.1 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,716.7 | 616.7 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 12,896.0 | 4,625.0 | 2.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 583.0 | 209.0 | 2.79× faster |
| integer operator.not equal | 3 elements, int64 | 270.1 | 96.8 | 2.79× faster |
| vstack | 3 elements | 1,144.2 | 409.8 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 8,500.0 | 3,042.0 | 2.79× faster |
| flip | 3 elements | 272.5 | 97.5 | 2.79× faster |
| integer operator.less | 3 elements, int64 | 270.7 | 96.8 | 2.80× faster |
| integer operator.equal | 3 elements, int64 | 270.0 | 96.5 | 2.80× faster |
| integer operator.less equal | 3 elements, int64 | 270.0 | 96.4 | 2.80× faster |
| integer operator.greater equal | 3 elements, int64 | 271.2 | 96.8 | 2.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 583.0 | 208.0 | 2.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 583.0 | 208.0 | 2.80× faster |
| round.decimals | 3 elements | 1,426.3 | 508.5 | 2.80× faster |
| Output reuse: copysign | 8 × 3, float64 | 397.9 | 141.7 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,733.3 | 616.7 | 2.81× faster |
| ix  | 1,024 elements | 1,296.4 | 461.1 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 917.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 916.5 | 2.82× faster |
| 2D vector absolute value | pre-existing rows | 234.9 | 83.3 | 2.82× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.7 | 95.6 | 2.82× faster |
| integer operator.greater | 3 elements, int64 | 271.6 | 96.1 | 2.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,416.0 | 1,208.0 | 2.83× faster |
| abs | 3 elements | 235.3 | 83.2 | 2.83× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.0 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.0 | 250.0 | 2.83× faster |
| Arguments: bincount weights | 512 elements | 1,629.2 | 575.0 | 2.83× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 991.7 | 350.0 | 2.83× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 250.0 | 2.83× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 708.5 | 250.0 | 2.83× faster |
| absolute | 3 elements | 236.1 | 83.3 | 2.83× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 709.0 | 250.0 | 2.84× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 709.0 | 250.0 | 2.84× faster |
| operator.xor | 3 elements | 274.1 | 96.6 | 2.84× faster |
| integer operator.negative | 3 elements, int64 | 239.8 | 84.5 | 2.84× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,604.0 | 917.0 | 2.84× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,058.3 | 722.9 | 2.85× faster |
| Output reuse: divide | 8 × 3, float64 | 391.7 | 137.5 | 2.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 833.5 | 292.0 | 2.85× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 833.0 | 291.5 | 2.86× faster |
| bool | scalar 3 | 163.8 | 57.3 | 2.86× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 3,459.0 | 1,209.0 | 2.86× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 833.0 | 291.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 917.0 | 2.86× faster |
| integer operator.positive | 3 elements, int64 | 242.7 | 84.7 | 2.87× faster |
| Output reuse: add | 8 × 3, float64 | 400.0 | 139.5 | 2.87× faster |
| integer operator.bitwise and | 3 elements, int64 | 273.2 | 95.2 | 2.87× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 479.5 | 167.0 | 2.87× faster |
| floor divide | 1,024 elements | 5,155.2 | 1,793.5 | 2.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,875.0 | 1,000.0 | 2.88× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 2,875.0 | 1,000.0 | 2.88× faster |
| Array method: astype | 1,024 elements | 650.5 | 226.2 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 13,187.5 | 4,583.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 666.0 | 2.88× faster |
| 2D vector unary plus | pre-existing rows | 244.4 | 84.7 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,166.0 | 750.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,166.0 | 750.0 | 2.89× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 479.5 | 166.0 | 2.89× faster |
| 3D vector unary plus | pre-existing rows | 245.6 | 85.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,291.0 | 792.0 | 2.89× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,292.0 | 792.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,916.5 | 4,458.5 | 2.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,208.0 | 2.90× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,402.1 | 483.4 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,417.0 | 833.0 | 2.90× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,417.0 | 833.0 | 2.90× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 229.5 | 2.90× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 237.9 | 81.9 | 2.90× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 229.5 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 917.0 | 2.91× faster |
| Output reuse: subtract | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 400.0 | 137.5 | 2.91× faster |
| take | 1,024 elements | 2,897.5 | 995.8 | 2.91× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,187.5 | 750.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,250.0 | 4,542.0 | 2.92× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,441.7 | 1,179.2 | 2.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 791.0 | 270.5 | 2.92× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 854.5 | 292.0 | 2.93× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 270.5 | 2.93× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,037.5 | 354.2 | 2.93× faster |
| matmul | 1,024 elements | 659.5 | 225.0 | 2.93× faster |
| stack | 1,024 elements | 1,583.5 | 539.6 | 2.93× faster |
| squeeze | 1 × 3 | 193.8 | 66.0 | 2.94× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,084.0 | 708.5 | 2.94× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,875.0 | 4,375.0 | 2.94× faster |
| integer operator.invert | 3 elements, int64 | 242.6 | 82.4 | 2.94× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,208.5 | 750.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,333.0 | 792.0 | 2.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,333.0 | 792.0 | 2.95× faster |
| Arguments: index range | 8 × 3, float64 | 1,264.6 | 429.2 | 2.95× faster |
| Output reuse: divmod | 512 × 3, float64 | 8,110.4 | 2,750.0 | 2.95× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.0 | 875.0 | 2.95× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,808.4 | 612.5 | 2.95× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 917.0 | 2.95× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,687.5 | 4,291.0 | 2.96× faster |
| random.uniform | 1,024 elements | 5,105.4 | 1,724.4 | 2.96× faster |
| frombuffer.offset | 1,024 elements | 317.1 | 107.1 | 2.96× faster |
| ix  | 3 elements | 1,293.1 | 436.1 | 2.97× faster |
| fliplr | 1,024 elements | 228.3 | 76.9 | 2.97× faster |
| Output reuse: minimum | 8 × 3, float64 | 408.4 | 137.5 | 2.97× faster |
| floor | 3 elements | 230.7 | 77.6 | 2.97× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,416.0 | 812.5 | 2.97× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,291.5 | 770.5 | 2.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,354.0 | 791.5 | 2.97× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 1,637.5 | 550.0 | 2.98× faster |
| frombuffer.offset | 3 elements | 318.3 | 106.9 | 2.98× faster |
| Arguments: searchsorted right | 512 elements | 658.3 | 220.9 | 2.98× faster |
| fliplr | 3 elements | 229.4 | 76.9 | 2.98× faster |
| dot | 1,024 elements | 505.2 | 169.1 | 2.99× faster |
| integer operator.absolute | 3 elements, int64 | 241.5 | 80.7 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 500.0 | 167.0 | 2.99× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,375.0 | 1,792.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,250.0 | 750.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 875.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 250.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 750.0 | 250.0 | 3.00× faster |
| ceil | 3 elements | 233.4 | 77.7 | 3.00× faster |
| array | 1,024 elements | 20,032.5 | 6,668.0 | 3.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 500.0 | 166.0 | 3.01× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 1,658.3 | 550.0 | 3.02× faster |
| diag | 3 elements | 645.0 | 213.5 | 3.02× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 737.5 | 243.8 | 3.03× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 958.3 | 316.7 | 3.03× faster |
| diff | 1,024 elements | 1,312.7 | 433.7 | 3.03× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,395.5 | 459.0 | 3.04× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,741.7 | 1,558.3 | 3.04× faster |
| eye | 32 × 32 | 955.4 | 313.7 | 3.05× faster |
| variable-count repeat | 512 elements, int64, reversed | 9,770.5 | 3,208.0 | 3.05× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,018.7 | 3,945.9 | 3.05× faster |
| Output reuse: round | 512 × 3, float64 | 812.5 | 266.7 | 3.05× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,395.5 | 458.0 | 3.05× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,667.0 | 875.0 | 3.05× faster |
| broadcast arrays | 3 elements | 744.4 | 244.2 | 3.05× faster |
| variable-count repeat | 512 elements, float64, contiguous | 9,417.0 | 3,084.0 | 3.05× faster |
| variable-count repeat | 512 elements, int64, contiguous | 9,417.0 | 3,083.5 | 3.05× faster |
| broadcast arrays | 1,024 elements | 743.7 | 243.5 | 3.05× faster |
| Output reuse: maximum | 8 × 3, float64 | 408.3 | 133.4 | 3.06× faster |
| Array method: max | 3 elements | 377.6 | 123.2 | 3.06× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,875.0 | 937.5 | 3.07× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,514.5 | 493.7 | 3.07× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 708.3 | 3.07× faster |
| variable-count repeat | 8 elements, float64, reversed | 895.5 | 291.5 | 3.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 2,562.5 | 833.5 | 3.07× faster |
| array equiv | 3 elements | 914.0 | 297.1 | 3.08× faster |
| variable-count repeat | 512 elements, float64, reversed | 9,750.0 | 3,166.0 | 3.08× faster |
| Output reuse: positive | 512 × 3, float64 | 795.8 | 258.4 | 3.08× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,541.0 | 500.0 | 3.08× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 770.5 | 250.0 | 3.08× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,108.3 | 683.3 | 3.09× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 2,833.0 | 917.0 | 3.09× faster |
| Output reuse: logical not | 512 × 3, float64 | 800.0 | 258.3 | 3.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 645.5 | 208.0 | 3.10× faster |
| add | 3 elements | 259.9 | 83.7 | 3.11× faster |
| determinant | 32 × 32 | 4,854.7 | 1,558.5 | 3.11× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,000.0 | 320.8 | 3.12× faster |
| Array method: min | 3 elements | 379.4 | 121.7 | 3.12× faster |
| Array method: prod | 3 elements | 437.9 | 140.2 | 3.12× faster |
| Arguments: ones like shape | 512 × 3, float64 | 950.0 | 304.1 | 3.12× faster |
| Arguments: full like shape | 512 × 3, float64 | 964.6 | 308.3 | 3.13× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,104.1 | 670.9 | 3.14× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,875.0 | 916.0 | 3.14× faster |
| Arguments: unique equal nan | 512 elements | 7,429.2 | 2,366.7 | 3.14× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,583.0 | 1,458.5 | 3.14× faster |
| linalg.det | 32 × 32 | 4,907.8 | 1,560.2 | 3.15× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,375.0 | 1,708.5 | 3.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,625.0 | 834.0 | 3.15× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 2,625.0 | 833.0 | 3.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,212.5 | 1,970.8 | 3.15× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,116.7 | 354.1 | 3.15× faster |
| inner | 1,024 elements | 611.2 | 193.7 | 3.16× faster |
| hypot | 1,024 elements | 2,275.7 | 719.5 | 3.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.0 | 250.0 | 3.16× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 791.0 | 250.0 | 3.16× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 791.5 | 250.0 | 3.17× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 791.5 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 791.5 | 250.0 | 3.17× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,375.0 | 750.0 | 3.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 792.0 | 250.0 | 3.17× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 792.0 | 250.0 | 3.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 792.0 | 250.0 | 3.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,625.0 | 1,459.0 | 3.17× faster |
| flatnonzero | 3 elements | 581.5 | 182.9 | 3.18× faster |
| distance | 1,024 elements | 1,307.7 | 411.2 | 3.18× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 954.1 | 300.0 | 3.18× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,917.0 | 917.0 | 3.18× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.0 | 209.0 | 3.19× faster |
| sort | 3 elements, non-monotonic | 525.4 | 164.8 | 3.19× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 875.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 209.0 | 3.19× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 209.0 | 3.19× faster |
| Arguments: take clip | 8 × 3, float64 | 733.3 | 229.2 | 3.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,000.0 | 625.0 | 3.20× faster |
| in-place bitwise and | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise or | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place left shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| in-place right shift | 1,024 elements | 666.0 | 208.0 | 3.20× faster |
| not equal | 1,024 elements | 672.1 | 209.9 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 208.0 | 3.20× faster |
| less | 1,024 elements | 670.2 | 209.0 | 3.21× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 208.0 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,229.0 | 4,125.0 | 3.21× faster |
| less equal | 1,024 elements | 671.5 | 209.0 | 3.21× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 583.5 | 3.21× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,979.5 | 2,792.0 | 3.22× faster |
| equal | 1,024 elements | 673.6 | 209.3 | 3.22× faster |
| positive | 1,024 elements | 633.9 | 196.9 | 3.22× faster |
| greater equal | 1,024 elements | 673.2 | 209.1 | 3.22× faster |
| greater | 1,024 elements | 673.1 | 209.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 9,000.0 | 2,792.0 | 3.22× faster |
| Output reuse: vecdot | 512 × 3, float64 | 3,291.7 | 1,020.8 | 3.22× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,958.5 | 917.0 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,959.0 | 917.0 | 3.23× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 875.0 | 3.24× faster |
| in-place power | 3 elements | 270.5 | 83.5 | 3.24× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,687.5 | 520.5 | 3.24× faster |
| logical xor | 1,024 elements | 974.9 | 300.7 | 3.24× faster |
| 3D vector negation | pre-existing rows | 247.3 | 76.2 | 3.25× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,641.6 | 812.5 | 3.25× faster |
| multiply | 3 elements | 257.9 | 79.2 | 3.26× faster |
| squared length | 1,024 elements | 521.5 | 160.1 | 3.26× faster |
| moveaxis | 1 × 3 | 1,549.4 | 475.0 | 3.26× faster |
| subtract | 3 elements | 258.5 | 79.2 | 3.26× faster |
| moveaxis | 16 × 64 | 1,551.0 | 475.2 | 3.26× faster |
| Output reuse: clip | 8 × 3, float64 | 1,210.4 | 370.8 | 3.26× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 542.0 | 166.0 | 3.27× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 542.0 | 166.0 | 3.27× faster |
| cumprod | 1,024 elements | 4,392.0 | 1,344.9 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 459.0 | 3.27× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 750.0 | 229.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 917.0 | 3.27× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 458.0 | 3.28× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,750.0 | 2,667.0 | 3.28× faster |
| 2D vector negation | pre-existing rows | 247.5 | 75.4 | 3.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,917.0 | 584.0 | 3.28× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 958.5 | 292.0 | 3.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,729.0 | 3,875.0 | 3.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,041.5 | 3,959.0 | 3.29× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 8,792.0 | 2,666.5 | 3.30× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 834.0 | 3.30× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,168.8 | 1,564.6 | 3.30× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,241.7 | 375.0 | 3.31× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,708.5 | 3,833.0 | 3.32× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 979.5 | 3.32× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 2,708.0 | 3.32× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 833.0 | 250.0 | 3.33× faster |
| eye | 2 × 2 | 654.8 | 196.5 | 3.33× faster |
| hstack | 1,024 elements | 1,155.8 | 345.6 | 3.34× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.0 | 834.0 | 3.35× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,812.5 | 541.5 | 3.35× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,812.5 | 541.0 | 3.35× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 1,812.5 | 541.0 | 3.35× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 979.5 | 292.0 | 3.35× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,727.0 | 1,408.4 | 3.36× faster |
| array equiv | 1,024 elements | 1,374.2 | 409.2 | 3.36× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.8 | 645.9 | 3.36× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,541.0 | 458.0 | 3.36× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,133.3 | 335.5 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 8,958.0 | 2,645.5 | 3.39× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,250.0 | 959.0 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 708.5 | 209.0 | 3.39× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 708.5 | 209.0 | 3.39× faster |
| Array protocol: repr | 1,024 int64 elements | 14,183.7 | 4,181.6 | 3.39× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 209.0 | 3.39× faster |
| trace | 32 × 32 | 692.3 | 204.0 | 3.39× faster |
| rollaxis | 1 × 3 | 388.3 | 114.4 | 3.39× faster |
| 3D vector addition | pre-existing rows | 270.9 | 79.8 | 3.39× faster |
| all | 1,024 elements | 1,467.6 | 432.2 | 3.40× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,833.0 | 834.0 | 3.40× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,175.0 | 345.8 | 3.40× faster |
| int64 | scalar 3 | 188.3 | 55.4 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,770.5 | 520.5 | 3.40× faster |
| full | 1,024 elements | 623.7 | 183.3 | 3.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 708.0 | 208.0 | 3.40× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 708.0 | 208.0 | 3.40× faster |
| rollaxis | 16 × 64 | 389.4 | 114.4 | 3.40× faster |
| Arguments: take wrap | 8 × 3, float64 | 752.1 | 220.8 | 3.41× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 709.0 | 208.0 | 3.41× faster |
| vecdot | 1,024 elements | 615.0 | 180.0 | 3.42× faster |
| int64 | scalar 1,024 | 188.7 | 55.2 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,125.0 | 1,791.5 | 3.42× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,125.0 | 1,791.5 | 3.42× faster |
| intp | scalar 1,024 | 188.1 | 55.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,854.5 | 541.5 | 3.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,583.0 | 2,791.0 | 3.43× faster |
| diff | 3 elements | 1,111.5 | 323.5 | 3.44× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,000.0 | 291.0 | 3.44× faster |
| 2D vector addition | pre-existing rows | 270.1 | 78.5 | 3.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 8,747.9 | 2,541.7 | 3.44× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,770.5 | 2,833.5 | 3.45× faster |
| array equal | 3 elements | 780.8 | 226.0 | 3.45× faster |
| intp | scalar 3 | 189.4 | 54.8 | 3.46× faster |
| Array method: prod | 1,024 elements | 1,746.9 | 505.2 | 3.46× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,875.0 | 542.0 | 3.46× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,020.5 | 583.0 | 3.47× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,250.0 | 937.5 | 3.47× faster |
| Output reuse: copysign | 512 × 3, float64 | 991.7 | 285.5 | 3.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,041.0 | 875.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,938.0 | 1,708.5 | 3.48× faster |
| divmod | 3 elements | 607.8 | 174.5 | 3.48× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,667.0 | 1,625.0 | 3.49× faster |
| logical or | 1,024 elements | 1,062.0 | 304.5 | 3.49× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,250.0 | 1,792.0 | 3.49× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 729.5 | 209.0 | 3.49× faster |
| 3D vector subtraction | pre-existing rows | 265.4 | 76.0 | 3.49× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,750.0 | 2,792.0 | 3.49× faster |
| random.rand | 3 elements | 385.6 | 110.2 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 875.0 | 250.0 | 3.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,375.0 | 1,250.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 962.5 | 275.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,917.0 | 833.0 | 3.50× faster |
| operator.matmul | 1,024 elements | 675.0 | 192.7 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,625.0 | 1,604.0 | 3.51× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 729.5 | 208.0 | 3.51× faster |
| Array method: any | 3 elements | 723.7 | 206.2 | 3.51× faster |
| Output reuse: stack | 8 × 3, float64 | 1,520.9 | 433.3 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,708.0 | 1,625.0 | 3.51× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,833.0 | 520.5 | 3.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,021.0 | 1,709.0 | 3.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,917.0 | 542.0 | 3.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 885.4 | 250.0 | 3.54× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.6 | 76.1 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 917.0 | 3.54× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,250.0 | 917.0 | 3.54× faster |
| meshgrid | two 32-element vectors | 6,389.8 | 1,799.8 | 3.55× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,959.0 | 833.0 | 3.55× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 667.0 | 187.5 | 3.56× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 3,709.0 | 1,042.0 | 3.56× faster |
| Array protocol: iter | 3 int64 elements | 426.1 | 119.6 | 3.56× faster |
| Output reuse: hypot | 8 × 3, float64 | 445.8 | 125.0 | 3.57× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,270.5 | 917.0 | 3.57× faster |
| 2D vector subtraction | pre-existing rows | 265.5 | 74.4 | 3.57× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,083.0 | 583.0 | 3.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 3,729.0 | 1,041.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,333.0 | 1,209.0 | 3.58× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 209.0 | 3.59× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,917.0 | 812.5 | 3.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 417.0 | 3.60× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.5 | 3.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 833.5 | 3.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,000.0 | 833.0 | 3.60× faster |
| trace | 1 × 3 | 689.2 | 191.3 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,458.5 | 1,791.5 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 750.0 | 208.0 | 3.61× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 750.0 | 208.0 | 3.61× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 4,208.5 | 1,167.0 | 3.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,458.0 | 958.5 | 3.61× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.9 | 1,308.3 | 3.61× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,104.0 | 583.0 | 3.61× faster |
| Arguments: index tuple | 512 × 3, float64 | 962.5 | 266.7 | 3.61× faster |
| 2D vector component-wise multiplication | pre-existing rows | 269.0 | 74.5 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,645.5 | 1,562.5 | 3.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,959.0 | 542.0 | 3.61× faster |
| full like | 1,024 elements | 731.9 | 202.3 | 3.62× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,812.5 | 500.0 | 3.62× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,870.9 | 6,579.2 | 3.63× faster |
| where | 1,024 elements | 1,044.3 | 287.8 | 3.63× faster |
| Output reuse: argmin | 8 × 3, float64 | 620.9 | 170.9 | 3.63× faster |
| Output reuse: nanmin | 512 × 3, float64 | 7,170.8 | 1,970.9 | 3.64× faster |
| Output reuse: nanmax | 512 × 3, float64 | 7,172.9 | 1,970.8 | 3.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,583.5 | 709.0 | 3.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 23,920.9 | 6,558.4 | 3.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 5,625.0 | 1,542.0 | 3.65× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,641.6 | 450.0 | 3.65× faster |
| Output reuse: equal | 8 × 3, float64 | 410.4 | 112.5 | 3.65× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,508.4 | 412.5 | 3.66× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,583.0 | 979.5 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 5,645.5 | 1,542.0 | 3.66× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 8,541.5 | 2,333.0 | 3.66× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 5,646.0 | 1,542.0 | 3.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,833.0 | 500.0 | 3.67× faster |
| Output reuse: less equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: greater | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| Output reuse: greater equal | 8 × 3, float64 | 412.5 | 112.5 | 3.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 1,834.0 | 500.0 | 3.67× faster |
| array equal | 1,024 elements | 1,244.0 | 339.0 | 3.67× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 459.0 | 125.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,437.5 | 1,750.0 | 3.68× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,793.8 | 487.5 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,375.0 | 1,458.0 | 3.69× faster |
| Output reuse: amax | 512 × 3, float64 | 6,656.2 | 1,804.2 | 3.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,541.0 | 959.0 | 3.69× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,541.0 | 417.0 | 3.70× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 5,625.0 | 1,520.5 | 3.70× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 770.5 | 208.0 | 3.70× faster |
| Output reuse: argmax | 8 × 3, float64 | 633.3 | 170.9 | 3.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 1,542.0 | 416.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 23,977.0 | 6,454.2 | 3.71× faster |
| identity | 32 × 32 | 1,206.2 | 324.6 | 3.72× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 8,520.5 | 2,292.0 | 3.72× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,792.0 | 750.0 | 3.72× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 542.0 | 145.5 | 3.73× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 542.0 | 145.5 | 3.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,417.0 | 917.0 | 3.73× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,375.0 | 1,708.0 | 3.73× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 24,008.3 | 6,427.1 | 3.74× faster |
| Output reuse: not equal | 8 × 3, float64 | 412.5 | 110.4 | 3.74× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,291.5 | 1,416.0 | 3.74× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,875.0 | 500.0 | 3.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,125.0 | 833.0 | 3.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 916.0 | 3.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 917.0 | 3.77× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.5 | 917.0 | 3.77× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 916.0 | 3.78× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 791.0 | 209.0 | 3.78× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,312.5 | 1,667.0 | 3.79× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,208.5 | 583.0 | 3.79× faster |
| ones | 1,024 elements | 701.1 | 184.8 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 1,584.0 | 417.0 | 3.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,122.9 | 6,608.3 | 3.80× faster |
| Output reuse: less | 8 × 3, float64 | 412.5 | 108.4 | 3.81× faster |
| take | 3 elements | 591.5 | 155.2 | 3.81× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.0 | 133.7 | 3.81× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,270.5 | 333.0 | 3.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,708.0 | 709.0 | 3.82× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 458.0 | 3.82× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,666.5 | 959.0 | 3.82× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 25,270.9 | 6,600.0 | 3.83× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,477.1 | 1,429.2 | 3.83× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,437.5 | 895.5 | 3.84× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,520.5 | 917.0 | 3.84× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,042.0 | 792.0 | 3.84× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,475.0 | 1,425.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 505.8 | 131.6 | 3.84× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,327.1 | 6,581.3 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,292.0 | 1,375.0 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,458.5 | 1,417.0 | 3.85× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,916.5 | 2,833.5 | 3.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,604.5 | 416.0 | 3.86× faster |
| Output reuse: prod | 512 × 3, float64 | 3,825.0 | 991.6 | 3.86× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 820.8 | 212.5 | 3.86× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 10,812.5 | 2,792.0 | 3.87× faster |
| integer divide | 3 elements, int64 | 529.6 | 136.5 | 3.88× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,292.0 | 333.0 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,042.0 | 1,041.0 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,042.0 | 1,041.0 | 3.88× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 4,042.0 | 1,041.0 | 3.88× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,539.5 | 395.8 | 3.89× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 25,518.7 | 6,560.4 | 3.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,875.0 | 2,792.0 | 3.90× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 524.4 | 134.5 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,688.0 | 1,458.0 | 3.90× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 829.2 | 212.5 | 3.90× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,416.5 | 875.0 | 3.90× faster |
| isneginf | 1,024 elements | 1,134.6 | 290.0 | 3.91× faster |
| stack | 3 elements | 1,235.6 | 315.8 | 3.91× faster |
| integer true divide | 3 elements, int64 | 534.9 | 136.7 | 3.91× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,208.0 | 1,583.0 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 523.6 | 133.5 | 3.92× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,437.5 | 875.0 | 3.93× faster |
| Output reuse: not equal | 512 × 3, float64 | 966.7 | 245.8 | 3.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,791.5 | 708.0 | 3.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,958.5 | 750.0 | 3.94× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,083.0 | 1,541.0 | 3.95× faster |
| expand dims | 1,024 elements | 917.1 | 232.3 | 3.95× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 854.5 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 3,292.0 | 833.0 | 3.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 875.0 | 3.95× faster |
| around | 1,024 elements | 798.1 | 201.7 | 3.96× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,979.5 | 500.0 | 3.96× faster |
| expand dims | 3 elements | 919.2 | 231.7 | 3.97× faster |
| Arguments: fromiter count | 512 Python integers | 6,104.2 | 1,537.5 | 3.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,108.4 | 279.1 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,125.0 | 1,542.0 | 3.97× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,042.0 | 1,520.5 | 3.97× faster |
| ravel multi index | 3 elements | 601.9 | 151.3 | 3.98× faster |
| broadcast shapes | 3 elements | 745.6 | 187.1 | 3.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 666.0 | 167.0 | 3.99× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 666.0 | 167.0 | 3.99× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 666.5 | 167.0 | 3.99× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 667.0 | 167.0 | 3.99× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 875.0 | 4.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,000.0 | 500.0 | 4.00× faster |
| in-place floor divide | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 3 elements | 500.0 | 125.0 | 4.00× faster |
| in-place mod | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| in-place bitwise and | 3 elements | 500.0 | 125.0 | 4.00× faster |
| broadcast shapes | 1,024 elements | 747.7 | 186.9 | 4.00× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 540.8 | 135.0 | 4.01× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 666.0 | 166.0 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 530.3 | 132.0 | 4.02× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 667.0 | 166.0 | 4.02× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 510.4 | 127.0 | 4.02× faster |
| round | 1,024 elements | 765.2 | 190.2 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 547.7 | 135.8 | 4.03× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,650.0 | 408.3 | 4.04× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,375.0 | 834.0 | 4.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 854.5 | 4.05× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,208.3 | 791.7 | 4.05× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,200.0 | 787.5 | 4.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 452.3 | 111.2 | 4.07× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.5 | 134.8 | 4.07× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,395.5 | 834.0 | 4.07× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,395.5 | 834.0 | 4.07× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,154.2 | 283.3 | 4.07× faster |
| 2D vector addition | indexed row, tuple as right operand | 525.6 | 128.9 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 541.5 | 4.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,625.0 | 1,375.0 | 4.09× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 524.9 | 128.3 | 4.09× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 8,187.5 | 2,000.0 | 4.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,656.2 | 404.1 | 4.10× faster |
| Output reuse: left shift | 8 × 3, int64 | 462.5 | 112.5 | 4.11× faster |
| 3D vector addition | indexed row, tuple as right operand | 539.0 | 131.1 | 4.11× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 514.7 | 125.0 | 4.12× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 333.0 | 4.13× faster |
| argmax | 1,024 elements | 1,294.2 | 313.1 | 4.13× faster |
| fromiter | 1,024 elements | 11,779.0 | 2,840.0 | 4.15× faster |
| Output reuse: right shift | 8 × 3, int64 | 466.7 | 112.5 | 4.15× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 468.7 | 112.5 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,042.0 | 250.0 | 4.17× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,479.0 | 834.0 | 4.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 19,613.3 | 4,701.2 | 4.17× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 470.8 | 112.5 | 4.18× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 544.0 | 129.7 | 4.19× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,062.5 | 491.7 | 4.19× faster |
| identity | 2 × 2 | 885.2 | 210.8 | 4.20× faster |
| Output reuse: equal | 512 × 3, float64 | 962.5 | 229.2 | 4.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,625.0 | 625.0 | 4.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 875.0 | 208.0 | 4.21× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 875.0 | 208.0 | 4.21× faster |
| Output reuse: less equal | 512 × 3, float64 | 964.5 | 229.2 | 4.21× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 8,417.0 | 2,000.0 | 4.21× faster |
| Output reuse: greater | 512 × 3, float64 | 966.7 | 229.2 | 4.22× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,004.2 | 475.0 | 4.22× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 548.4 | 129.9 | 4.22× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 538.8 | 127.5 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,458.5 | 1,291.5 | 4.23× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 466.7 | 110.4 | 4.23× faster |
| ptp | 1,024 elements | 1,499.6 | 354.4 | 4.23× faster |
| cumsum | 1,024 elements | 4,465.4 | 1,054.8 | 4.23× faster |
| Output reuse: greater equal | 512 × 3, float64 | 970.8 | 229.2 | 4.24× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 708.0 | 167.0 | 4.24× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 334.0 | 4.24× faster |
| Output reuse: hypot | 512 × 3, float64 | 3,379.2 | 795.9 | 4.25× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,400.0 | 329.2 | 4.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 333.0 | 4.25× faster |
| Output reuse: less | 512 × 3, float64 | 975.0 | 229.2 | 4.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 333.0 | 4.26× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 6,208.0 | 1,458.0 | 4.26× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 708.0 | 166.0 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,333.5 | 1,250.0 | 4.27× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,334.0 | 312.5 | 4.27× faster |
| interp.unordered | 3 elements | 498.3 | 116.7 | 4.27× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,158.4 | 270.9 | 4.28× faster |
| integer operator.true divide | 3 elements, int64 | 552.2 | 129.1 | 4.28× faster |
| Arguments: searchsorted right | 8 elements | 641.7 | 150.0 | 4.28× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 291.5 | 4.29× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,250.0 | 291.0 | 4.30× faster |
| Array protocol: iter | 1,024 int64 elements | 19,868.3 | 4,619.3 | 4.30× faster |
| Array method: mean | 1,024 elements | 1,382.7 | 321.2 | 4.30× faster |
| array split | 1,024 elements | 3,515.8 | 816.5 | 4.31× faster |
| Array method: sum | 3 elements | 382.8 | 88.9 | 4.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,334.0 | 541.0 | 4.31× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 333.0 | 4.32× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 1,981.3 | 458.4 | 4.32× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 541.0 | 125.0 | 4.33× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 541.0 | 125.0 | 4.33× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,167.0 | 500.0 | 4.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,625.0 | 604.5 | 4.34× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 1,812.0 | 417.0 | 4.35× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,270.5 | 292.0 | 4.35× faster |
| Arguments: full like shape | 8 × 3, float64 | 816.7 | 187.5 | 4.36× faster |
| bincount | 1,024 elements | 1,550.2 | 355.8 | 4.36× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 137.5 | 4.36× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 783.3 | 179.2 | 4.37× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,292.0 | 2,125.0 | 4.37× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,175.0 | 954.2 | 4.38× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,458.5 | 333.0 | 4.38× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,459.0 | 333.0 | 4.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,375.0 | 542.0 | 4.38× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 917.0 | 209.0 | 4.39× faster |
| interp | 3 elements | 495.8 | 112.9 | 4.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,562.5 | 583.0 | 4.40× faster |
| meshgrid | two 3-element vectors | 5,851.7 | 1,330.8 | 4.40× faster |
| split | 1,024 elements | 3,835.0 | 871.9 | 4.40× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 917.0 | 208.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,291.0 | 292.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,291.5 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,583.5 | 584.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,292.0 | 292.0 | 4.42× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,292.0 | 292.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,584.0 | 583.0 | 4.43× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,292.0 | 291.5 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,292.0 | 291.0 | 4.44× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,479.5 | 333.0 | 4.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 895.5 | 4.47× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,604.5 | 583.0 | 4.47× faster |
| Arguments: ones like shape | 8 × 3, float64 | 804.2 | 179.2 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 750.0 | 167.0 | 4.49× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 750.0 | 167.0 | 4.49× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,625.0 | 584.0 | 4.49× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 2,625.0 | 584.0 | 4.49× faster |
| 2D vector subtraction | existing row, tuple as left operand | 440.1 | 97.9 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,625.0 | 583.5 | 4.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,250.0 | 500.0 | 4.50× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.4 | 1,102.1 | 4.50× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 833.0 | 4.50× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,625.0 | 583.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,312.5 | 291.5 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,500.0 | 333.0 | 4.50× faster |
| array split | 3 elements | 3,060.0 | 676.2 | 4.53× faster |
| 2D vector addition | existing row, tuple as right operand | 452.2 | 99.8 | 4.53× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,416.0 | 312.5 | 4.53× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,416.5 | 312.5 | 4.53× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,417.0 | 312.5 | 4.53× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 2,084.0 | 458.0 | 4.55× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 446.4 | 97.8 | 4.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,812.5 | 834.0 | 4.57× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,000.0 | 875.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,666.0 | 583.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 2,667.0 | 583.0 | 4.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 2,667.0 | 583.0 | 4.57× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 2,479.5 | 542.0 | 4.57× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 666.0 | 145.5 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,333.5 | 291.0 | 4.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 3,437.5 | 750.0 | 4.58× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,334.0 | 291.0 | 4.58× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 667.0 | 145.5 | 4.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,250.0 | 708.0 | 4.59× faster |
| broadcast to | 1,024 elements | 1,376.5 | 299.4 | 4.60× faster |
| prod | 1,024 elements | 2,155.6 | 467.9 | 4.61× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 3,458.5 | 750.0 | 4.61× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.5 | 917.0 | 4.61× faster |
| 2D vector subtraction | existing row, tuple as right operand | 438.0 | 94.9 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,542.0 | 334.0 | 4.62× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,135.4 | 462.5 | 4.62× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,042.0 | 875.0 | 4.62× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,250.0 | 270.5 | 4.62× faster |
| matmul | 3 elements | 513.5 | 111.1 | 4.62× faster |
| split | 3 elements | 3,379.0 | 730.4 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,542.0 | 333.0 | 4.63× faster |
| broadcast to | 3 elements | 1,385.6 | 299.2 | 4.63× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 770.5 | 166.0 | 4.64× faster |
| ones like | 1,024 elements | 854.6 | 184.0 | 4.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,333.0 | 500.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,625.0 | 562.5 | 4.67× faster |
| indices | 32 × 32 | 2,072.1 | 444.0 | 4.67× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,917.0 | 625.0 | 4.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,787.5 | 1,454.2 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,334.0 | 500.0 | 4.67× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 433.4 | 92.7 | 4.68× faster |
| 2D vector addition | existing row, tuple as left operand | 453.5 | 96.9 | 4.68× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,542.0 | 542.0 | 4.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,052.1 | 437.5 | 4.69× faster |
| Arguments: clip bounds | 512 × 3, float64 | 2,237.5 | 477.0 | 4.69× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,562.5 | 333.0 | 4.69× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 1,958.0 | 417.0 | 4.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,500.0 | 958.0 | 4.70× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,568.7 | 545.8 | 4.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 292.0 | 4.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,375.0 | 292.0 | 4.71× faster |
| full | 3 elements | 472.5 | 100.2 | 4.72× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,375.0 | 291.5 | 4.72× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,542.0 | 750.0 | 4.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,375.0 | 291.0 | 4.73× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,375.0 | 291.0 | 4.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,333.0 | 917.0 | 4.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,562.5 | 542.0 | 4.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.0 | 92.8 | 4.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 450.2 | 95.1 | 4.73× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,518.8 | 320.8 | 4.73× faster |
| 3D vector addition | existing row, tuple as right operand | 475.4 | 99.9 | 4.76× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 32,700.0 | 6,858.3 | 4.77× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,395.5 | 292.0 | 4.78× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,792.0 | 584.0 | 4.78× faster |
| 3D vector subtraction | existing row, tuple as left operand | 473.5 | 99.0 | 4.78× faster |
| in-place bitwise xor | 3 elements | 500.0 | 104.5 | 4.78× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,395.5 | 291.0 | 4.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,000.0 | 625.0 | 4.80× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,500.0 | 312.5 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,604.0 | 542.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,604.5 | 541.5 | 4.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 471.9 | 98.1 | 4.81× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 466.4 | 96.8 | 4.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,416.0 | 708.5 | 4.82× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,208.5 | 458.0 | 4.82× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 10,250.0 | 2,125.0 | 4.82× faster |
| full like | 3 elements | 575.8 | 119.2 | 4.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,229.5 | 875.0 | 4.83× faster |
| where | 3 elements | 519.9 | 107.5 | 4.84× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,858.3 | 1,004.2 | 4.84× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,438.0 | 916.5 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,625.0 | 542.0 | 4.84× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,416.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,416.5 | 292.0 | 4.85× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,416.5 | 292.0 | 4.85× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,625.0 | 541.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,417.0 | 292.0 | 4.85× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 292.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,417.0 | 291.5 | 4.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,417.0 | 291.5 | 4.86× faster |
| zeros like | 1,024 elements | 800.2 | 164.6 | 4.86× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,358.4 | 279.2 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.0 | 291.0 | 4.87× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,416.0 | 291.0 | 4.87× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 770.8 | 158.3 | 4.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,417.0 | 291.0 | 4.87× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,250.0 | 667.0 | 4.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,458.5 | 708.0 | 4.88× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,479.0 | 916.5 | 4.89× faster |
| 3D vector subtraction | existing row, tuple as right operand | 470.8 | 96.3 | 4.89× faster |
| nonzero | 1,024 elements | 2,389.4 | 488.1 | 4.90× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.7 | 94.7 | 4.90× faster |
| flatnonzero | 1,024 elements | 2,637.9 | 538.5 | 4.90× faster |
| 3D vector addition | existing row, tuple as left operand | 477.6 | 96.9 | 4.93× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,437.5 | 291.5 | 4.93× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,875.0 | 583.0 | 4.93× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 583.0 | 4.93× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 466.6 | 94.4 | 4.94× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 29,091.7 | 5,881.2 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 825.0 | 166.7 | 4.95× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,879.2 | 581.3 | 4.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,883.3 | 581.3 | 4.96× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,687.5 | 541.0 | 4.97× faster |
| vecdot | 3 elements | 467.1 | 94.0 | 4.97× faster |
| zeros like: dtype=int | 512 elements | 829.2 | 166.7 | 4.97× faster |
| sum | 1,024 elements | 1,051.5 | 211.1 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,458.0 | 292.0 | 4.99× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,916.0 | 584.0 | 4.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,458.5 | 292.0 | 4.99× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 2,708.0 | 542.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,708.0 | 542.0 | 5.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,083.5 | 417.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,459.0 | 292.0 | 5.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,958.0 | 792.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,709.0 | 542.0 | 5.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,375.0 | 875.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,250.0 | 250.0 | 5.00× faster |
| repeat | 3 elements | 564.6 | 112.9 | 5.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 2,916.5 | 583.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,458.5 | 291.0 | 5.01× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 9,604.5 | 1,916.0 | 5.01× faster |
| std | 1,024 elements | 5,453.7 | 1,087.5 | 5.01× faster |
| integer operator.matmul | 3 elements, int64 | 492.4 | 97.8 | 5.03× faster |
| mod | 1,024 elements | 5,238.1 | 1,039.9 | 5.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,625.0 | 917.0 | 5.04× faster |
| remainder | 1,024 elements | 5,249.9 | 1,039.9 | 5.05× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,845.9 | 562.5 | 5.06× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,479.5 | 292.0 | 5.07× faster |
| Output reuse: round | 8 × 3, float64 | 612.5 | 120.8 | 5.07× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,479.5 | 291.5 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,479.5 | 291.0 | 5.08× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,333.0 | 458.0 | 5.09× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,710.4 | 5,820.9 | 5.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 1,916.5 | 375.0 | 5.11× faster |
| Output reuse: stack | 512 × 3, float64 | 6,139.6 | 1,197.9 | 5.13× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,275.0 | 443.7 | 5.13× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,500.0 | 292.0 | 5.14× faster |
| amax | 1,024 elements | 908.9 | 176.7 | 5.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,500.0 | 291.5 | 5.15× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,500.0 | 291.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,500.0 | 291.0 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,395.5 | 270.5 | 5.16× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,291.0 | 250.0 | 5.16× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 645.5 | 125.0 | 5.16× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,584.0 | 500.0 | 5.17× faster |
| amin | 1,024 elements | 913.4 | 176.7 | 5.17× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,658.4 | 320.8 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,375.0 | 459.0 | 5.17× faster |
| Arguments: take clip | 512 × 3, float64 | 4,443.8 | 858.3 | 5.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,041.0 | 584.0 | 5.21× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,822.9 | 350.0 | 5.21× faster |
| unique with inverse indices | 512 elements, int64, reversed | 9,792.0 | 1,875.0 | 5.22× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,354.5 | 833.0 | 5.23× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,417.0 | 270.5 | 5.24× faster |
| 2D vector cross product | pre-existing rows | 300.6 | 57.3 | 5.25× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,062.5 | 583.5 | 5.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,312.5 | 250.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,417.0 | 459.0 | 5.27× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 3,729.0 | 708.0 | 5.27× faster |
| clip | 1,024 elements | 1,882.4 | 357.2 | 5.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,541.0 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,541.5 | 292.0 | 5.28× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,542.0 | 292.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,625.0 | 875.0 | 5.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,625.0 | 875.0 | 5.29× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,646.0 | 500.0 | 5.29× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,500.0 | 283.4 | 5.29× faster |
| Array method: all | 3 elements | 643.8 | 120.9 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 666.0 | 125.0 | 5.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 666.0 | 125.0 | 5.33× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,510.4 | 283.4 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.0 | 250.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,333.5 | 250.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,334.0 | 250.0 | 5.34× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 667.0 | 125.0 | 5.34× faster |
| zeros like: dtype=bool | 8 elements | 712.5 | 133.3 | 5.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 9,584.0 | 1,792.0 | 5.35× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,562.5 | 292.0 | 5.35× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 791.5 | 5.37× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 9,875.0 | 1,833.0 | 5.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,916.5 | 541.0 | 5.39× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,508.3 | 279.1 | 5.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,167.0 | 583.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,958.0 | 542.0 | 5.46× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,412.5 | 441.6 | 5.46× faster |
| zeros like: dtype=float | 8 elements | 708.4 | 129.2 | 5.48× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,854.5 | 520.5 | 5.48× faster |
| zeros like: dtype=int | 8 elements | 710.5 | 129.2 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,375.0 | 250.0 | 5.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,208.0 | 583.0 | 5.50× faster |
| Array method: any | 1,024 elements | 1,127.7 | 204.8 | 5.51× faster |
| random.randint | 1,024 elements | 8,497.3 | 1,537.1 | 5.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,458.0 | 625.0 | 5.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 542.0 | 5.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,625.0 | 834.0 | 5.55× faster |
| ravel multi index | 1,024 elements | 3,612.9 | 650.0 | 5.56× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,333.0 | 959.0 | 5.56× faster |
| interp.unordered | 1,024 elements | 52,053.5 | 9,315.8 | 5.59× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,333.0 | 417.0 | 5.59× faster |
| zeros like: dtype=bool | 512 elements | 770.8 | 137.5 | 5.61× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,979.5 | 708.0 | 5.62× faster |
| linspace: dtype=float64 | 512 samples | 2,958.3 | 525.0 | 5.63× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,416.0 | 250.0 | 5.66× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,416.5 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,417.0 | 250.0 | 5.67× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,417.0 | 250.0 | 5.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 500.0 | 5.67× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,825.0 | 495.8 | 5.70× faster |
| degrees | 1,024 elements | 1,270.1 | 222.8 | 5.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,375.0 | 416.0 | 5.71× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 10,625.0 | 1,854.5 | 5.73× faster |
| argmax | 3 elements | 609.4 | 106.3 | 5.73× faster |
| tile | 1,024 elements | 1,896.2 | 329.6 | 5.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,520.5 | 437.5 | 5.76× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,000.0 | 520.5 | 5.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,125.0 | 542.0 | 5.77× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,406.3 | 762.5 | 5.78× faster |
| Output reuse: amin | 512 × 3, float64 | 6,645.8 | 1,150.0 | 5.78× faster |
| radians | 1,024 elements | 1,272.2 | 219.8 | 5.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,417.0 | 417.0 | 5.80× faster |
| rad2deg | 1,024 elements | 1,272.2 | 219.4 | 5.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,066.7 | 1,216.6 | 5.81× faster |
| Output reuse: sum | 8 × 3, float64 | 1,162.5 | 200.0 | 5.81× faster |
| Array method: mean | 3 elements | 1,177.1 | 202.1 | 5.82× faster |
| fabs | 1,024 elements | 1,287.5 | 221.0 | 5.83× faster |
| argmin | 3 elements | 607.5 | 104.2 | 5.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,458.0 | 250.0 | 5.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,458.0 | 250.0 | 5.83× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,458.0 | 250.0 | 5.83× faster |
| deg2rad | 1,024 elements | 1,269.6 | 217.3 | 5.84× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,437.5 | 417.0 | 5.85× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,416.0 | 583.0 | 5.86× faster |
| argwhere | 1,024 elements | 3,773.1 | 643.6 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,458.0 | 417.0 | 5.89× faster |
| searchsorted | 3 elements | 569.0 | 96.3 | 5.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,937.5 | 666.0 | 5.91× faster |
| in-place bitwise or | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place left shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| in-place right shift | 3 elements | 500.0 | 84.0 | 5.95× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,850.0 | 1,318.7 | 5.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 2,979.5 | 500.0 | 5.96× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,354.5 | 562.5 | 5.96× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,389.5 | 400.0 | 5.97× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,195.8 | 200.0 | 5.98× faster |
| inner | 3 elements | 467.1 | 78.1 | 5.98× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,000.0 | 1,000.0 | 6.00× faster |
| unique: return index | 512 elements | 13,372.9 | 2,225.0 | 6.01× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,529.2 | 418.7 | 6.04× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,220.9 | 366.7 | 6.06× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,183.3 | 360.4 | 6.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 937.5 | 154.2 | 6.08× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,762.5 | 289.6 | 6.09× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,091.6 | 179.1 | 6.09× faster |
| 3D vector dot product | pre-existing rows | 363.3 | 59.6 | 6.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,792.0 | 458.0 | 6.10× faster |
| Output reuse: radians | 512 × 3, float64 | 1,766.6 | 289.6 | 6.10× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,541.5 | 416.5 | 6.10× faster |
| operator.matmul | 3 elements | 516.7 | 84.6 | 6.11× faster |
| dot | 3 elements | 364.1 | 59.6 | 6.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,542.0 | 416.0 | 6.11× faster |
| around | 3 elements | 613.1 | 100.2 | 6.12× faster |
| 2D vector dot product | pre-existing rows | 362.5 | 58.7 | 6.18× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,292.0 | 209.0 | 6.18× faster |
| hstack | 3 elements | 835.1 | 135.0 | 6.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,583.0 | 416.5 | 6.20× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,629.2 | 262.5 | 6.21× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,333.3 | 533.3 | 6.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 2,875.0 | 459.0 | 6.26× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 2,875.0 | 458.0 | 6.28× faster |
| argsort | 3 elements, non-monotonic | 712.3 | 113.3 | 6.29× faster |
| Output reuse: prod | 8 × 3, float64 | 1,137.5 | 179.2 | 6.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,667.0 | 416.5 | 6.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,333.5 | 208.0 | 6.41× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,333.5 | 208.0 | 6.41× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,683.4 | 1,354.2 | 6.41× faster |
| linspace: dtype=int64 | 512 samples | 3,695.8 | 575.0 | 6.43× faster |
| mean | 1,024 elements | 1,576.0 | 244.6 | 6.44× faster |
| Output reuse: amax | 8 × 3, float64 | 1,237.5 | 191.6 | 6.46× faster |
| squared length | 3 elements | 381.3 | 59.0 | 6.46× faster |
| 3D vector squared length | pre-existing rows | 382.3 | 59.0 | 6.48× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 2,708.0 | 416.0 | 6.51× faster |
| unique: return index | 8 elements | 2,541.6 | 389.6 | 6.52× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,587.5 | 852.0 | 6.56× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,291.5 | 500.0 | 6.58× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.5 | 6.59× faster |
| 2D vector squared length | pre-existing rows | 382.6 | 58.0 | 6.60× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,375.0 | 208.0 | 6.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,375.0 | 208.0 | 6.61× faster |
| ones | 3 elements | 540.6 | 80.9 | 6.68× faster |
| Output reuse: logical xor | 8 × 3, float64 | 920.8 | 137.5 | 6.70× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,220.8 | 779.2 | 6.70× faster |
| Output reuse: logical and | 8 × 3, float64 | 925.0 | 137.5 | 6.73× faster |
| diagflat | 32 elements | 2,514.2 | 373.3 | 6.74× faster |
| Output reuse: any | 8 × 3, float64 | 1,152.1 | 170.8 | 6.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,687.5 | 250.0 | 6.75× faster |
| Output reuse: all | 8 × 3, float64 | 1,154.2 | 170.9 | 6.75× faster |
| Output reuse: take | 8 × 3, float64 | 1,018.8 | 150.0 | 6.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.0 | 208.0 | 6.81× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,416.5 | 208.0 | 6.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,416.5 | 208.0 | 6.81× faster |
| Output reuse: all | 512 × 3, float64 | 4,493.8 | 658.3 | 6.83× faster |
| Arguments: unique options | 512 elements | 20,141.7 | 2,950.0 | 6.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,417.0 | 500.0 | 6.83× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,000.0 | 291.0 | 6.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,437.5 | 500.0 | 6.88× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,583.5 | 375.0 | 6.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,312.5 | 770.5 | 6.89× faster |
| Output reuse: logical or | 8 × 3, float64 | 920.9 | 133.3 | 6.91× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,167.0 | 458.0 | 6.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 5,500.0 | 792.0 | 6.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,187.5 | 458.0 | 6.96× faster |
| round | 3 elements | 587.5 | 84.4 | 6.96× faster |
| ones like | 3 elements | 691.0 | 99.2 | 6.97× faster |
| Output reuse: amin | 8 × 3, float64 | 1,250.0 | 179.2 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,458.0 | 209.0 | 6.98× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,916.5 | 417.0 | 6.99× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,666.5 | 667.0 | 7.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 11,995.8 | 1,714.5 | 7.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,500.0 | 500.0 | 7.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 12,029.1 | 1,716.7 | 7.01× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,458.0 | 208.0 | 7.01× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,041.5 | 291.0 | 7.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,581.2 | 1,783.3 | 7.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,000.0 | 708.0 | 7.06× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,000.0 | 708.0 | 7.06× faster |
| Output reuse: fabs | 512 × 3, float64 | 1,766.7 | 250.0 | 7.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,250.0 | 458.0 | 7.10× faster |
| isclose | 1,024 elements | 9,675.2 | 1,363.3 | 7.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 5,334.0 | 750.0 | 7.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 2,179.2 | 304.2 | 7.16× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,834.0 | 395.5 | 7.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,500.0 | 209.0 | 7.18× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,454.2 | 341.7 | 7.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,000.0 | 417.0 | 7.19× faster |
| unique with inverse indices | 512 elements, float64, reversed | 11,396.0 | 1,583.0 | 7.20× faster |
| argmin | 1,024 elements | 1,298.1 | 180.2 | 7.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 2,708.0 | 375.0 | 7.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 1,958.0 | 270.5 | 7.24× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,450.0 | 337.5 | 7.26× faster |
| linspace: dtype=bool | 512 samples | 3,362.5 | 458.4 | 7.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,062.5 | 417.0 | 7.34× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 50,012.4 | 6,787.5 | 7.37× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,833.4 | 383.4 | 7.39× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,417.0 | 459.0 | 7.44× faster |
| linspace: dtype=int64 | 8 samples | 2,929.2 | 391.7 | 7.48× faster |
| ptp | 3 elements | 1,317.9 | 176.0 | 7.49× faster |
| linspace: dtype=float64 | 8 samples | 2,512.5 | 335.5 | 7.49× faster |
| allclose | 1,024 elements | 10,686.7 | 1,426.7 | 7.49× faster |
| outer | 3 elements | 1,087.7 | 144.8 | 7.51× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,504.1 | 200.0 | 7.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,792.0 | 500.0 | 7.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,520.9 | 200.0 | 7.60× faster |
| isposinf | 1,024 elements | 1,455.6 | 191.3 | 7.61× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,166.0 | 416.0 | 7.61× faster |
| vector norm: ord=1, axis=0 | 8 elements | 922.9 | 120.9 | 7.63× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 458.0 | 7.64× faster |
| cumsum | 3 elements | 845.4 | 110.4 | 7.66× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,792.0 | 625.0 | 7.67× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,120.8 | 145.8 | 7.69× faster |
| Output reuse: isneginf | 8 × 3, float64 | 804.2 | 104.1 | 7.73× faster |
| unique: return index, return counts, return inverse | 512 elements | 20,554.2 | 2,658.3 | 7.73× faster |
| Arguments: interp period | 8 elements | 5,422.9 | 700.0 | 7.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,157.2 | 149.1 | 7.76× faster |
| nansum | 1,024 elements, finite/NaN | 4,159.6 | 534.0 | 7.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 2,958.0 | 375.0 | 7.89× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,292.0 | 416.5 | 7.90× faster |
| cumprod | 3 elements | 803.4 | 101.2 | 7.94× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,334.0 | 167.0 | 7.99× faster |
| Arguments: index memoryview | 8 × 3, float64 | 968.7 | 120.8 | 8.02× faster |
| prod | 3 elements | 836.9 | 103.3 | 8.10× faster |
| squared distance | 3 elements | 626.0 | 77.2 | 8.11× faster |
| zeros like | 3 elements | 638.6 | 78.6 | 8.12× faster |
| 3D vector squared distance | pre-existing rows | 627.0 | 77.1 | 8.13× faster |
| linspace: endpoint=False | 512 samples | 2,579.2 | 316.6 | 8.15× faster |
| isneginf | 3 elements | 782.1 | 95.8 | 8.16× faster |
| outer | 1,024 elements | 8,750.2 | 1,065.8 | 8.21× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,233.4 | 150.0 | 8.22× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,654.2 | 200.0 | 8.27× faster |
| random.uniform | 3 elements | 1,092.3 | 131.9 | 8.28× faster |
| cross | 1,024 × 3 | 14,925.2 | 1,797.9 | 8.30× faster |
| linspace: retstep=True | 512 samples | 2,777.1 | 333.3 | 8.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,125.0 | 375.0 | 8.33× faster |
| indices | 2 × 2 | 1,485.2 | 177.5 | 8.37× faster |
| diagflat | 3 elements | 2,217.1 | 264.8 | 8.37× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 1,750.0 | 209.0 | 8.37× faster |
| Output reuse: any | 512 × 3, float64 | 4,187.5 | 500.0 | 8.38× faster |
| 2D vector squared distance | pre-existing rows | 624.6 | 74.4 | 8.40× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,645.9 | 195.9 | 8.40× faster |
| linspace: dtype=bool | 8 samples | 2,700.0 | 320.9 | 8.41× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,070.9 | 127.1 | 8.43× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,462.5 | 645.8 | 8.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,875.0 | 458.0 | 8.46× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,333.0 | 1,334.0 | 8.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,187.5 | 375.0 | 8.50× faster |
| in-place floor divide | 1,024 elements | 1,792.0 | 208.0 | 8.62× faster |
| any | 3 elements | 1,101.2 | 127.7 | 8.62× faster |
| linspace: retstep=True | 8 samples | 2,370.8 | 270.8 | 8.75× faster |
| linspace: endpoint=False | 8 samples | 2,195.9 | 250.0 | 8.78× faster |
| Output reuse: take | 512 × 3, float64 | 3,887.5 | 441.7 | 8.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,208.5 | 250.0 | 8.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,917.0 | 667.0 | 8.87× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 1,687.5 | 187.5 | 9.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,250.0 | 250.0 | 9.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,125.0 | 458.0 | 9.01× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 20,089.6 | 2,220.9 | 9.05× faster |
| interp.periodic | 3 elements | 5,229.6 | 575.6 | 9.09× faster |
| 3D vector distance | pre-existing rows | 951.6 | 103.3 | 9.21× faster |
| amax | 3 elements | 817.2 | 88.3 | 9.25× faster |
| distance | 3 elements | 959.1 | 103.2 | 9.29× faster |
| sum | 3 elements | 846.1 | 90.6 | 9.34× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,337.5 | 354.2 | 9.42× faster |
| amin | 3 elements | 818.2 | 86.7 | 9.44× faster |
| linspace | 1,024 elements | 2,967.7 | 312.5 | 9.50× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,145.8 | 225.0 | 9.54× faster |
| 2D vector distance | pre-existing rows | 954.0 | 99.9 | 9.55× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,197.9 | 125.0 | 9.58× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,120.8 | 220.9 | 9.60× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,083.0 | 625.0 | 9.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,083.0 | 625.0 | 9.73× faster |
| clip | 3 elements | 1,157.0 | 118.8 | 9.74× faster |
| roll | 1,024 elements | 3,454.4 | 350.6 | 9.85× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,125.0 | 417.0 | 9.89× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,041.7 | 104.1 | 10.01× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,000.0 | 584.0 | 10.27× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,000.0 | 583.0 | 10.29× faster |
| Output reuse: mean | 8 × 3, float64 | 2,064.5 | 200.0 | 10.32× faster |
| isposinf | 3 elements | 1,001.7 | 96.7 | 10.36× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,479.5 | 625.0 | 10.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,521.0 | 625.0 | 10.43× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,816.6 | 170.9 | 10.63× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,658.3 | 154.2 | 10.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 7,206.2 | 664.5 | 10.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,334.0 | 583.0 | 10.86× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,354.5 | 583.0 | 10.90× faster |
| linalg.norm | 3 elements | 674.0 | 61.7 | 10.92× faster |
| 3D vector length (norm) | pre-existing rows | 683.2 | 61.7 | 11.07× faster |
| mean | 3 elements | 1,376.7 | 124.2 | 11.08× faster |
| 2D vector length (norm) | pre-existing rows | 677.4 | 60.7 | 11.16× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,333.0 | 208.0 | 11.22× faster |
| nansum | 3 elements, finite/NaN | 2,124.4 | 185.4 | 11.46× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,633.3 | 1,268.7 | 11.53× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,417.0 | 209.0 | 11.56× faster |
| any | 1,024 elements | 1,483.7 | 128.1 | 11.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,417.0 | 208.0 | 11.62× faster |
| random.randint | 3 elements | 2,195.8 | 188.5 | 11.65× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,448.0 | 120.8 | 11.99× faster |
| interp | 1,024 elements | 4,849.4 | 402.1 | 12.06× faster |
| all | 3 elements | 1,060.9 | 85.8 | 12.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 5,833.0 | 458.0 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 5,833.0 | 458.0 | 12.74× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,547.9 | 200.0 | 12.74× faster |
| unique: return counts | 8 elements | 4,300.0 | 337.5 | 12.74× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 5,625.0 | 437.5 | 12.86× faster |
| Output reuse: var | 8 × 3, float64 | 5,037.5 | 391.7 | 12.86× faster |
| roll | 3 elements | 3,257.9 | 252.3 | 12.91× faster |
| determinant | 3 × 3 | 1,460.5 | 110.8 | 13.18× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,650.0 | 2,325.0 | 13.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,042.0 | 458.0 | 13.19× faster |
| linalg.det | 3 × 3 | 1,462.3 | 110.7 | 13.21× faster |
| Output reuse: std | 8 × 3, float64 | 5,341.7 | 400.0 | 13.35× faster |
| argwhere | 3 elements | 1,271.6 | 93.7 | 13.57× faster |
| unique: return index, return counts, return inverse | 8 elements | 7,506.2 | 550.0 | 13.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 5,709.0 | 417.0 | 13.69× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 31,241.7 | 2,258.3 | 13.83× faster |
| Arguments: unique equal nan | 8 elements | 4,362.5 | 314.5 | 13.87× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,104.0 | 437.5 | 13.95× faster |
| tile | 3 elements | 1,610.4 | 115.2 | 13.98× faster |
| normalize | 3 elements | 1,078.8 | 77.1 | 13.99× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,125.0 | 437.5 | 14.00× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,916.0 | 208.0 | 14.02× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 5,270.5 | 375.0 | 14.05× faster |
| linspace | 3 elements | 2,267.3 | 160.2 | 14.15× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,835.4 | 129.2 | 14.21× faster |
| 3D vector normalization | pre-existing rows | 1,112.2 | 77.4 | 14.37× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 417.0 | 14.39× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 33,704.1 | 2,320.8 | 14.52× faster |
| 2D vector normalization | pre-existing rows | 1,118.4 | 75.7 | 14.77× faster |
| Arguments: unique options | 8 elements | 7,629.1 | 510.4 | 14.95× faster |
| linspace: array endpoints, axis=1 | 8 samples | 6,733.3 | 448.0 | 15.03× faster |
| Output reuse: ptp | 512 × 3, float64 | 12,762.5 | 814.6 | 15.67× faster |
| nanmax | 3 elements, finite/NaN | 1,514.6 | 96.5 | 15.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 333.0 | 15.77× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 4,937.0 | 312.5 | 15.80× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,218.7 | 329.1 | 15.86× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 6,887.5 | 433.3 | 15.90× faster |
| unique with inverse indices | 8 elements, float64, reversed | 5,312.5 | 333.0 | 15.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 2,331.2 | 145.8 | 15.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,706.2 | 1,712.5 | 16.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,417.0 | 334.0 | 16.22× faster |
| nanmin | 3 elements, finite/NaN | 1,515.2 | 93.1 | 16.27× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,808.3 | 1,708.4 | 16.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 3,062.5 | 187.5 | 16.33× faster |
| Arguments: var correction | 8 × 3, float64 | 5,114.5 | 312.5 | 16.37× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,658.4 | 1,687.5 | 16.39× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,806.3 | 1,693.7 | 16.42× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,079.2 | 304.1 | 16.70× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 27,266.9 | 1,631.5 | 16.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,604.5 | 334.0 | 16.78× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 5,625.0 | 333.0 | 16.89× faster |
| unique with inverse indices | 8 elements, int64, reversed | 4,979.5 | 292.0 | 17.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,750.0 | 334.0 | 17.22× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,535.4 | 320.9 | 17.25× faster |
| random.seed | seed value | 1,513.7 | 87.7 | 17.26× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,493.8 | 1,445.9 | 17.63× faster |
| Arguments: std correction | 8 × 3, float64 | 5,412.5 | 304.2 | 17.79× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,383.3 | 302.0 | 17.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,870.9 | 1,445.8 | 17.89× faster |
| Array protocol: contains | 3 int64 elements | 941.6 | 50.5 | 18.65× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,114.6 | 1,393.8 | 18.74× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,766.6 | 1,416.7 | 18.89× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,629.2 | 700.0 | 19.47× faster |
| unique | 3 elements | 3,709.0 | 186.1 | 19.93× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 51,414.6 | 2,300.0 | 22.35× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 15,729.2 | 612.5 | 25.68× faster |
| unique | 1,024 elements | 13,647.1 | 523.3 | 26.08× faster |
| std | 3 elements | 4,716.9 | 176.0 | 26.80× faster |
| sort | 1,024 elements, non-monotonic, repeated | 37,190.2 | 1,293.3 | 28.76× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 18,056.2 | 612.5 | 29.48× faster |
| unique: axis=0, return index | 8 × 2 | 12,795.9 | 433.4 | 29.52× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 172,610.4 | 5,412.5 | 31.89× faster |
| unique: axis=0, return counts | 512 × 2 | 126,045.8 | 3,935.4 | 32.03× faster |
| unique: axis=0, return counts | 8 × 2 | 14,802.0 | 447.9 | 33.05× faster |
| isclose | 3 elements | 7,382.5 | 215.8 | 34.21× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 140,841.7 | 4,000.0 | 35.21× faster |
| unique: axis=0, return index | 512 × 2 | 133,608.4 | 3,393.8 | 39.37× faster |
| allclose | 3 elements | 8,289.0 | 124.6 | 66.52× faster |
| 3D vector cross product | pre-existing rows | 9,533.0 | 81.3 | 117.26× faster |
| cross | 3 elements | 9,615.1 | 82.0 | 117.26× faster |
| Array protocol: repr | 3 int64 elements | 9,973.7 | 84.3 | 118.31× faster |
| coplanar | 4 points | 11,739.2 | 49.2 | 238.60× faster |
| coplanar | 1,024 points | 695,118.5 | 1,082.1 | 642.38× faster |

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
