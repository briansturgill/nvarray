# nvarray full benchmark (amd64, windows)

**2026-12-16 03:16 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1993/1997**
Median nvarray vs NumPy: **3.12× faster** · Average nvarray vs NumPy: **5.27× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 94.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 93.0 | 94.5 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 93.0 | 93.5 | 1.01× slower |
| asarray | 1,024 elements | 93.0 | 93.0 | same speed |
| Array protocol: len | 1,024 int64 elements | 52.8 | 52.6 | 1.00× faster |
| Array method: tobytes | 1,024 elements | 240.4 | 239.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 53.3 | 52.8 | 1.01× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,310.0 | 12,790.0 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,150.0 | 8,780.0 | 1.04× faster |
| Output reuse: exp | 512 × 3, float64 | 7,580.0 | 7,240.0 | 1.05× faster |
| Array method: tobytes | 3 elements | 97.2 | 92.7 | 1.05× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,260.0 | 7,870.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,885.0 | 18,915.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 27,480.0 | 26,020.0 | 1.06× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,722.6 | 2,573.9 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,930.0 | 9,235.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,480.0 | 11,520.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 27,835.0 | 25,665.0 | 1.08× faster |
| expm1 | 1,024 elements | 6,331.5 | 5,827.5 | 1.09× faster |
| Array method: tolist | 3 elements | 131.6 | 120.3 | 1.09× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 5,200.0 | 1.10× faster |
| log1p | 1,024 elements | 7,702.5 | 6,983.5 | 1.10× faster |
| log10 | 1,024 elements | 5,916.0 | 5,339.5 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,470.0 | 8,545.0 | 1.11× faster |
| fmin.different | 1,024 elements | 894.0 | 805.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,786.5 | 79,713.0 | 1.11× faster |
| log2 | 1,024 elements | 9,157.0 | 8,207.0 | 1.12× faster |
| arcsinh | 1,024 elements | 18,798.5 | 16,829.0 | 1.12× faster |
| arcsin | 1,024 elements | 6,785.0 | 6,064.0 | 1.12× faster |
| sin out | 512 elements | 2,940.0 | 2,610.0 | 1.13× faster |
| sinh | 1,024 elements | 8,808.0 | 7,798.5 | 1.13× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,965.0 | 7,045.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 337.8 | 296.8 | 1.14× faster |
| vecdot | 1,024 elements | 958.5 | 840.0 | 1.14× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,828.5 | 67,214.5 | 1.14× faster |
| log | 1,024 elements | 5,786.0 | 5,047.5 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: tan | 512 × 3, float64 | 6,710.0 | 5,775.0 | 1.16× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.0 | 180.5 | 1.17× faster |
| Array method: tolist | 1,024 elements | 16,619.0 | 14,182.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,663.0 | 59,043.5 | 1.18× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,100.0 | 1.18× faster |
| floor divide | 1,024 elements | 15,042.5 | 12,724.5 | 1.18× faster |
| Output reuse: cos | 512 × 3, float64 | 4,630.0 | 3,890.0 | 1.19× faster |
| exp | 1,024 elements | 5,765.5 | 4,823.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,000.0 | 46,767.5 | 1.20× faster |
| Output reuse: log | 512 × 3, float64 | 8,830.0 | 7,370.0 | 1.20× faster |
| arctan | 1,024 elements | 5,960.5 | 4,937.0 | 1.21× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,810.0 | 11,310.0 | 1.22× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,500.0 | 1.23× faster |
| Array method: transpose | 3 elements | 259.5 | 210.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 213.2 | 171.1 | 1.25× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Output reuse: log1p | 512 × 3, float64 | 12,245.0 | 9,750.0 | 1.26× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,625.0 | 1,290.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 3,600.0 | 1.28× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,185.0 | 11,060.0 | 1.28× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 3,800.0 | 1.29× faster |
| Array method: transpose | 1,024 elements | 261.0 | 202.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: sin | 512 × 3, float64 | 5,040.0 | 3,850.0 | 1.31× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,830.0 | 2,160.0 | 1.31× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,560.0 | 1,190.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 174.0 | 132.0 | 1.32× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 810.0 | 610.0 | 1.33× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,570.0 | 1,180.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| Output reuse: signbit | 512 × 3, float64 | 700.0 | 520.0 | 1.35× faster |
| fmax | 1,024 elements | 884.0 | 652.0 | 1.36× faster |
| Output reuse: floor | 512 × 3, float64 | 870.0 | 640.0 | 1.36× faster |
| Output reuse: trunc | 512 × 3, float64 | 900.0 | 660.0 | 1.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,155.0 | 840.0 | 1.38× faster |
| maximum | 1,024 elements | 829.5 | 600.7 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| copysign | 1,024 elements | 2,858.0 | 2,053.0 | 1.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,760.0 | 2,690.0 | 1.40× faster |
| arcsinh | 3 elements | 463.0 | 331.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: ceil | 512 × 3, float64 | 840.0 | 600.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,650.0 | 2,600.0 | 1.40× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,700.0 | 1.41× faster |
| minimum | 1,024 elements | 841.9 | 597.9 | 1.41× faster |
| Array method: reshape | 3 elements | 216.5 | 152.7 | 1.42× faster |
| floor | 1,024 elements | 747.4 | 526.9 | 1.42× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,900.0 | 1.42× faster |
| logical not | 1,024 elements | 1,221.5 | 859.3 | 1.42× faster |
| true divide | 1,024 elements | 1,009.4 | 707.3 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,090.0 | 2,860.0 | 1.43× faster |
| fmin | 1,024 elements | 934.5 | 650.5 | 1.44× faster |
| float64 | scalar 3 | 131.5 | 91.5 | 1.44× faster |
| float64 | scalar 1,024 | 131.5 | 91.5 | 1.44× faster |
| ceil | 1,024 elements | 754.1 | 524.0 | 1.44× faster |
| add | 3 elements | 427.4 | 296.9 | 1.44× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,665.0 | 1,150.0 | 1.45× faster |
| Output reuse: sinh | 8 × 3, float64 | 580.0 | 400.0 | 1.45× faster |
| multiply | 3 elements | 423.0 | 291.2 | 1.45× faster |
| divide | 1,024 elements | 1,027.5 | 707.1 | 1.45× faster |
| Output reuse: log2 | 8 × 3, float64 | 590.0 | 405.0 | 1.46× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,435.7 | 2,349.6 | 1.46× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,510.0 | 18,780.0 | 1.46× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,900.0 | 1.48× faster |
| subtract | 3 elements | 424.7 | 285.2 | 1.49× faster |
| isnan | 1,024 elements | 638.0 | 428.0 | 1.49× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,430.0 | 1,630.0 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| power | 3 elements | 490.4 | 326.3 | 1.50× faster |
| pow | 3 elements | 495.9 | 327.7 | 1.51× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,055.0 | 3,985.0 | 1.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,220.0 | 800.0 | 1.53× faster |
| Output reuse: arcsin | 8 × 3, float64 | 550.0 | 360.0 | 1.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,500.0 | 1.53× faster |
| iterable | 1,024 elements | 133.0 | 86.5 | 1.54× faster |
| trunc | 1,024 elements | 782.0 | 507.5 | 1.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| iterable | 3 elements | 134.0 | 86.5 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,930.0 | 1,875.0 | 1.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,435.0 | 19,465.0 | 1.56× faster |
| Output reuse: expm1 | 8 × 3, float64 | 540.0 | 345.0 | 1.57× faster |
| sqrt | 1,024 elements | 1,180.5 | 754.1 | 1.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,700.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,550.0 | 2,900.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| atleast 1d | 1,024 elements | 301.5 | 191.5 | 1.57× faster |
| Output reuse: log10 | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| sqrt out | 512 elements | 820.0 | 520.0 | 1.58× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 3,800.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 2,900.0 | 1.59× faster |
| atleast 1d | 3 elements | 301.5 | 190.0 | 1.59× faster |
| Output reuse: exp | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: divide | 512 × 3, float64 | 1,520.0 | 950.0 | 1.60× faster |
| Array method: ravel | 1,024 elements | 146.6 | 91.1 | 1.61× faster |
| integer maximum | 1,024 elements, int64 | 884.6 | 547.8 | 1.61× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 260.0 | 1.62× faster |
| Output reuse: isnan | 512 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,370.0 | 840.0 | 1.63× faster |
| Array method: ravel | 3 elements | 146.4 | 89.6 | 1.63× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,300.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 2,500.0 | 1.64× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,690.0 | 1,030.0 | 1.64× faster |
| remainder | 3 elements | 469.2 | 285.8 | 1.64× faster |
| mod | 3 elements | 471.0 | 285.8 | 1.65× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 260.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 320.0 | 1.66× faster |
| 2D vector addition | pre-existing rows | 456.6 | 273.3 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,400.0 | 1.68× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,400.0 | 13,950.0 | 1.68× faster |
| logical xor | 1,024 elements | 2,162.1 | 1,288.1 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| isfinite | 1,024 elements | 725.5 | 431.5 | 1.68× faster |
| arange | 1,024 elements | 823.3 | 489.3 | 1.68× faster |
| frombuffer.writable | 3 elements | 259.5 | 154.0 | 1.69× faster |
| frombuffer.writable | 1,024 elements | 259.0 | 153.0 | 1.69× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 3,700.0 | 1.70× faster |
| zeros | 3 elements | 179.5 | 105.4 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,700.0 | 13,900.0 | 1.71× faster |
| Arguments: transpose axes | 512 × 3, float64 | 495.0 | 290.0 | 1.71× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,331.8 | 2,529.3 | 1.71× faster |
| nvarray | 3 elements | 182.9 | 106.3 | 1.72× faster |
| flip | 1,024 elements | 497.0 | 288.0 | 1.73× faster |
| 3D vector addition | pre-existing rows | 475.2 | 275.3 | 1.73× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| signbit | 1,024 elements | 689.5 | 399.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,600.0 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,900.0 | 13,800.0 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 1,110.0 | 640.0 | 1.73× faster |
| bitwise and | 1,024 elements | 1,162.1 | 668.6 | 1.74× faster |
| round.decimals | 1,024 elements | 4,141.5 | 2,382.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 2,700.0 | 1.74× faster |
| Output reuse: arccos | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,310.0 | 750.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| Output reuse: tan | 8 × 3, float64 | 490.0 | 280.0 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 770.0 | 440.0 | 1.75× faster |
| around.decimals | 1,024 elements | 4,232.0 | 2,416.5 | 1.75× faster |
| bitwise xor | 1,024 elements | 1,175.1 | 669.5 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 473.1 | 269.3 | 1.76× faster |
| sign | 1,024 elements | 1,579.3 | 896.8 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,100.0 | 13,100.0 | 1.76× faster |
| frombuffer | 3 elements | 272.5 | 154.0 | 1.77× faster |
| logical or | 1,024 elements | 1,582.6 | 894.3 | 1.77× faster |
| ndim | 3 elements | 214.5 | 121.0 | 1.77× faster |
| copysign | 3 elements | 438.0 | 247.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| divide | 3 elements | 418.9 | 236.1 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 479.3 | 269.9 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,800.0 | 13,400.0 | 1.78× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,670.0 | 940.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| empty | 3 elements | 193.6 | 108.8 | 1.78× faster |
| Output reuse: square | 512 × 3, float64 | 855.0 | 480.0 | 1.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,850.0 | 1.78× faster |
| 2D vector subtraction | pre-existing rows | 476.3 | 267.0 | 1.78× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,096.0 | 613.4 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 472.7 | 264.2 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,900.0 | 1.79× faster |
| frombuffer | 1,024 elements | 270.0 | 150.5 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 3,040.0 | 1,690.0 | 1.80× faster |
| integer absolute | 1,024 elements, int64 | 1,002.7 | 557.3 | 1.80× faster |
| flip | 3 elements | 497.5 | 276.0 | 1.80× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,050.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,900.0 | 13,800.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 3,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,600.0 | 1.81× faster |
| fabs | 3 elements | 393.0 | 217.0 | 1.81× faster |
| linalg.norm | 1,024 elements | 1,595.3 | 879.2 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 3,250.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| trunc | 3 elements | 412.0 | 226.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,550.0 | 2,500.0 | 1.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,630.0 | 15,165.0 | 1.82× faster |
| Output reuse: round | 512 × 3, float64 | 1,640.0 | 900.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 2,300.0 | 1.83× faster |
| integer true divide | 1,024 elements, int64 | 2,532.3 | 1,386.0 | 1.83× faster |
| var | 1,024 elements | 11,888.5 | 6,499.0 | 1.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,665.0 | 15,120.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 3,550.0 | 1.83× faster |
| integer abs | 1,024 elements, int64 | 1,031.7 | 563.4 | 1.83× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 867.2 | 472.6 | 1.83× faster |
| diagonal | 1 × 3 | 696.5 | 379.5 | 1.84× faster |
| negative | 1,024 elements | 723.1 | 393.3 | 1.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,050.0 | 570.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,900.0 | 3,200.0 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,250.0 | 2,300.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,750.0 | 12,850.0 | 1.85× faster |
| abs | 1,024 elements | 743.4 | 402.0 | 1.85× faster |
| squeeze | 1 × 3 | 359.0 | 194.0 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 2,560.8 | 1,382.2 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,300.0 | 3,400.0 | 1.85× faster |
| floor divide | 3 elements | 470.7 | 253.7 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 3,600.0 | 1.86× faster |
| Output reuse: trunc | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,541.8 | 1,363.7 | 1.86× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,000.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,300.0 | 1.87× faster |
| Output reuse: radians | 8 × 3, float64 | 430.0 | 230.0 | 1.87× faster |
| Output reuse: isinf | 512 × 3, float64 | 730.0 | 390.0 | 1.87× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,600.0 | 12,600.0 | 1.87× faster |
| size | 3 elements | 243.5 | 130.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,915.0 | 6,875.0 | 1.88× faster |
| logical and | 1,024 elements | 1,582.6 | 842.1 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,920.0 | 2,615.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,550.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 5,200.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,000.0 | 5,300.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,000.0 | 5,300.0 | 1.89× faster |
| fmax | 3 elements | 468.0 | 248.0 | 1.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,735.0 | 15,210.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,900.0 | 1.90× faster |
| fmin | 3 elements | 481.5 | 253.5 | 1.90× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,800.0 | 2,000.0 | 1.90× faster |
| Output reuse: sin | 8 × 3, float64 | 475.0 | 250.0 | 1.90× faster |
| zeros | 1,024 elements | 327.1 | 172.0 | 1.90× faster |
| absolute | 1,024 elements | 746.0 | 392.2 | 1.90× faster |
| operator.xor | 1,024 elements | 1,192.4 | 626.6 | 1.90× faster |
| size | 1,024 elements | 247.5 | 130.0 | 1.90× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,037.7 | 544.8 | 1.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 800.0 | 420.0 | 1.90× faster |
| interp.periodic | 1,024 elements | 52,372.5 | 27,470.5 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.0 | 12,000.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,750.0 | 11,900.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,900.0 | 3,600.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,700.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,500.0 | 1.92× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 380.0 | 1.92× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,350.0 | 3,300.0 | 1.92× faster |
| empty like | 3 elements | 333.0 | 173.0 | 1.92× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| Array method: min | 1,024 elements | 890.3 | 461.8 | 1.93× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 810.0 | 420.0 | 1.93× faster |
| diagonal | 32 × 32 | 729.5 | 378.0 | 1.93× faster |
| unique | 1,024 elements | 15,452.0 | 7,981.0 | 1.94× faster |
| isscalar | 3 elements | 643.0 | 332.0 | 1.94× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,835.0 | 6,620.0 | 1.94× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 485.0 | 250.0 | 1.94× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,450.8 | 3,840.6 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,750.0 | 900.0 | 1.94× faster |
| ndim | 1,024 elements | 214.0 | 110.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,800.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,900.0 | 1.95× faster |
| isscalar | 1,024 elements | 658.5 | 338.0 | 1.95× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,320.0 | 1,190.0 | 1.95× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,850.0 | 3,000.0 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 3,897.9 | 1,996.1 | 1.95× faster |
| Output reuse: abs | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,685.0 | 12,075.0 | 1.96× faster |
| less equal | 1,024 elements | 728.6 | 370.9 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 3,500.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,500.0 | 11,900.0 | 1.97× faster |
| multiply | 1,024 elements | 794.6 | 402.2 | 1.98× faster |
| Array method: max | 1,024 elements | 888.5 | 449.4 | 1.98× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.0 | 490.0 | 1.98× faster |
| not equal | 1,024 elements | 731.9 | 369.7 | 1.98× faster |
| mod | 1,024 elements | 14,956.0 | 7,533.1 | 1.99× faster |
| remainder | 1,024 elements | 14,935.0 | 7,507.9 | 1.99× faster |
| add | 1,024 elements | 804.0 | 404.1 | 1.99× faster |
| subtract | 1,024 elements | 786.9 | 395.0 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,950.0 | 11,500.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 3,800.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 850.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,850.0 | 11,400.0 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,100.0 | 13,940.0 | 2.02× faster |
| empty | 1,024 elements | 240.6 | 119.3 | 2.02× faster |
| integer add | 3 elements, int64 | 400.0 | 197.9 | 2.02× faster |
| Output reuse: rint | 512 × 3, float64 | 840.0 | 415.0 | 2.02× faster |
| nvarray | 1,024 elements | 323.3 | 159.5 | 2.03× faster |
| degrees | 3 elements | 388.8 | 191.6 | 2.03× faster |
| normalize | 1,024 elements | 3,197.0 | 1,575.3 | 2.03× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,700.0 | 2.04× faster |
| var | 3 elements | 10,250.5 | 5,030.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,200.0 | 5,000.0 | 2.04× faster |
| rad2deg | 3 elements | 388.0 | 189.6 | 2.05× faster |
| square | 3 elements | 428.0 | 208.5 | 2.05× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,390.0 | 2,620.0 | 2.06× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,650.0 | 800.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| rint | 3 elements | 410.5 | 198.5 | 2.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 415.3 | 200.7 | 2.07× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 2,700.0 | 2.07× faster |
| sinh | 3 elements | 449.5 | 216.0 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,560.0 | 2,670.0 | 2.08× faster |
| deg2rad | 3 elements | 384.7 | 184.7 | 2.08× faster |
| exp | 3 elements | 432.5 | 207.5 | 2.08× faster |
| fmin.different | 3 elements | 426.0 | 204.0 | 2.09× faster |
| isinf | 1,024 elements | 692.5 | 331.0 | 2.09× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| bitwise or | 1,024 elements | 1,165.4 | 555.6 | 2.10× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,070.0 | 510.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,150.0 | 1,500.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| arcsin | 3 elements | 430.0 | 204.5 | 2.10× faster |
| logical xor | 3 elements | 432.3 | 205.5 | 2.10× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer multiply | 1,024 elements, int64 | 1,104.3 | 523.9 | 2.11× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,400.0 | 9,200.0 | 2.11× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,600.0 | 3,600.0 | 2.11× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 900.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,700.0 | 2.11× faster |
| radians | 3 elements | 387.1 | 183.1 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,400.0 | 3,500.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| equal | 1,024 elements | 718.3 | 339.0 | 2.12× faster |
| arctan | 3 elements | 408.5 | 192.5 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,950.0 | 2,800.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,550.0 | 1,200.0 | 2.12× faster |
| expm1 | 3 elements | 429.5 | 202.0 | 2.13× faster |
| log | 3 elements | 428.5 | 201.5 | 2.13× faster |
| less | 1,024 elements | 729.1 | 342.7 | 2.13× faster |
| greater | 1,024 elements | 720.5 | 338.6 | 2.13× faster |
| Array method: copy | 3 elements | 268.0 | 125.9 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,100.0 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 490.0 | 230.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,900.0 | 3,700.0 | 2.14× faster |
| arctan2 | 1,024 elements | 13,940.0 | 6,521.0 | 2.14× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,390.0 | 650.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,700.0 | 3,600.0 | 2.14× faster |
| Arguments: fromiter count | 8 Python integers | 770.0 | 360.0 | 2.14× faster |
| square | 1,024 elements | 780.0 | 364.5 | 2.14× faster |
| log1p | 3 elements | 407.0 | 190.0 | 2.14× faster |
| Array method: flatten | 3 elements | 275.7 | 128.7 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,650.0 | 3,100.0 | 2.15× faster |
| array | 3 elements | 404.1 | 188.3 | 2.15× faster |
| greater equal | 1,024 elements | 739.0 | 344.2 | 2.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,600.0 | 2.15× faster |
| Output reuse: floor | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,300.0 | 600.0 | 2.17× faster |
| where(condition): 2d | 512 × 2 | 6,530.0 | 3,010.0 | 2.17× faster |
| log2 | 3 elements | 438.5 | 202.0 | 2.17× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,700.0 | 8,600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,800.0 | 9,100.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| integer floor divide | 3 elements, int64 | 426.8 | 195.9 | 2.18× faster |
| integer multiply | 3 elements, int64 | 404.2 | 185.4 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| log10 | 3 elements | 428.0 | 196.0 | 2.18× faster |
| Output reuse: greater equal | 512 × 3, float64 | 940.0 | 430.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 3D vector component-wise division | pre-existing rows | 468.0 | 213.8 | 2.19× faster |
| in-place mod | 1,024 elements | 8,100.0 | 3,700.0 | 2.19× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,075.5 | 491.1 | 2.19× faster |
| Output reuse: add | 512 × 3, float64 | 1,140.0 | 520.0 | 2.19× faster |
| logical or | 3 elements | 439.3 | 200.1 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,300.0 | 2,400.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,550.0 | 9,300.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,950.0 | 4,500.0 | 2.21× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,890.0 | 1,305.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,750.0 | 4,400.0 | 2.22× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 185.0 | 2.22× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,465.0 | 660.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,650.0 | 9,300.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D vector component-wise division | pre-existing rows | 467.8 | 210.5 | 2.22× faster |
| fromiter | 3 elements | 710.5 | 319.5 | 2.22× faster |
| integer mod | 1,024 elements, int64 | 7,745.4 | 3,478.6 | 2.23× faster |
| atleast 2d | 1,024 elements | 618.0 | 277.5 | 2.23× faster |
| arctan2 | 3 elements | 465.3 | 208.8 | 2.23× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 260.0 | 2.23× faster |
| integer greater | 1,024 elements, int64 | 790.5 | 354.1 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,200.0 | 8,600.0 | 2.23× faster |
| power | 1,024 elements | 19,202.0 | 8,596.7 | 2.23× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 850.0 | 2.24× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 850.0 | 2.24× faster |
| matmul | 1,024 elements | 1,016.4 | 454.6 | 2.24× faster |
| integer remainder | 3 elements, int64 | 421.1 | 188.2 | 2.24× faster |
| pow | 1,024 elements | 19,252.0 | 8,602.5 | 2.24× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,100.0 | 2.24× faster |
| integer remainder | 1,024 elements, int64 | 8,012.9 | 3,576.9 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,500.0 | 2,900.0 | 2.24× faster |
| integer subtract | 3 elements, int64 | 413.4 | 184.2 | 2.24× faster |
| Array protocol: pickle | 3 int64 elements | 6,254.4 | 2,781.8 | 2.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,750.0 | 3,000.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,450.0 | 12,200.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 600.0 | 2.25× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 880.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| atleast 2d | 3 elements | 623.5 | 277.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,700.0 | 12,300.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,500.0 | 4,200.0 | 2.26× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,670.0 | 13,990.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,850.0 | 12,300.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| integer less | 1,024 elements, int64 | 797.5 | 350.9 | 2.27× faster |
| floor | 3 elements | 398.5 | 175.3 | 2.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,705.0 | 750.0 | 2.27× faster |
| Output reuse: positive | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: sqrt | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: greater | 512 × 3, float64 | 980.0 | 430.0 | 2.28× faster |
| empty like | 1,024 elements | 379.5 | 166.5 | 2.28× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,140.0 | 500.0 | 2.28× faster |
| Array method: astype | 1,024 elements | 973.4 | 426.8 | 2.28× faster |
| Output reuse: less equal | 512 × 3, float64 | 970.0 | 425.0 | 2.28× faster |
| left shift | 3 elements | 425.4 | 186.3 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,050.0 | 4,400.0 | 2.28× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,647.7 | 3,347.0 | 2.28× faster |
| right shift | 3 elements | 423.7 | 185.4 | 2.29× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| rint | 1,024 elements | 776.0 | 339.5 | 2.29× faster |
| cumprod | 1,024 elements | 4,955.7 | 2,167.7 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,450.0 | 11,550.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 29,700.0 | 12,900.0 | 2.30× faster |
| integer pow | 3 elements, int64 | 420.8 | 182.5 | 2.31× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 650.0 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,000.0 | 12,100.0 | 2.31× faster |
| integer greater equal | 1,024 elements, int64 | 825.0 | 356.5 | 2.31× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,191.5 | 513.4 | 2.32× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,550.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,200.0 | 11,700.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,000.0 | 11,600.0 | 2.33× faster |
| integer power | 3 elements, int64 | 425.7 | 182.6 | 2.33× faster |
| integer greater equal | 3 elements, int64 | 430.8 | 184.7 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.0 | 8,700.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: invert | 8 × 3, int64 | 420.0 | 180.0 | 2.33× faster |
| concatenate | 3 elements | 764.5 | 327.5 | 2.33× faster |
| Output reuse: amax | 512 × 3, float64 | 16,120.0 | 6,900.0 | 2.34× faster |
| isnan | 3 elements | 387.0 | 165.5 | 2.34× faster |
| argmax | 1,024 elements | 1,310.0 | 559.5 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 1,900.0 | 2.34× faster |
| bitwise xor | 3 elements | 420.5 | 179.5 | 2.34× faster |
| isfinite | 3 elements | 417.0 | 178.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,450.0 | 2.34× faster |
| integer less equal | 1,024 elements, int64 | 826.5 | 352.2 | 2.35× faster |
| bitwise and | 3 elements | 421.4 | 179.5 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,000.0 | 2.35× faster |
| integer mod | 3 elements, int64 | 428.5 | 182.3 | 2.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 850.0 | 2.35× faster |
| sqrt out | 8 elements | 400.0 | 170.0 | 2.35× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,790.0 | 760.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,650.0 | 700.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 432.7 | 183.5 | 2.36× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 550.0 | 2.36× faster |
| copy | 3 elements | 508.0 | 214.5 | 2.37× faster |
| ceil | 3 elements | 399.3 | 168.6 | 2.37× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| integer less | 3 elements, int64 | 432.1 | 182.2 | 2.37× faster |
| signbit | 3 elements | 411.5 | 173.5 | 2.37× faster |
| nanmin | 1,024 elements, finite/NaN | 3,405.5 | 1,434.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 2,100.0 | 2.38× faster |
| nanmax | 1,024 elements, finite/NaN | 3,413.5 | 1,431.5 | 2.38× faster |
| logical and | 3 elements | 427.2 | 179.1 | 2.39× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| isinf | 3 elements | 389.5 | 163.0 | 2.39× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,000.0 | 4,600.0 | 2.39× faster |
| less equal | 3 elements | 438.6 | 182.7 | 2.40× faster |
| integer not equal | 3 elements, int64 | 429.4 | 178.7 | 2.40× faster |
| integer negative | 1,024 elements, int64 | 661.3 | 275.2 | 2.40× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,635.0 | 680.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,700.0 | 2.41× faster |
| integer pow | 1,024 elements, int64 | 2,209.0 | 915.1 | 2.41× faster |
| integer greater | 3 elements, int64 | 432.0 | 178.8 | 2.42× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,800.0 | 2,400.0 | 2.42× faster |
| hypot | 3 elements | 428.5 | 177.3 | 2.42× faster |
| greater equal | 3 elements | 445.1 | 184.1 | 2.42× faster |
| Arguments: bincount weights | 8 elements | 630.0 | 260.0 | 2.42× faster |
| less | 3 elements | 441.9 | 182.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,100.0 | 2,100.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| bitwise or | 3 elements | 435.0 | 179.1 | 2.43× faster |
| integer power | 1,024 elements, int64 | 2,214.5 | 911.4 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 8,550.0 | 2.43× faster |
| Array method: astype | 3 elements | 364.8 | 149.9 | 2.43× faster |
| dot | 1,024 elements | 884.3 | 363.2 | 2.43× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: astype dtype | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,000.0 | 8,200.0 | 2.44× faster |
| integer divmod | 3 elements, int64 | 1,085.7 | 445.0 | 2.44× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,900.0 | 2,400.0 | 2.46× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,010.0 | 410.0 | 2.46× faster |
| not equal | 3 elements | 445.2 | 180.7 | 2.46× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 2,800.0 | 2.46× faster |
| equal | 3 elements | 439.8 | 178.3 | 2.47× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,600.0 | 2.47× faster |
| Output reuse: isinf | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: isfinite | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer less equal | 3 elements, int64 | 442.4 | 178.7 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,800.0 | 10,800.0 | 2.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,390.0 | 560.0 | 2.48× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.0 | 390.0 | 2.49× faster |
| Output reuse: amin | 512 × 3, float64 | 15,740.0 | 6,320.0 | 2.49× faster |
| column stack | 1,024 elements | 3,578.0 | 1,436.0 | 2.49× faster |
| round.decimals | 3 elements | 2,717.0 | 1,088.5 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| maximum | 3 elements | 449.3 | 179.5 | 2.50× faster |
| bincount | 3 elements | 521.0 | 207.5 | 2.51× faster |
| Output reuse: equal | 512 × 3, float64 | 980.0 | 390.0 | 2.51× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,300.0 | 2,500.0 | 2.52× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,050.0 | 2,400.0 | 2.52× faster |
| Output reuse: sign | 512 × 3, float64 | 1,540.0 | 610.0 | 2.52× faster |
| greater | 3 elements | 454.5 | 179.8 | 2.53× faster |
| Array method: flatten | 1,024 elements | 512.4 | 202.7 | 2.53× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,050.0 | 1,600.0 | 2.53× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,100.0 | 2,800.0 | 2.54× faster |
| arccos | 3 elements | 407.0 | 160.3 | 2.54× faster |
| minimum | 3 elements | 460.0 | 181.0 | 2.54× faster |
| operator.matmul | 1,024 elements | 1,087.0 | 427.5 | 2.54× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| around.decimals | 3 elements | 2,771.5 | 1,088.0 | 2.55× faster |
| operator.divmod | 3 elements | 1,103.8 | 433.3 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,400.0 | 8,400.0 | 2.55× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 417.5 | 163.5 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 920.0 | 360.0 | 2.56× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,860.0 | 1,510.0 | 2.56× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| squeeze | 1 × 16 × 64 | 369.0 | 144.0 | 2.56× faster |
| Output reuse: less | 512 × 3, float64 | 1,000.0 | 390.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,450.0 | 10,700.0 | 2.57× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,050.0 | 1,965.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.power | 1,024 elements, int64 | 2,189.1 | 849.7 | 2.58× faster |
| integer operator.less | 1,024 elements, int64 | 814.4 | 315.9 | 2.58× faster |
| reshape | 1,024 elements | 729.0 | 282.5 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,550.0 | 600.0 | 2.58× faster |
| tan | 3 elements | 395.6 | 153.1 | 2.58× faster |
| integer not equal | 1,024 elements, int64 | 809.1 | 312.8 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,300.0 | 8,200.0 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: tobytes order | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| integer operator.multiply | 3 elements, int64 | 435.0 | 167.1 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,300.0 | 7,400.0 | 2.61× faster |
| count nonzero | 3 elements | 309.5 | 118.5 | 2.61× faster |
| sin | 3 elements | 393.6 | 150.5 | 2.62× faster |
| Output reuse: add | 8 × 3, float64 | 680.0 | 260.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,700.0 | 2.62× faster |
| arange | 3 elements | 480.2 | 183.4 | 2.62× faster |
| integer positive | 3 elements, int64 | 380.0 | 145.1 | 2.62× faster |
| transpose | 1 × 3 | 406.0 | 155.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,250.0 | 10,400.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,050.0 | 400.0 | 2.62× faster |
| bitwise invert | 3 elements | 389.2 | 148.2 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,800.0 | 10,200.0 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,600.0 | 10,500.0 | 2.63× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,030.0 | 390.0 | 2.64× faster |
| cos | 3 elements | 392.5 | 148.4 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,000.0 | 10,200.0 | 2.65× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,000.0 | 2.65× faster |
| operator.floordiv | 3 elements | 474.9 | 178.9 | 2.65× faster |
| bitwise not | 3 elements | 388.6 | 146.2 | 2.66× faster |
| invert | 3 elements | 391.1 | 147.1 | 2.66× faster |
| integer operator.greater equal | 1,024 elements, int64 | 850.9 | 319.3 | 2.66× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| integer negative | 3 elements, int64 | 403.2 | 151.2 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| nonzero | 3 elements | 589.0 | 220.5 | 2.67× faster |
| result type | 1,024 elements | 209.0 | 78.2 | 2.67× faster |
| indices | 32 × 32 | 4,218.5 | 1,576.0 | 2.68× faster |
| integer operator.subtract | 3 elements, int64 | 513.7 | 191.8 | 2.68× faster |
| positive | 3 elements | 393.9 | 147.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,500.0 | 2.68× faster |
| unravel index | 3 elements | 900.5 | 336.0 | 2.68× faster |
| result type | 3 elements | 208.8 | 77.9 | 2.68× faster |
| Arguments: interp period | 512 elements | 20,700.0 | 7,715.0 | 2.68× faster |
| shape | 3 elements | 239.0 | 89.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,600.0 | 9,900.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Array method: copy | 1,024 elements | 517.8 | 192.6 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,100.0 | 7,100.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| integer operator.greater | 1,024 elements, int64 | 848.7 | 314.9 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,700.0 | 9,900.0 | 2.70× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,120.0 | 415.0 | 2.70× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| shape | 1,024 elements | 239.0 | 88.5 | 2.70× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,800.0 | 7,700.0 | 2.70× faster |
| concatenate | 1,024 elements | 1,372.0 | 507.5 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,150.0 | 1,900.0 | 2.71× faster |
| transpose | 16 × 64 | 404.0 | 149.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,700.0 | 2,100.0 | 2.71× faster |
| logical not | 3 elements | 397.2 | 146.1 | 2.72× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 250.0 | 2.72× faster |
| Output reuse: divide | 8 × 3, float64 | 680.0 | 250.0 | 2.72× faster |
| integer operator.negative | 1,024 elements, int64 | 762.4 | 279.9 | 2.72× faster |
| inner | 1,024 elements | 1,117.0 | 410.0 | 2.72× faster |
| sign | 3 elements | 401.4 | 146.8 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| integer equal | 1,024 elements, int64 | 833.4 | 304.4 | 2.74× faster |
| true divide | 3 elements | 631.8 | 230.4 | 2.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 870.9 | 317.1 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,650.0 | 600.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 620.0 | 225.0 | 2.76× faster |
| Arguments: searchsorted right | 512 elements | 1,130.0 | 410.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,950.0 | 2.77× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 650.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| squared length | 1,024 elements | 925.9 | 333.3 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,950.0 | 4,300.0 | 2.78× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,060.0 | 1,460.0 | 2.78× faster |
| operator.right shift | 3 elements | 453.9 | 163.2 | 2.78× faster |
| invert | 1,024 elements | 1,045.4 | 375.3 | 2.79× faster |
| integer maximum | 3 elements, int64 | 402.9 | 144.6 | 2.79× faster |
| bitwise invert | 1,024 elements | 1,046.6 | 375.5 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| operator.left shift | 3 elements | 456.0 | 163.4 | 2.79× faster |
| frombuffer.offset | 1,024 elements | 573.5 | 205.5 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| integer operator.bitwise and | 3 elements, int64 | 445.8 | 159.5 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,600.0 | 2,000.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: subtract | 8 × 3, float64 | 700.0 | 250.0 | 2.80× faster |
| integer abs | 3 elements, int64 | 383.2 | 136.6 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,800.0 | 2.81× faster |
| integer minimum | 3 elements, int64 | 427.7 | 152.4 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| bitwise not | 1,024 elements | 1,061.2 | 377.3 | 2.81× faster |
| integer absolute | 3 elements, int64 | 378.8 | 134.6 | 2.81× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 1,900.0 | 2.82× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,350.0 | 1,900.0 | 2.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 33,800.0 | 12,000.0 | 2.82× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 390.0 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| Array method: prod | 3 elements | 708.5 | 250.5 | 2.83× faster |
| integer operator.power | 3 elements, int64 | 448.4 | 158.5 | 2.83× faster |
| reshape | 3 elements | 751.5 | 265.5 | 2.83× faster |
| integer operator.bitwise or | 3 elements, int64 | 451.8 | 159.5 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 6,600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.0 | 6,600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.remainder | 3 elements, int64 | 464.7 | 163.1 | 2.85× faster |
| Output reuse: invert | 512 × 3, int64 | 1,240.0 | 435.0 | 2.85× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,370.8 | 479.7 | 2.86× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,150.0 | 1,800.0 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,650.0 | 920.0 | 2.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,700.0 | 2.88× faster |
| operator.xor | 3 elements | 460.6 | 159.8 | 2.88× faster |
| interp.unordered | 1,024 elements | 42,862.0 | 14,858.5 | 2.88× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 1,900.0 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| integer operator.less | 3 elements, int64 | 444.0 | 152.8 | 2.91× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,650.0 | 4,000.0 | 2.91× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,340.0 | 460.0 | 2.91× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,800.0 | 2.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| integer operator.greater equal | 3 elements, int64 | 450.7 | 154.4 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| integer operator.equal | 1,024 elements, int64 | 798.5 | 271.9 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| integer operator.not equal | 3 elements, int64 | 447.6 | 152.2 | 2.94× faster |
| integer operator.not equal | 1,024 elements, int64 | 800.7 | 272.2 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| absolute | 3 elements | 407.2 | 138.1 | 2.95× faster |
| take | 1,024 elements | 4,568.5 | 1,544.0 | 2.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,340.0 | 2,140.0 | 2.96× faster |
| integer operator.greater | 3 elements, int64 | 452.0 | 152.3 | 2.97× faster |
| integer operator.negative | 3 elements, int64 | 405.4 | 136.3 | 2.97× faster |
| random.rand | 1,024 elements | 7,236.0 | 2,425.5 | 2.98× faster |
| sqrt | 3 elements | 387.7 | 129.9 | 2.98× faster |
| squared distance | 1,024 elements | 1,956.8 | 654.1 | 2.99× faster |
| integer operator.equal | 3 elements, int64 | 453.8 | 151.6 | 2.99× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 400.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| copy | 1,024 elements | 869.0 | 289.5 | 3.00× faster |
| Array protocol: contains | 1,024 int64 elements | 2,417.7 | 805.3 | 3.00× faster |
| integer operator.less equal | 3 elements, int64 | 460.3 | 153.1 | 3.01× faster |
| abs | 3 elements | 410.4 | 136.5 | 3.01× faster |
| integer operator.invert | 1,024 elements, int64 | 1,035.7 | 343.3 | 3.02× faster |
| 3D vector absolute value | pre-existing rows | 414.3 | 137.0 | 3.02× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,425.0 | 800.0 | 3.03× faster |
| 2D vector absolute value | pre-existing rows | 414.0 | 136.5 | 3.03× faster |
| Output reuse: fmax | 8 × 3, float64 | 700.0 | 230.0 | 3.04× faster |
| integer subtract | 1,024 elements, int64 | 1,112.0 | 364.3 | 3.05× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,700.0 | 3.06× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,560.0 | 510.0 | 3.06× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,010.0 | 330.0 | 3.06× faster |
| negative | 3 elements | 404.2 | 132.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,800.0 | 3.08× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,400.0 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| Output reuse: copysign | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| argmin | 1,024 elements | 1,348.0 | 436.0 | 3.09× faster |
| linspace: dtype=float64 | 512 samples | 7,030.0 | 2,270.0 | 3.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| Array method: prod | 1,024 elements | 1,807.0 | 581.5 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,520.0 | 810.0 | 3.11× faster |
| integer operator.invert | 3 elements, int64 | 390.8 | 125.6 | 3.11× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,090.0 | 350.0 | 3.11× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 330.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: fmin | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,680.0 | 1,175.0 | 3.13× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 2,100.0 | 3.14× faster |
| 2D vector unary plus | pre-existing rows | 425.2 | 134.9 | 3.15× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,505.0 | 4,595.0 | 3.16× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,700.0 | 1,800.0 | 3.17× faster |
| eye | 32 × 32 | 1,652.0 | 520.5 | 3.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,350.0 | 3.19× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,400.0 | 2,000.0 | 3.20× faster |
| Output reuse: sum | 512 × 3, float64 | 7,510.0 | 2,345.0 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,450.0 | 1,700.0 | 3.21× faster |
| bool | scalar 1,024 | 281.5 | 87.5 | 3.22× faster |
| 3D vector unary plus | pre-existing rows | 426.8 | 132.6 | 3.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,450.0 | 2,000.0 | 3.23× faster |
| Output reuse: maximum | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,100.0 | 650.0 | 3.23× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| divmod | 1,024 elements | 14,497.0 | 4,472.8 | 3.24× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,250.0 | 5,000.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| operator.divmod | 1,024 elements | 8,959.5 | 2,752.5 | 3.26× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,300.0 | 3.26× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,500.0 | 460.0 | 3.26× faster |
| Array method: all | 1,024 elements | 2,439.8 | 747.4 | 3.26× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,040.0 | 930.0 | 3.27× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,570.0 | 480.0 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 550.0 | 3.27× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,950.0 | 3.28× faster |
| integer divmod | 1,024 elements, int64 | 9,798.2 | 2,984.9 | 3.28× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,480.0 | 450.0 | 3.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,500.0 | 4,400.0 | 3.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,650.0 | 500.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,950.0 | 1,800.0 | 3.31× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,900.0 | 3,900.0 | 3.31× faster |
| frombuffer.offset | 3 elements | 572.5 | 173.0 | 3.31× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,600.0 | 4,400.0 | 3.32× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,520.0 | 1,060.0 | 3.32× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,118.7 | 335.0 | 3.34× faster |
| random.rand | 3 elements | 689.0 | 206.0 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,350.0 | 1,300.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| Arguments: fromiter count | 512 Python integers | 8,455.0 | 2,520.0 | 3.36× faster |
| bincount | 1,024 elements | 1,564.5 | 466.0 | 3.36× faster |
| Arguments: index range | 512 × 3, float64 | 28,290.0 | 8,425.0 | 3.36× faster |
| bool | scalar 3 | 291.0 | 86.5 | 3.36× faster |
| count nonzero | 1,024 elements | 1,052.5 | 312.5 | 3.37× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,360.0 | 700.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 970.2 | 287.3 | 3.38× faster |
| sort | 3 elements, non-monotonic | 989.5 | 293.0 | 3.38× faster |
| isclose | 1,024 elements | 20,133.5 | 5,961.5 | 3.38× faster |
| unique: return counts | 512 elements | 14,560.0 | 4,310.0 | 3.38× faster |
| linspace: endpoint=False | 512 samples | 5,580.0 | 1,650.0 | 3.38× faster |
| Arguments: index range | 8 × 3, float64 | 2,255.0 | 665.0 | 3.39× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,100.0 | 4,450.0 | 3.39× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,300.0 | 4,800.0 | 3.40× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,864.0 | 9,672.2 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| integer operator.absolute | 3 elements, int64 | 402.9 | 118.4 | 3.40× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 4,200.0 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 980.6 | 288.0 | 3.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,850.0 | 3.41× faster |
| linspace: dtype=bool | 512 samples | 8,110.0 | 2,380.0 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 3,900.0 | 3.41× faster |
| Array method: min | 3 elements | 668.1 | 195.9 | 3.41× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,570.0 | 460.0 | 3.41× faster |
| 2D vector addition | indexed row, tuple as right operand | 993.7 | 290.9 | 3.42× faster |
| Array method: max | 3 elements | 672.2 | 196.7 | 3.42× faster |
| array equiv | 3 elements | 1,969.0 | 576.0 | 3.42× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| vstack | 1,024 elements | 3,368.5 | 984.0 | 3.42× faster |
| linspace: dtype=int64 | 512 samples | 8,770.0 | 2,560.0 | 3.43× faster |
| Output reuse: greater equal | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| Output reuse: clip | 8 × 3, float64 | 2,160.0 | 630.0 | 3.43× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,170.0 | 340.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,400.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,940.0 | 850.0 | 3.46× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| column stack | 3 elements | 2,260.0 | 651.5 | 3.47× faster |
| 2D vector addition | indexed row, tuple as left operand | 968.7 | 279.1 | 3.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| Output reuse: less equal | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| Output reuse: greater | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,019.1 | 292.9 | 3.48× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,420.0 | 2,705.0 | 3.48× faster |
| integer operator.positive | 3 elements, int64 | 428.5 | 123.0 | 3.48× faster |
| array equal | 3 elements | 1,557.5 | 447.0 | 3.48× faster |
| diff | 1,024 elements | 3,130.5 | 894.5 | 3.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,350.0 | 4,100.0 | 3.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,000.0 | 3,700.0 | 3.51× faster |
| random.uniform | 1,024 elements | 9,344.5 | 2,657.0 | 3.52× faster |
| integer floor divide | 1,024 elements, int64 | 7,825.7 | 2,223.2 | 3.52× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,690.0 | 480.0 | 3.52× faster |
| moveaxis | 1 × 3 | 2,531.0 | 718.5 | 3.52× faster |
| Output reuse: equal | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.0 | 4,100.0 | 3.52× faster |
| diag | 32 elements | 1,699.5 | 481.5 | 3.53× faster |
| where | 1,024 elements | 2,291.8 | 649.3 | 3.53× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,035.7 | 292.1 | 3.55× faster |
| integer operator.add | 3 elements, int64 | 602.7 | 169.8 | 3.55× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| Array protocol: iter | 1,024 int64 elements | 32,869.0 | 9,240.4 | 3.56× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,034.2 | 290.7 | 3.56× faster |
| operator.floordiv | 1,024 elements | 7,873.2 | 2,210.6 | 3.56× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,430.0 | 680.0 | 3.57× faster |
| divmod | 3 elements | 1,138.5 | 318.4 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 991.2 | 277.1 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 966.5 | 270.1 | 3.58× faster |
| linspace: retstep=True | 512 samples | 6,470.0 | 1,805.0 | 3.58× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 992.2 | 276.6 | 3.59× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 980.2 | 272.8 | 3.59× faster |
| Array method: sum | 1,024 elements | 944.8 | 262.9 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| array equal | 1,024 elements | 2,220.5 | 616.5 | 3.60× faster |
| 3D vector negation | pre-existing rows | 436.2 | 120.9 | 3.61× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,060.0 | 570.0 | 3.61× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,017.3 | 281.4 | 3.62× faster |
| fromiter | 1,024 elements | 18,088.0 | 5,000.0 | 3.62× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,250.0 | 345.0 | 3.62× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector negation | pre-existing rows | 438.7 | 120.9 | 3.63× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,026.1 | 282.4 | 3.63× faster |
| vstack | 3 elements | 2,555.5 | 703.0 | 3.64× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 220.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,550.0 | 1,800.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 3,600.0 | 3.64× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,028.3 | 281.8 | 3.65× faster |
| integer add | 1,024 elements, int64 | 1,056.2 | 288.8 | 3.66× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,720.0 | 470.0 | 3.66× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 384.5 | 105.0 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,120.0 | 850.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,050.0 | 4,100.0 | 3.67× faster |
| diag | 3 elements | 1,375.0 | 374.5 | 3.67× faster |
| diff | 3 elements | 2,210.0 | 601.5 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,011.2 | 275.1 | 3.68× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,265.0 | 615.0 | 3.68× faster |
| fliplr | 3 elements | 448.0 | 121.5 | 3.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,600.0 | 3.69× faster |
| cumsum | 1,024 elements | 3,808.0 | 1,031.0 | 3.69× faster |
| ix  | 1,024 elements | 2,189.1 | 592.5 | 3.69× faster |
| moveaxis | 16 × 64 | 2,497.0 | 675.5 | 3.70× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: less | 8 × 3, float64 | 740.0 | 200.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 4,200.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,200.0 | 4,100.0 | 3.71× faster |
| identity | 2 × 2 | 1,679.5 | 453.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| fliplr | 1,024 elements | 448.0 | 120.5 | 3.72× faster |
| ptp | 1,024 elements | 3,034.0 | 813.0 | 3.73× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 1,500.0 | 3.73× faster |
| array equiv | 1,024 elements | 2,604.0 | 697.5 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,500.0 | 2,000.0 | 3.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,200.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| in-place left shift | 1,024 elements | 1,500.0 | 400.0 | 3.75× faster |
| flatnonzero | 3 elements | 1,134.0 | 301.5 | 3.76× faster |
| 2D vector addition | existing row, tuple as right operand | 761.3 | 202.4 | 3.76× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,300.0 | 3.77× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 450.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,690.0 | 710.0 | 3.79× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 754.8 | 199.2 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,900.0 | 3,400.0 | 3.79× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| Array method: any | 3 elements | 1,421.5 | 374.0 | 3.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,550.0 | 930.0 | 3.82× faster |
| trace | 32 × 32 | 1,261.0 | 330.0 | 3.82× faster |
| 2D vector subtraction | existing row, tuple as right operand | 761.2 | 199.2 | 3.82× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,715.0 | 710.0 | 3.82× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,570.0 | 410.0 | 3.83× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,150.0 | 300.0 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,024.8 | 267.1 | 3.84× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,350.0 | 4,000.0 | 3.84× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 3,700.0 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,050.0 | 3,400.0 | 3.84× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,690.0 | 440.0 | 3.84× faster |
| allclose | 1,024 elements | 22,526.0 | 5,862.5 | 3.84× faster |
| 3D vector addition | existing row, tuple as right operand | 792.1 | 206.0 | 3.85× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| int64 | scalar 3 | 327.5 | 84.5 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| Arguments: take clip | 8 × 3, float64 | 1,165.0 | 300.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 1,800.0 | 3.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,400.0 | 3,700.0 | 3.89× faster |
| eye | 2 × 2 | 1,428.0 | 366.5 | 3.90× faster |
| Array protocol: iter | 3 int64 elements | 619.1 | 158.7 | 3.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,050.0 | 3,600.0 | 3.90× faster |
| ix  | 3 elements | 2,228.6 | 570.7 | 3.91× faster |
| int64 | scalar 1,024 | 330.0 | 84.5 | 3.91× faster |
| amin | 1,024 elements | 1,624.1 | 415.3 | 3.91× faster |
| Arguments: searchsorted right | 8 elements | 1,095.0 | 280.0 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,950.0 | 3,300.0 | 3.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,500.0 | 1,400.0 | 3.93× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,750.0 | 700.0 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,700.0 | 940.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,300.0 | 3.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 200.0 | 3.95× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,880.0 | 3,260.0 | 3.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,050.0 | 3,300.0 | 3.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,770.0 | 700.0 | 3.96× faster |
| intp | scalar 3 | 334.5 | 84.5 | 3.96× faster |
| intp | scalar 1,024 | 341.0 | 86.0 | 3.97× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,445.0 | 2,380.0 | 3.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,200.0 | 3.97× faster |
| distance | 1,024 elements | 2,946.9 | 742.1 | 3.97× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,385.0 | 1,855.0 | 3.98× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,740.0 | 1,190.0 | 3.98× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.0 | 1,160.0 | 3.99× faster |
| 3D vector subtraction | existing row, tuple as right operand | 811.0 | 203.1 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 800.0 | 200.0 | 4.00× faster |
| identity | 32 × 32 | 2,293.0 | 572.5 | 4.01× faster |
| amax | 1,024 elements | 1,627.7 | 405.3 | 4.02× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,620.0 | 1,150.0 | 4.02× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 809.3 | 201.3 | 4.02× faster |
| linalg.det | 32 × 32 | 11,162.5 | 2,771.5 | 4.03× faster |
| take | 3 elements | 1,078.5 | 267.0 | 4.04× faster |
| positive | 1,024 elements | 864.6 | 213.2 | 4.06× faster |
| searchsorted | 1,024 elements | 15,686.5 | 3,868.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,380.0 | 340.0 | 4.06× faster |
| clip | 1,024 elements | 2,909.5 | 716.7 | 4.06× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| stack | 1,024 elements | 3,172.8 | 772.7 | 4.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 3,700.0 | 4.11× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,055.0 | 1,710.0 | 4.13× faster |
| unique: return index | 512 elements | 16,920.0 | 4,100.0 | 4.13× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 755.9 | 182.9 | 4.13× faster |
| trace | 1 × 3 | 1,242.5 | 300.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D vector addition | existing row, tuple as left operand | 763.3 | 183.3 | 4.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D vector subtraction | existing row, tuple as left operand | 779.7 | 186.2 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,500.0 | 3,700.0 | 4.19× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,100.0 | 3,600.0 | 4.19× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 749.8 | 178.5 | 4.20× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,950.0 | 5,700.0 | 4.20× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,320.0 | 790.0 | 4.20× faster |
| integer operator.add | 1,024 elements, int64 | 1,342.6 | 319.1 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as left operand | 798.1 | 189.5 | 4.21× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,950.0 | 700.0 | 4.21× faster |
| ravel multi index | 3 elements | 1,138.0 | 270.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,200.0 | 3,600.0 | 4.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,650.0 | 5,600.0 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,270.0 | 300.0 | 4.23× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,740.0 | 880.0 | 4.25× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,760.0 | 1,120.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 792.9 | 186.5 | 4.25× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 929.2 | 218.1 | 4.26× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,000.0 | 6,100.0 | 4.26× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,200.0 | 4.27× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 753.5 | 176.1 | 4.28× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 6,000.0 | 1,400.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,100.0 | 2,120.0 | 4.29× faster |
| broadcast arrays | 3 elements | 1,501.0 | 347.5 | 4.32× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 3D vector addition | existing row, tuple as left operand | 809.5 | 186.7 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 790.5 | 182.1 | 4.34× faster |
| isneginf | 1,024 elements | 2,567.0 | 591.0 | 4.34× faster |
| integer positive | 1,024 elements, int64 | 904.9 | 208.1 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| rollaxis | 1 × 3 | 814.5 | 187.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| expand dims | 1,024 elements | 1,562.5 | 357.5 | 4.37× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,750.0 | 400.0 | 4.38× faster |
| broadcast arrays | 1,024 elements | 1,437.0 | 328.0 | 4.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,300.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,550.0 | 4.39× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,800.0 | 410.0 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 791.2 | 179.8 | 4.40× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 540.0 | 4.41× faster |
| degrees | 1,024 elements | 2,062.7 | 468.0 | 4.41× faster |
| cross | 1,024 × 3 | 27,638.5 | 6,269.6 | 4.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,800.0 | 2,900.0 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,325.0 | 300.0 | 4.42× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,570.0 | 2,390.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| rollaxis | 16 × 64 | 815.5 | 184.0 | 4.43× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,490.0 | 560.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,200.0 | 4.45× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,600.0 | 4.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 2,900.0 | 4.48× faster |
| meshgrid | two 32-element vectors | 14,753.0 | 3,290.5 | 4.48× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,400.0 | 4,550.0 | 4.48× faster |
| rad2deg | 1,024 elements | 2,071.6 | 462.0 | 4.48× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,180.0 | 485.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 2,500.0 | 4.52× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| determinant | 32 × 32 | 11,222.0 | 2,469.0 | 4.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,450.0 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 4,800.0 | 4.56× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,650.0 | 800.0 | 4.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,600.0 | 4.57× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,050.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,865.0 | 1,720.0 | 4.57× faster |
| full | 3 elements | 876.0 | 191.5 | 4.57× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 4,700.0 | 4.57× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,140.0 | 1,560.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,800.0 | 4.58× faster |
| prod | 1,024 elements | 2,564.5 | 558.5 | 4.59× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,150.0 | 4,600.0 | 4.60× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,210.0 | 480.0 | 4.60× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 4,600.0 | 4.61× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,600.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 650.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| integer divide | 3 elements, int64 | 959.7 | 207.4 | 4.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,830.0 | 610.0 | 4.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 5,300.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,500.0 | 1,400.0 | 4.64× faster |
| full like | 3 elements | 1,201.0 | 258.5 | 4.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| integer true divide | 3 elements, int64 | 967.2 | 207.1 | 4.67× faster |
| expand dims | 3 elements | 1,574.0 | 337.0 | 4.67× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,450.0 | 310.0 | 4.68× faster |
| Output reuse: var | 512 × 3, float64 | 28,925.0 | 6,160.0 | 4.70× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,300.0 | 5,600.0 | 4.70× faster |
| all | 1,024 elements | 3,389.0 | 720.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,890.0 | 400.0 | 4.73× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| nonzero | 1,024 elements | 4,611.0 | 967.5 | 4.77× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,440.0 | 300.0 | 4.80× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,650.0 | 4,300.0 | 4.80× faster |
| left shift | 1,024 elements | 1,641.3 | 341.6 | 4.80× faster |
| Output reuse: mean | 512 × 3, float64 | 10,670.0 | 2,220.0 | 4.81× faster |
| broadcast shapes | 3 elements | 1,383.5 | 287.5 | 4.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,470.0 | 720.0 | 4.82× faster |
| Output reuse: stack | 8 × 3, float64 | 3,090.0 | 640.0 | 4.83× faster |
| matmul | 3 elements | 876.0 | 181.3 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| vecdot | 3 elements | 849.5 | 175.5 | 4.84× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| flatnonzero | 1,024 elements | 5,138.0 | 1,054.0 | 4.87× faster |
| Arguments: var correction | 512 × 3, float64 | 28,155.0 | 5,750.0 | 4.90× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,450.0 | 500.0 | 4.90× faster |
| broadcast shapes | 1,024 elements | 1,402.5 | 286.0 | 4.90× faster |
| Output reuse: std | 512 × 3, float64 | 29,955.0 | 6,100.0 | 4.91× faster |
| around | 1,024 elements | 1,625.5 | 331.0 | 4.91× faster |
| integer operator.positive | 1,024 elements, int64 | 912.7 | 185.8 | 4.91× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| right shift | 1,024 elements | 1,971.8 | 399.5 | 4.94× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 1,600.0 | 4.94× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,260.0 | 660.0 | 4.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,000.0 | 4,250.0 | 4.94× faster |
| Output reuse: radians | 512 × 3, float64 | 2,690.0 | 540.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,100.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,785.0 | 1,550.0 | 5.02× faster |
| interp.unordered | 3 elements | 1,031.0 | 205.0 | 5.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,650.0 | 4,300.0 | 5.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,150.0 | 4,200.0 | 5.04× faster |
| interp | 3 elements | 1,070.0 | 212.0 | 5.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,700.0 | 4,100.0 | 5.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 850.0 | 5.06× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,075.0 | 5,540.0 | 5.07× faster |
| Arguments: std correction | 512 × 3, float64 | 28,285.0 | 5,580.0 | 5.07× faster |
| stack | 3 elements | 2,480.4 | 489.1 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,400.0 | 4,400.0 | 5.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,200.0 | 1,800.0 | 5.11× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,200.0 | 1,800.0 | 5.11× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,250.0 | 1,800.0 | 5.14× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,650.0 | 4,600.0 | 5.14× faster |
| full like | 1,024 elements | 1,542.0 | 299.5 | 5.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| outer | 1,024 elements | 16,679.5 | 3,225.5 | 5.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 210.0 | 5.19× faster |
| full | 1,024 elements | 1,224.0 | 235.5 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,435.0 | 660.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,650.0 | 700.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 4,300.0 | 5.23× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,850.0 | 1,500.0 | 5.23× faster |
| operator.right shift | 1,024 elements | 1,937.8 | 370.1 | 5.24× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,465.0 | 660.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,050.0 | 200.0 | 5.25× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,450.0 | 5,400.0 | 5.27× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,480.0 | 470.0 | 5.28× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 1,800.0 | 5.28× faster |
| isposinf | 1,024 elements | 3,350.0 | 633.5 | 5.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,360.0 | 5,360.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| Output reuse: divmod | 512 × 3, float64 | 22,080.0 | 4,160.0 | 5.31× faster |
| broadcast to | 1,024 elements | 2,527.0 | 475.5 | 5.31× faster |
| operator.left shift | 1,024 elements | 1,671.6 | 313.0 | 5.34× faster |
| where | 3 elements | 1,015.2 | 189.3 | 5.36× faster |
| meshgrid | two 3-element vectors | 12,890.0 | 2,401.5 | 5.37× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,490.0 | 650.0 | 5.37× faster |
| hypot | 1,024 elements | 5,337.8 | 992.2 | 5.38× faster |
| integer operator.true divide | 3 elements, int64 | 990.7 | 184.1 | 5.38× faster |
| broadcast to | 3 elements | 2,500.5 | 464.5 | 5.38× faster |
| Array protocol: repr | 1,024 int64 elements | 33,799.0 | 6,264.1 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| round | 1,024 elements | 1,585.3 | 293.1 | 5.41× faster |
| fabs | 1,024 elements | 2,530.0 | 467.5 | 5.41× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,450.0 | 2,300.0 | 5.41× faster |
| hstack | 1,024 elements | 2,473.0 | 456.8 | 5.41× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 1,200.0 | 5.42× faster |
| Arguments: std dtype | 512 × 3, float64 | 28,755.0 | 5,300.0 | 5.43× faster |
| Arguments: take clip | 512 × 3, float64 | 5,985.0 | 1,100.0 | 5.44× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 2,200.0 | 5.45× faster |
| Output reuse: stack | 512 × 3, float64 | 7,880.0 | 1,440.0 | 5.47× faster |
| searchsorted | 3 elements | 1,103.0 | 201.5 | 5.47× faster |
| integer operator.matmul | 3 elements, int64 | 881.1 | 160.6 | 5.49× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 500.0 | 5.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,000.0 | 2,900.0 | 5.52× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,095.0 | 1,100.0 | 5.54× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,700.0 | 1,200.0 | 5.58× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,300.0 | 770.0 | 5.58× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,530.0 | 810.0 | 5.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| argmax | 3 elements | 1,053.0 | 188.0 | 5.60× faster |
| argmin | 3 elements | 1,050.5 | 187.5 | 5.60× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,150.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 1,200.0 | 5.67× faster |
| repeat | 3 elements | 1,096.5 | 193.5 | 5.67× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,895.0 | 1,745.0 | 5.67× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 16,450.0 | 2,900.0 | 5.67× faster |
| Output reuse: prod | 512 × 3, float64 | 6,580.0 | 1,160.0 | 5.67× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,950.0 | 520.0 | 5.67× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,690.0 | 2,230.0 | 5.69× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,915.0 | 1,215.0 | 5.69× faster |
| argsort | 3 elements, non-monotonic | 1,255.5 | 219.0 | 5.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,750.0 | 1,000.0 | 5.75× faster |
| Arguments: unique equal nan | 512 elements | 13,825.0 | 2,395.0 | 5.77× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,500.0 | 950.0 | 5.79× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,800.0 | 2,900.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| Array method: sum | 3 elements | 637.8 | 109.1 | 5.85× faster |
| interp | 1,024 elements | 8,034.0 | 1,374.0 | 5.85× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 2,900.0 | 5.86× faster |
| repeat | 1,024 elements | 6,932.0 | 1,182.0 | 5.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,345.0 | 740.0 | 5.87× faster |
| random.randint | 1,024 elements | 12,660.0 | 2,149.5 | 5.89× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,950.0 | 500.0 | 5.90× faster |
| zeros like: dtype=bool | 8 elements | 1,245.0 | 210.0 | 5.93× faster |
| sum | 1,024 elements | 1,674.0 | 281.4 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,700.0 | 2,950.0 | 6.00× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,560.0 | 2,910.0 | 6.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 17,500.0 | 2,900.0 | 6.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,550.0 | 2,900.0 | 6.05× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,138.5 | 3,488.5 | 6.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,100.0 | 1,500.0 | 6.07× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,100.0 | 1,500.0 | 6.07× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,460.0 | 730.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,245.0 | 12,130.0 | 6.12× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,500.0 | 4,000.0 | 6.13× faster |
| around | 3 elements | 1,150.5 | 187.5 | 6.14× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,800.0 | 2,900.0 | 6.14× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,550.0 | 900.0 | 6.17× faster |
| 2D vector cross product | pre-existing rows | 482.4 | 77.7 | 6.21× faster |
| ravel multi index | 1,024 elements | 6,231.5 | 1,003.0 | 6.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| array | 1,024 elements | 36,740.5 | 5,886.4 | 6.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,500.0 | 240.0 | 6.25× faster |
| operator.matmul | 3 elements | 958.5 | 153.0 | 6.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 1,500.0 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,400.0 | 1,500.0 | 6.27× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,960.0 | 11,920.0 | 6.29× faster |
| zeros like: dtype=bool | 512 elements | 1,325.0 | 210.0 | 6.31× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,915.0 | 3,155.0 | 6.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 18,000.0 | 2,850.0 | 6.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 67,085.0 | 10,590.0 | 6.33× faster |
| array split | 1,024 elements | 7,277.5 | 1,144.0 | 6.36× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,770.0 | 1,220.0 | 6.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Array method: mean | 1,024 elements | 3,254.0 | 510.0 | 6.38× faster |
| Output reuse: nanmax | 512 × 3, float64 | 20,350.0 | 3,180.0 | 6.40× faster |
| Array method: all | 3 elements | 1,279.3 | 199.6 | 6.41× faster |
| split | 1,024 elements | 8,313.0 | 1,294.5 | 6.42× faster |
| deg2rad | 1,024 elements | 2,042.1 | 317.2 | 6.44× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,750.0 | 1,500.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,800.0 | 6.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,950.0 | 300.0 | 6.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,850.0 | 900.0 | 6.50× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,132.5 | 4,018.5 | 6.50× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,060.0 | 470.0 | 6.51× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,990.0 | 920.0 | 6.51× faster |
| zeros like: dtype=float | 8 elements | 1,240.0 | 190.0 | 6.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,880.0 | 1,050.0 | 6.55× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,950.0 | 4,100.0 | 6.57× faster |
| zeros like: dtype=int | 8 elements | 1,320.0 | 200.0 | 6.60× faster |
| split | 3 elements | 7,325.0 | 1,109.5 | 6.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,020.0 | 910.0 | 6.62× faster |
| radians | 1,024 elements | 2,133.3 | 322.4 | 6.62× faster |
| Output reuse: amin | 8 × 3, float64 | 2,250.0 | 340.0 | 6.62× faster |
| Output reuse: amax | 8 × 3, float64 | 2,260.0 | 340.0 | 6.65× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 20,000.0 | 3,000.0 | 6.67× faster |
| array split | 3 elements | 6,520.0 | 971.0 | 6.71× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,045.0 | 900.0 | 6.72× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,360.0 | 10,460.0 | 6.73× faster |
| zeros like: dtype=int | 512 elements | 1,480.0 | 220.0 | 6.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=float | 512 elements | 1,490.0 | 220.0 | 6.77× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,130.0 | 460.0 | 6.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,600.0 | 6.81× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,100.0 | 2,800.0 | 6.82× faster |
| Array method: any | 1,024 elements | 2,605.0 | 380.0 | 6.86× faster |
| nansum | 1,024 elements, finite/NaN | 10,127.0 | 1,470.0 | 6.89× faster |
| Array method: mean | 3 elements | 2,449.0 | 354.0 | 6.92× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 2,600.0 | 6.92× faster |
| argwhere | 1,024 elements | 7,721.8 | 1,110.3 | 6.95× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,400.0 | 3,200.0 | 7.00× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,390.0 | 480.0 | 7.06× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,960.0 | 560.0 | 7.07× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,370.0 | 900.0 | 7.08× faster |
| std | 1,024 elements | 12,664.5 | 1,775.5 | 7.13× faster |
| ones | 1,024 elements | 1,248.7 | 174.4 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,975.0 | 685.0 | 7.26× faster |
| Arguments: unique options | 512 elements | 32,645.0 | 4,485.0 | 7.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,130.0 | 840.0 | 7.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,400.0 | 600.0 | 7.33× faster |
| unique: return index, return counts, return inverse | 512 elements | 35,145.0 | 4,790.0 | 7.34× faster |
| ones like | 1,024 elements | 1,743.0 | 237.0 | 7.35× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,510.0 | 340.0 | 7.38× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,890.0 | 255.0 | 7.41× faster |
| zeros like | 1,024 elements | 1,328.4 | 178.9 | 7.43× faster |
| sin | 1,024 elements | 4,315.6 | 575.5 | 7.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| ones like | 3 elements | 1,382.0 | 183.5 | 7.53× faster |
| cos | 1,024 elements | 4,350.7 | 572.9 | 7.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,350.0 | 440.0 | 7.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,500.0 | 1,900.0 | 7.63× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,115.0 | 670.0 | 7.63× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,910.0 | 250.0 | 7.64× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 305,845.0 | 40,025.0 | 7.64× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,560.0 | 850.0 | 7.72× faster |
| Output reuse: prod | 8 × 3, float64 | 1,970.0 | 255.0 | 7.73× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,400.0 | 440.0 | 7.73× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,090.0 | 270.0 | 7.74× faster |
| Output reuse: sum | 8 × 3, float64 | 2,090.0 | 270.0 | 7.74× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,400.0 | 3,400.0 | 7.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 24,900.0 | 3,200.0 | 7.78× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,800.0 | 230.0 | 7.83× faster |
| prod | 3 elements | 1,456.5 | 186.0 | 7.83× faster |
| round | 3 elements | 1,148.7 | 145.1 | 7.92× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,565.0 | 575.0 | 7.94× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,100.0 | 3,400.0 | 7.97× faster |
| inner | 3 elements | 1,012.5 | 127.0 | 7.97× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,200.0 | 1,900.0 | 8.00× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,220.0 | 400.0 | 8.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 180.0 | 8.06× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 28,300.0 | 3,500.0 | 8.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,705.0 | 950.0 | 8.11× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 27,600.0 | 3,400.0 | 8.12× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,135.0 | 630.0 | 8.15× faster |
| interp.periodic | 3 elements | 11,857.5 | 1,447.5 | 8.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| ones | 3 elements | 957.5 | 116.6 | 8.21× faster |
| cumsum | 3 elements | 1,495.5 | 182.0 | 8.22× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,665.0 | 2,870.0 | 8.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,900.0 | 230.0 | 8.26× faster |
| Arguments: interp period | 8 elements | 10,740.0 | 1,300.0 | 8.26× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 350.0 | 8.29× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,990.0 | 240.0 | 8.29× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| indices | 2 × 2 | 2,887.5 | 342.5 | 8.43× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,090.0 | 600.0 | 8.48× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,730.0 | 200.0 | 8.65× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| isneginf | 3 elements | 1,469.5 | 169.0 | 8.70× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,500.0 | 400.0 | 8.75× faster |
| Output reuse: all | 8 × 3, float64 | 2,190.0 | 250.0 | 8.76× faster |
| outer | 3 elements | 2,244.5 | 255.5 | 8.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 500.0 | 8.80× faster |
| mean | 1,024 elements | 3,453.0 | 390.5 | 8.84× faster |
| Output reuse: take | 8 × 3, float64 | 1,960.0 | 220.0 | 8.91× faster |
| Output reuse: any | 8 × 3, float64 | 2,230.0 | 250.0 | 8.92× faster |
| zeros like | 3 elements | 1,078.3 | 120.1 | 8.98× faster |
| any | 3 elements | 2,220.5 | 247.0 | 8.99× faster |
| clip | 3 elements | 2,191.7 | 243.6 | 9.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,710.0 | 630.0 | 9.06× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,640.0 | 180.0 | 9.11× faster |
| dot | 3 elements | 770.1 | 84.3 | 9.14× faster |
| unique: return index | 8 elements | 5,855.0 | 640.0 | 9.15× faster |
| linspace | 1,024 elements | 6,274.2 | 685.3 | 9.16× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,555.0 | 6,175.0 | 9.16× faster |
| diagflat | 32 elements | 5,078.5 | 551.0 | 9.22× faster |
| hstack | 3 elements | 1,815.3 | 196.9 | 9.22× faster |
| amin | 3 elements | 1,305.1 | 141.4 | 9.23× faster |
| linspace: dtype=int64 | 8 samples | 7,310.0 | 790.0 | 9.25× faster |
| amax | 3 elements | 1,316.2 | 141.5 | 9.30× faster |
| 3D vector dot product | pre-existing rows | 781.1 | 83.9 | 9.31× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,700.0 | 610.0 | 9.34× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,200.0 | 6,100.0 | 9.38× faster |
| 2D vector dot product | pre-existing rows | 778.7 | 82.9 | 9.39× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 500.0 | 9.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 500.0 | 9.40× faster |
| linspace: dtype=float64 | 8 samples | 6,145.0 | 650.0 | 9.45× faster |
| random.uniform | 3 elements | 2,207.5 | 233.0 | 9.47× faster |
| ptp | 3 elements | 2,491.5 | 259.5 | 9.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,835.0 | 6,430.0 | 9.62× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: take | 512 × 3, float64 | 6,210.0 | 640.0 | 9.70× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,685.0 | 480.0 | 9.76× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,920.0 | 6,130.0 | 9.77× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 61,435.0 | 6,140.0 | 10.01× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,980.0 | 6,060.0 | 10.06× faster |
| diagflat | 3 elements | 4,604.5 | 455.5 | 10.11× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,725.0 | 5,990.0 | 10.14× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,335.0 | 230.0 | 10.15× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,150.0 | 210.0 | 10.24× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,450.0 | 1,700.0 | 10.26× faster |
| tile | 1,024 elements | 3,630.5 | 353.0 | 10.28× faster |
| cumprod | 3 elements | 1,436.6 | 139.6 | 10.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,880.0 | 180.0 | 10.44× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,765.0 | 550.0 | 10.48× faster |
| tan | 1,024 elements | 6,382.5 | 606.7 | 10.52× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 1,700.0 | 10.53× faster |
| arccos | 1,024 elements | 6,674.7 | 632.8 | 10.55× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,785.0 | 5,650.0 | 10.58× faster |
| sum | 3 elements | 1,319.6 | 124.3 | 10.62× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,600.0 | 10.69× faster |
| Output reuse: all | 512 × 3, float64 | 9,620.0 | 900.0 | 10.69× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 400.0 | 10.75× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,330.0 | 2,060.0 | 10.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,545.0 | 1,980.0 | 10.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,450.0 | 1,970.0 | 10.89× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,585.0 | 600.0 | 10.97× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,700.0 | 1,500.0 | 11.13× faster |
| isposinf | 3 elements | 1,916.5 | 172.0 | 11.14× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,800.0 | 520.0 | 11.15× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,000.0 | 2,400.0 | 11.25× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,950.0 | 2,200.0 | 11.34× faster |
| squared length | 3 elements | 801.3 | 69.5 | 11.53× faster |
| unique: axis=0, return counts | 512 × 2 | 232,105.0 | 20,075.0 | 11.56× faster |
| linspace: dtype=bool | 8 samples | 6,595.0 | 570.0 | 11.57× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,620.0 | 1,600.0 | 11.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,500.0 | 300.0 | 11.67× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 58,550.0 | 5,000.0 | 11.71× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,720.0 | 400.0 | 11.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,610.0 | 390.0 | 11.82× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 59,400.0 | 5,000.0 | 11.88× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,490.0 | 290.0 | 12.03× faster |
| 3D vector squared length | pre-existing rows | 846.0 | 69.5 | 12.17× faster |
| unique: axis=0, return index | 512 × 2 | 255,395.0 | 20,550.0 | 12.43× faster |
| nansum | 3 elements, finite/NaN | 4,442.0 | 353.0 | 12.58× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,540.0 | 280.0 | 12.64× faster |
| 2D vector squared length | pre-existing rows | 867.0 | 68.4 | 12.68× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 271,245.0 | 21,300.0 | 12.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,200.0 | 1,100.0 | 12.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,250.0 | 1,100.0 | 12.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,450.0 | 1,100.0 | 13.14× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,760.0 | 210.0 | 13.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 13,200.0 | 1,000.0 | 13.20× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,475.0 | 560.0 | 13.35× faster |
| linspace: endpoint=False | 8 samples | 5,115.0 | 380.0 | 13.46× faster |
| unravel index | 1,024 elements | 15,500.0 | 1,138.0 | 13.62× faster |
| mean | 3 elements | 3,012.0 | 220.0 | 13.69× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| linspace: retstep=True | 8 samples | 5,810.0 | 420.0 | 13.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| any | 1,024 elements | 3,509.0 | 247.5 | 14.18× faster |
| all | 3 elements | 2,075.3 | 146.3 | 14.19× faster |
| random.seed | seed value | 1,423.5 | 100.0 | 14.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,700.0 | 1,100.0 | 14.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,300.0 | 1,000.0 | 14.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,950.0 | 900.0 | 14.39× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,620.0 | 250.0 | 14.48× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 350.0 | 14.86× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,340.0 | 4,020.0 | 15.01× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,195.0 | 4,005.0 | 15.03× faster |
| tile | 3 elements | 3,005.5 | 197.0 | 15.26× faster |
| roll | 1,024 elements | 9,566.0 | 621.5 | 15.39× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,500.0 | 1,000.0 | 15.50× faster |
| 3D vector distance | pre-existing rows | 2,206.7 | 141.7 | 15.57× faster |
| distance | 3 elements | 2,222.0 | 142.0 | 15.65× faster |
| linalg.norm | 3 elements | 1,446.9 | 92.2 | 15.69× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,210.0 | 3,900.0 | 15.69× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,560.0 | 3,840.0 | 15.77× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,115.0 | 195.0 | 15.97× faster |
| linalg.det | 3 × 3 | 2,901.4 | 176.8 | 16.41× faster |
| squared distance | 3 elements | 1,411.5 | 85.4 | 16.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 13,300.0 | 800.0 | 16.62× faster |
| 2D vector distance | pre-existing rows | 2,191.4 | 131.0 | 16.73× faster |
| random.randint | 3 elements | 4,957.0 | 296.0 | 16.75× faster |
| 2D vector length (norm) | pre-existing rows | 1,519.7 | 90.4 | 16.81× faster |
| Output reuse: mean | 8 × 3, float64 | 4,725.0 | 280.0 | 16.88× faster |
| argwhere | 3 elements | 2,593.1 | 151.7 | 17.09× faster |
| determinant | 3 × 3 | 3,171.8 | 185.1 | 17.14× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,220.0 | 1,000.0 | 17.22× faster |
| 3D vector length (norm) | pre-existing rows | 1,520.7 | 88.1 | 17.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 800.0 | 17.62× faster |
| 2D vector squared distance | pre-existing rows | 1,461.4 | 82.9 | 17.63× faster |
| 3D vector squared distance | pre-existing rows | 1,493.5 | 84.4 | 17.70× faster |
| Output reuse: any | 512 × 3, float64 | 8,850.0 | 500.0 | 17.70× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,300.0 | 800.0 | 17.88× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,500.0 | 800.0 | 18.12× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,840.0 | 210.0 | 18.29× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| Output reuse: std | 8 × 3, float64 | 11,900.0 | 640.0 | 18.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 800.0 | 18.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,200.0 | 700.0 | 18.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,100.0 | 800.0 | 18.88× faster |
| normalize | 3 elements | 2,380.7 | 124.8 | 19.08× faster |
| Output reuse: var | 8 × 3, float64 | 11,290.0 | 590.0 | 19.14× faster |
| nanmax | 3 elements, finite/NaN | 3,044.5 | 154.5 | 19.71× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,540.0 | 230.0 | 19.74× faster |
| nanmin | 3 elements, finite/NaN | 3,107.0 | 157.0 | 19.79× faster |
| unique: return counts | 8 elements | 10,830.0 | 540.0 | 20.06× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,540.0 | 2,860.0 | 20.12× faster |
| roll | 3 elements | 8,698.5 | 431.5 | 20.16× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,810.0 | 3,660.0 | 20.44× faster |
| 3D vector normalization | pre-existing rows | 2,574.6 | 122.6 | 21.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,650.0 | 600.0 | 21.08× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,700.0 | 600.0 | 21.17× faster |
| 2D vector normalization | pre-existing rows | 2,565.7 | 120.4 | 21.31× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,620.0 | 2,610.0 | 21.31× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,800.0 | 600.0 | 21.33× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,980.0 | 280.0 | 21.36× faster |
| linspace | 3 elements | 4,980.6 | 232.6 | 21.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,100.0 | 700.0 | 21.57× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 55,950.0 | 2,580.0 | 21.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,050.0 | 600.0 | 21.75× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,865.0 | 3,645.0 | 22.46× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 77,130.0 | 3,405.0 | 22.65× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 83,090.0 | 3,595.0 | 23.11× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,000.0 | 600.0 | 23.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 10,680.0 | 455.0 | 23.47× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,700.0 | 880.0 | 23.52× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,200.0 | 600.0 | 23.67× faster |
| Arguments: unique equal nan | 8 elements | 10,050.0 | 420.0 | 23.93× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,120.0 | 2,420.0 | 24.02× faster |
| Arguments: var correction | 8 × 3, float64 | 10,525.0 | 420.0 | 25.06× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,650.0 | 500.0 | 25.30× faster |
| Arguments: unique options | 8 elements | 18,740.0 | 740.0 | 25.32× faster |
| Array protocol: contains | 3 int64 elements | 1,815.3 | 70.7 | 25.68× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,335.0 | 440.0 | 25.76× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 13,000.0 | 500.0 | 26.00× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,835.0 | 400.0 | 27.09× faster |
| Arguments: std correction | 8 × 3, float64 | 11,250.0 | 410.0 | 27.44× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,170.0 | 400.0 | 27.93× faster |
| unique | 3 elements | 7,800.0 | 272.4 | 28.63× faster |
| std | 3 elements | 10,677.5 | 292.5 | 36.50× faster |
| isclose | 3 elements | 16,021.0 | 418.0 | 38.33× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,895.0 | 920.0 | 47.71× faster |
| unique: axis=0, return index | 8 × 2 | 38,930.0 | 710.0 | 54.83× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,720.0 | 920.0 | 57.30× faster |
| unique: axis=0, return counts | 8 × 2 | 46,425.0 | 720.0 | 64.48× faster |
| allclose | 3 elements | 17,954.0 | 260.5 | 68.92× faster |
| cross | 3 elements | 17,969.0 | 139.2 | 129.09× faster |
| 3D vector cross product | pre-existing rows | 18,851.0 | 128.0 | 147.27× faster |
| Array protocol: repr | 3 int64 elements | 22,805.0 | 105.8 | 215.55× faster |
| coplanar | 4 points | 24,022.5 | 70.5 | 340.74× faster |
| coplanar | 1,024 points | 1,543,506.5 | 2,138.0 | 721.94× faster |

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
