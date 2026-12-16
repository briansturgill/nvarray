# nvarray full benchmark (amd64, windows)

**2026-12-16 02:13 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.17× faster** · Average nvarray vs NumPy: **5.19× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 86.0 | 95.5 | 1.11× slower |
| asarray **NumPy wins** | 1,024 elements | 87.0 | 96.5 | 1.11× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 85.5 | 94.0 | 1.10× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 86.5 | 91.5 | 1.06× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 19,465.0 | 19,860.0 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 227.9 | 229.3 | 1.01× slower |
| Output reuse: hypot | 512 × 3, float64 | 7,440.0 | 7,430.0 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 51.0 | 50.3 | 1.01× faster |
| Array method: tobytes | 3 elements | 96.3 | 92.8 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,770.0 | 8,380.0 | 1.05× faster |
| Array protocol: len | 3 int64 elements | 50.9 | 48.3 | 1.05× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,160.0 | 12,240.0 | 1.08× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,150.0 | 7,560.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 7,500.0 | 6,935.0 | 1.08× faster |
| Output reuse: isnan | 512 × 3, float64 | 660.0 | 610.0 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,050.0 | 8,360.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 11,980.0 | 11,050.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,855.0 | 24,720.0 | 1.09× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,630.0 | 5,175.0 | 1.09× faster |
| arcsin | 1,024 elements | 6,327.5 | 5,786.0 | 1.09× faster |
| log1p | 1,024 elements | 7,135.5 | 6,516.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 336.1 | 306.8 | 1.10× faster |
| Array method: tolist | 3 elements | 134.5 | 122.4 | 1.10× faster |
| expm1 | 1,024 elements | 5,994.0 | 5,439.5 | 1.10× faster |
| Output reuse: exp | 512 × 3, float64 | 7,670.0 | 6,950.0 | 1.10× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,290.0 | 5,690.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,857.0 | 79,123.0 | 1.11× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,695.0 | 8,715.0 | 1.11× faster |
| log2 | 1,024 elements | 8,570.5 | 7,692.0 | 1.11× faster |
| Output reuse: power | 512 × 3, float64 | 26,300.0 | 23,560.0 | 1.12× faster |
| Output reuse: log1p | 512 × 3, float64 | 10,550.0 | 9,380.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| log | 1,024 elements | 5,418.0 | 4,796.5 | 1.13× faster |
| arcsinh | 1,024 elements | 17,818.5 | 15,725.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,370.5 | 67,306.0 | 1.13× faster |
| sinh | 1,024 elements | 8,252.5 | 7,270.0 | 1.14× faster |
| sin out | 512 elements | 2,940.0 | 2,580.0 | 1.14× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,820.0 | 6,855.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| log10 | 1,024 elements | 5,754.5 | 4,978.5 | 1.16× faster |
| Array method: tolist | 1,024 elements | 16,561.0 | 14,242.0 | 1.16× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,135.0 | 5,270.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| Output reuse: floor | 512 × 3, float64 | 845.0 | 720.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 69,290.5 | 58,996.0 | 1.17× faster |
| floor divide | 1,024 elements | 14,356.0 | 12,223.0 | 1.17× faster |
| invert | 1,024 elements | 1,052.7 | 896.0 | 1.17× faster |
| Output reuse: tan | 512 × 3, float64 | 6,510.0 | 5,510.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,043.5 | 47,037.5 | 1.19× faster |
| Array method: transpose | 1,024 elements | 251.5 | 210.5 | 1.19× faster |
| Output reuse: ceil | 512 × 3, float64 | 825.0 | 690.0 | 1.20× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,705.2 | 2,259.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| exp | 1,024 elements | 5,412.0 | 4,501.5 | 1.20× faster |
| arctan | 1,024 elements | 5,808.0 | 4,827.5 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 4,450.0 | 3,695.0 | 1.20× faster |
| bitwise invert | 1,024 elements | 1,055.1 | 870.2 | 1.21× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,600.0 | 5,430.0 | 1.22× faster |
| Array method: tolist.rows | 3 × 3 float64 | 202.5 | 166.5 | 1.22× faster |
| logical and | 1,024 elements | 1,559.0 | 1,278.9 | 1.22× faster |
| vecdot | 1,024 elements | 909.5 | 743.0 | 1.22× faster |
| bitwise not | 1,024 elements | 1,057.8 | 863.3 | 1.23× faster |
| Array method: transpose | 3 elements | 252.5 | 205.5 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,560.0 | 1,260.0 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: rint | 512 × 3, float64 | 820.0 | 650.0 | 1.26× faster |
| copysign | 1,024 elements | 2,767.5 | 2,192.5 | 1.26× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 950.0 | 1.26× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,460.0 | 10,650.0 | 1.26× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,530.0 | 1,210.0 | 1.26× faster |
| integer operator.invert | 1,024 elements, int64 | 1,043.4 | 824.5 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,460.0 | 10,630.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,300.0 | 1.27× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: signbit | 512 × 3, float64 | 645.0 | 500.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,400.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 7,400.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,500.0 | 7,300.0 | 1.30× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 3,750.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,200.0 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 6,300.0 | 4,800.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,800.0 | 1.32× faster |
| fmax | 1,024 elements | 818.0 | 620.5 | 1.32× faster |
| Output reuse: trunc | 512 × 3, float64 | 850.0 | 640.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,900.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Output reuse: round | 512 × 3, float64 | 1,515.0 | 1,125.0 | 1.35× faster |
| maximum | 1,024 elements | 792.0 | 586.8 | 1.35× faster |
| fmin | 1,024 elements | 864.0 | 640.0 | 1.35× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 3,100.0 | 1.35× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 800.0 | 590.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,200.0 | 1.36× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,575.0 | 3,335.0 | 1.37× faster |
| sign | 1,024 elements | 1,544.0 | 1,125.4 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,400.0 | 3,200.0 | 1.38× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,300.3 | 2,371.7 | 1.39× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 177.5 | 127.5 | 1.39× faster |
| fmin.different | 1,024 elements | 815.5 | 585.0 | 1.39× faster |
| Output reuse: sin | 512 × 3, float64 | 4,915.0 | 3,520.0 | 1.40× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,690.0 | 1,210.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,000.0 | 5,000.0 | 1.40× faster |
| minimum | 1,024 elements | 817.2 | 583.4 | 1.40× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,580.0 | 2,555.0 | 1.40× faster |
| true divide | 1,024 elements | 1,003.6 | 714.9 | 1.40× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,700.0 | 1,210.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,600.0 | 6,800.0 | 1.41× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,600.0 | 1.42× faster |
| Array method: reshape | 1,024 elements | 213.3 | 150.5 | 1.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,650.0 | 6,800.0 | 1.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,250.0 | 880.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| float64 | scalar 3 | 123.5 | 86.5 | 1.43× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,665.0 | 17,970.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| divide | 1,024 elements | 965.0 | 675.3 | 1.43× faster |
| float64 | scalar 1,024 | 123.5 | 86.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 370.0 | 1.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,500.0 | 6,500.0 | 1.46× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 390.0 | 1.46× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,400.0 | 6,400.0 | 1.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,860.0 | 1,940.0 | 1.47× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,320.0 | 2,925.0 | 1.48× faster |
| fromiter | 1,024 elements | 17,653.0 | 11,913.5 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 390.0 | 1.49× faster |
| integer maximum | 1,024 elements, int64 | 766.1 | 513.1 | 1.49× faster |
| Output reuse: clip | 512 × 3, float64 | 2,650.0 | 1,770.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 510.0 | 340.0 | 1.50× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 810.0 | 1.51× faster |
| Output reuse: arcsin | 8 × 3, float64 | 530.0 | 350.0 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 4,100.0 | 2,700.0 | 1.52× faster |
| iterable | 1,024 elements | 125.5 | 82.5 | 1.52× faster |
| sqrt | 1,024 elements | 1,152.5 | 755.9 | 1.52× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,800.0 | 1.53× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 950.0 | 1.53× faster |
| logical not | 1,024 elements | 1,236.1 | 808.9 | 1.53× faster |
| trunc | 1,024 elements | 727.5 | 476.0 | 1.53× faster |
| integer floor divide | 1,024 elements, int64 | 7,808.8 | 5,103.7 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| iterable | 3 elements | 126.5 | 82.5 | 1.53× faster |
| atleast 1d | 3 elements | 263.0 | 171.5 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,450.0 | 2,900.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,700.0 | 1.54× faster |
| pow | 3 elements | 488.4 | 316.5 | 1.54× faster |
| operator.floordiv | 1,024 elements | 7,876.2 | 5,104.0 | 1.54× faster |
| ceil | 1,024 elements | 732.3 | 474.2 | 1.54× faster |
| power | 3 elements | 490.0 | 317.0 | 1.55× faster |
| Output reuse: exp | 8 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| Arguments: bincount weights | 512 elements | 1,210.0 | 780.0 | 1.55× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,540.0 | 19,035.0 | 1.55× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 7,000.0 | 4,500.0 | 1.56× faster |
| atleast 1d | 1,024 elements | 265.0 | 170.0 | 1.56× faster |
| rint | 1,024 elements | 744.5 | 477.5 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,250.0 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 799.9 | 508.7 | 1.57× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,300.0 | 1.58× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| add | 3 elements | 398.5 | 251.5 | 1.58× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,900.0 | 1.59× faster |
| bitwise and | 1,024 elements | 996.9 | 627.8 | 1.59× faster |
| Arguments: fromiter count | 512 Python integers | 9,050.0 | 5,685.0 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 510.0 | 320.0 | 1.59× faster |
| multiply | 3 elements | 417.3 | 261.3 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,300.0 | 1.61× faster |
| Array method: ravel | 3 elements | 146.0 | 90.6 | 1.61× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,245.0 | 1,390.0 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 267.5 | 165.5 | 1.62× faster |
| Array method: reshape | 3 elements | 211.5 | 130.8 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,400.0 | 1.62× faster |
| subtract | 3 elements | 421.9 | 260.7 | 1.62× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.0 | 3,300.0 | 1.62× faster |
| sqrt out | 512 elements | 820.0 | 505.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,600.0 | 5,900.0 | 1.63× faster |
| round.decimals | 1,024 elements | 3,870.5 | 2,374.5 | 1.63× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,800.0 | 6,000.0 | 1.63× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 3,000.0 | 1.63× faster |
| logical xor | 1,024 elements | 2,098.1 | 1,282.4 | 1.64× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| Array method: ravel | 1,024 elements | 149.1 | 90.8 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| frombuffer.writable | 3 elements | 270.5 | 163.5 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,200.0 | 1.66× faster |
| Output reuse: divide | 512 × 3, float64 | 1,460.0 | 880.0 | 1.66× faster |
| Array method: prod | 1,024 elements | 1,818.0 | 1,095.0 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,680.0 | 1,610.0 | 1.66× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,590.0 | 950.0 | 1.67× faster |
| floor | 1,024 elements | 738.7 | 440.9 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 6,050.0 | 3,600.0 | 1.68× faster |
| mod | 3 elements | 463.3 | 275.2 | 1.68× faster |
| around.decimals | 1,024 elements | 4,095.0 | 2,425.5 | 1.69× faster |
| bitwise xor | 1,024 elements | 1,081.0 | 639.5 | 1.69× faster |
| remainder | 3 elements | 465.0 | 274.8 | 1.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 2,800.0 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,400.0 | 1.71× faster |
| Arguments: empty like shape | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,162.8 | 2,433.2 | 1.71× faster |
| Output reuse: isinf | 512 × 3, float64 | 710.0 | 415.0 | 1.71× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| Output reuse: arccos | 8 × 3, float64 | 515.0 | 300.0 | 1.72× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| Output reuse: square | 512 × 3, float64 | 810.0 | 470.0 | 1.72× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 5,000.0 | 2,900.0 | 1.72× faster |
| nvarray | 3 elements | 187.7 | 108.7 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 5,900.0 | 3,400.0 | 1.74× faster |
| trunc | 3 elements | 388.0 | 223.5 | 1.74× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 6,100.0 | 3,500.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,200.0 | 13,300.0 | 1.74× faster |
| empty like | 3 elements | 303.0 | 173.5 | 1.75× faster |
| fabs | 3 elements | 372.5 | 213.0 | 1.75× faster |
| flip | 3 elements | 481.0 | 275.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 2,800.0 | 1.75× faster |
| copysign | 3 elements | 422.5 | 241.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,400.0 | 3,650.0 | 1.75× faster |
| negative | 1,024 elements | 687.7 | 391.9 | 1.75× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 25,775.0 | 14,640.0 | 1.76× faster |
| logical or | 1,024 elements | 1,550.3 | 880.5 | 1.76× faster |
| frombuffer | 3 elements | 284.5 | 161.5 | 1.76× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,345.0 | 3,600.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| frombuffer | 1,024 elements | 288.0 | 163.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,350.0 | 13,200.0 | 1.77× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 25,915.0 | 14,650.0 | 1.77× faster |
| Output reuse: power | 8 × 3, float64 | 1,080.0 | 610.0 | 1.77× faster |
| arange | 1,024 elements | 842.9 | 476.0 | 1.77× faster |
| Output reuse: trunc | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: square | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,400.0 | 3,600.0 | 1.78× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,710.0 | 960.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| fmin | 3 elements | 456.5 | 255.5 | 1.79× faster |
| size | 3 elements | 232.5 | 130.0 | 1.79× faster |
| hypot | 1,024 elements | 5,246.3 | 2,928.0 | 1.79× faster |
| empty | 3 elements | 185.9 | 103.4 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| fmax | 3 elements | 447.5 | 248.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,600.0 | 3,100.0 | 1.81× faster |
| zeros | 3 elements | 189.8 | 105.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 2,600.0 | 1.81× faster |
| size | 1,024 elements | 231.5 | 128.0 | 1.81× faster |
| Output reuse: negative | 512 × 3, float64 | 760.0 | 420.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 12,700.0 | 1.81× faster |
| Output reuse: tan | 8 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| integer abs | 1,024 elements, int64 | 1,054.1 | 580.6 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,800.0 | 13,100.0 | 1.82× faster |
| squeeze | 1 × 3 | 352.5 | 194.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 3,300.0 | 1.82× faster |
| where(condition): 1d | 8 elements | 400.0 | 220.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 4,000.0 | 2,200.0 | 1.82× faster |
| integer absolute | 1,024 elements, int64 | 1,054.8 | 580.1 | 1.82× faster |
| zeros | 1,024 elements | 322.5 | 177.2 | 1.82× faster |
| flip | 1,024 elements | 490.5 | 269.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 4,500.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 930.0 | 510.0 | 1.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 26,640.0 | 14,600.0 | 1.82× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 24,100.0 | 13,200.0 | 1.83× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,880.0 | 7,035.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| linalg.norm | 1,024 elements | 1,589.8 | 867.0 | 1.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 380.0 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,400.0 | 12,700.0 | 1.84× faster |
| integer true divide | 1,024 elements, int64 | 2,560.8 | 1,388.5 | 1.84× faster |
| ndim | 1,024 elements | 195.0 | 105.5 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,300.0 | 12,600.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,800.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,040.0 | 560.0 | 1.86× faster |
| square | 3 elements | 391.0 | 210.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,115.1 | 3,816.9 | 1.86× faster |
| ndim | 3 elements | 199.5 | 107.0 | 1.86× faster |
| absolute | 1,024 elements | 733.2 | 393.2 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,300.0 | 2,300.0 | 1.87× faster |
| atleast 2d | 3 elements | 532.0 | 284.5 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,050.0 | 4,300.0 | 1.87× faster |
| floor divide | 3 elements | 452.3 | 241.4 | 1.87× faster |
| integer remainder | 1,024 elements, int64 | 7,780.8 | 4,144.9 | 1.88× faster |
| integer divide | 1,024 elements, int64 | 2,605.0 | 1,387.7 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,200.0 | 3,300.0 | 1.88× faster |
| operator.xor | 1,024 elements | 1,187.1 | 631.6 | 1.88× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,198.3 | 637.4 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,500.0 | 12,500.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,500.0 | 1.88× faster |
| unique | 1,024 elements | 13,493.0 | 7,161.6 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,900.0 | 2,600.0 | 1.88× faster |
| true divide | 3 elements | 413.3 | 219.2 | 1.89× faster |
| divide | 3 elements | 401.3 | 212.5 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,530.0 | 810.0 | 1.89× faster |
| var | 1,024 elements | 11,277.0 | 5,967.5 | 1.89× faster |
| abs | 1,024 elements | 761.5 | 402.9 | 1.89× faster |
| integer mod | 1,024 elements, int64 | 7,809.9 | 4,129.8 | 1.89× faster |
| arcsinh | 3 elements | 431.0 | 227.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,087.1 | 571.0 | 1.90× faster |
| Array protocol: unpickle | 3 int64 elements | 3,766.6 | 1,978.2 | 1.90× faster |
| Output reuse: abs | 512 × 3, float64 | 820.0 | 430.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,350.0 | 1.91× faster |
| 2D vector component-wise multiplication | pre-existing rows | 455.6 | 238.2 | 1.91× faster |
| concatenate | 3 elements | 783.5 | 409.5 | 1.91× faster |
| 3D vector addition | pre-existing rows | 457.0 | 238.7 | 1.91× faster |
| interp.periodic | 1,024 elements | 51,860.5 | 27,074.0 | 1.92× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,830.0 | 7,220.0 | 1.92× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,600.0 | 2,400.0 | 1.92× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,838.8 | 4,086.2 | 1.92× faster |
| diagonal | 1 × 3 | 674.0 | 351.0 | 1.92× faster |
| isscalar | 1,024 elements | 599.0 | 311.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,700.0 | 1,400.0 | 1.93× faster |
| in-place mod | 1,024 elements | 8,500.0 | 4,400.0 | 1.93× faster |
| diagonal | 32 × 32 | 679.5 | 351.5 | 1.93× faster |
| integer power | 1,024 elements, int64 | 2,102.7 | 1,086.5 | 1.94× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 2,099.7 | 1,082.5 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.0 | 11,800.0 | 1.94× faster |
| where(condition): 2d | 8 × 2 | 680.0 | 350.0 | 1.94× faster |
| exp | 3 elements | 414.0 | 213.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,660.3 | 1,368.4 | 1.94× faster |
| sinh | 3 elements | 412.5 | 212.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 3,700.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,850.0 | 1.95× faster |
| not equal | 1,024 elements | 716.8 | 368.2 | 1.95× faster |
| fmin.different | 3 elements | 409.0 | 210.0 | 1.95× faster |
| nvarray | 1,024 elements | 325.4 | 166.9 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,000.0 | 4,100.0 | 1.95× faster |
| Arguments: fromiter count | 8 Python integers | 820.0 | 420.0 | 1.95× faster |
| sin out | 8 elements | 430.0 | 220.0 | 1.95× faster |
| fromiter | 3 elements | 668.0 | 341.5 | 1.96× faster |
| Output reuse: greater | 512 × 3, float64 | 920.0 | 470.0 | 1.96× faster |
| Output reuse: greater equal | 512 × 3, float64 | 920.0 | 470.0 | 1.96× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| degrees | 3 elements | 380.4 | 194.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,100.0 | 5,150.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,200.0 | 5,200.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,200.0 | 5,200.0 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 467.3 | 238.2 | 1.96× faster |
| log2 | 3 elements | 414.0 | 211.0 | 1.96× faster |
| 2D vector addition | pre-existing rows | 456.9 | 232.5 | 1.97× faster |
| 3D vector component-wise multiplication | pre-existing rows | 465.7 | 236.9 | 1.97× faster |
| expm1 | 3 elements | 409.5 | 208.0 | 1.97× faster |
| arcsin | 3 elements | 409.5 | 208.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 3,300.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 3,600.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 1,800.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,300.0 | 3,700.0 | 1.97× faster |
| Array method: max | 1,024 elements | 915.0 | 463.5 | 1.97× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 8,000.0 | 4,050.0 | 1.98× faster |
| log1p | 3 elements | 390.5 | 197.5 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,550.0 | 11,900.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,550.0 | 11,900.0 | 1.98× faster |
| 2D vector subtraction | pre-existing rows | 466.9 | 234.2 | 1.99× faster |
| arctan | 3 elements | 384.0 | 192.5 | 1.99× faster |
| less equal | 1,024 elements | 731.0 | 366.1 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,200.0 | 5,100.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,600.0 | 10,800.0 | 2.00× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,600.0 | 10,800.0 | 2.00× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 450.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 470.0 | 2.00× faster |
| subtract | 1,024 elements | 776.8 | 387.8 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,400.0 | 11,650.0 | 2.01× faster |
| var | 3 elements | 9,555.0 | 4,755.5 | 2.01× faster |
| remainder | 1,024 elements | 14,685.0 | 7,297.5 | 2.01× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 785.0 | 390.0 | 2.01× faster |
| power | 1,024 elements | 17,229.5 | 8,559.2 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,800.0 | 11,300.0 | 2.02× faster |
| empty | 1,024 elements | 231.8 | 114.8 | 2.02× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,800.0 | 10,300.0 | 2.02× faster |
| rint | 3 elements | 387.0 | 191.5 | 2.02× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 390.0 | 2.03× faster |
| rad2deg | 3 elements | 387.5 | 191.2 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 3,700.0 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,650.0 | 1,800.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,650.0 | 1,800.0 | 2.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 3,300.0 | 2.03× faster |
| isscalar | 3 elements | 631.0 | 310.0 | 2.04× faster |
| mod | 1,024 elements | 14,662.5 | 7,199.6 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,650.0 | 10,600.0 | 2.04× faster |
| multiply | 1,024 elements | 786.6 | 384.7 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| integer operator.power | 1,024 elements, int64 | 2,196.4 | 1,071.3 | 2.05× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 28,545.0 | 13,910.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,800.0 | 3,800.0 | 2.05× faster |
| deg2rad | 3 elements | 386.5 | 187.9 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,600.0 | 3,200.0 | 2.06× faster |
| square | 1,024 elements | 722.0 | 350.0 | 2.06× faster |
| Array method: min | 1,024 elements | 921.9 | 446.4 | 2.07× faster |
| radians | 3 elements | 386.2 | 187.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| pow | 1,024 elements | 17,558.0 | 8,491.7 | 2.07× faster |
| normalize | 1,024 elements | 3,356.1 | 1,621.5 | 2.07× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,800.0 | 2.07× faster |
| log | 3 elements | 404.5 | 195.0 | 2.07× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,440.0 | 10,805.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| greater equal | 1,024 elements | 682.3 | 328.3 | 2.08× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,310.0 | 630.0 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,500.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,500.0 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| log10 | 3 elements | 402.5 | 193.0 | 2.09× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,485.0 | 14,600.0 | 2.09× faster |
| integer multiply | 1,024 elements, int64 | 1,075.3 | 514.7 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 3,250.0 | 2.09× faster |
| bitwise or | 1,024 elements | 1,098.2 | 523.8 | 2.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,000.0 | 2.10× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,240.0 | 590.0 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,100.0 | 2,900.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,050.0 | 2,400.0 | 2.10× faster |
| greater | 1,024 elements | 737.6 | 349.9 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,750.0 | 3,200.0 | 2.11× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,540.0 | 2,625.0 | 2.11× faster |
| Output reuse: rint | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| array | 3 elements | 394.7 | 186.8 | 2.11× faster |
| isnan | 1,024 elements | 1,015.5 | 480.5 | 2.11× faster |
| Arguments: take clip | 8 × 3, float64 | 1,270.0 | 600.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,500.0 | 2.12× faster |
| Output reuse: add | 512 × 3, float64 | 1,060.0 | 500.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 3,300.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,300.0 | 2.12× faster |
| equal | 1,024 elements | 693.1 | 326.7 | 2.12× faster |
| arctan2 | 1,024 elements | 12,962.0 | 6,105.1 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,100.0 | 2,400.0 | 2.12× faster |
| logical xor | 3 elements | 429.1 | 201.9 | 2.13× faster |
| empty like | 1,024 elements | 350.5 | 164.5 | 2.13× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,705.0 | 800.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 433.3 | 203.3 | 2.13× faster |
| Output reuse: abs | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| Array method: copy | 3 elements | 270.5 | 126.6 | 2.14× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,060.0 | 495.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,300.0 | 2,000.0 | 2.15× faster |
| argmax | 1,024 elements | 1,232.0 | 572.5 | 2.15× faster |
| integer add | 3 elements, int64 | 404.6 | 188.0 | 2.15× faster |
| atleast 2d | 1,024 elements | 611.5 | 284.0 | 2.15× faster |
| logical or | 3 elements | 433.0 | 201.0 | 2.15× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,250.0 | 2,900.0 | 2.16× faster |
| less | 1,024 elements | 733.2 | 339.9 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,400.0 | 2,500.0 | 2.16× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,450.0 | 1,130.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,950.0 | 2.17× faster |
| Array method: flatten | 3 elements | 274.9 | 126.5 | 2.17× faster |
| prod | 1,024 elements | 2,576.5 | 1,185.5 | 2.17× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,240.0 | 1,490.0 | 2.17× faster |
| Output reuse: amin | 512 × 3, float64 | 14,990.0 | 6,860.0 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 2,700.0 | 2.19× faster |
| integer subtract | 3 elements, int64 | 405.0 | 185.2 | 2.19× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,650.0 | 2.19× faster |
| Output reuse: sign | 512 × 3, float64 | 1,470.0 | 670.0 | 2.19× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,130.0 | 2,335.0 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 4,400.0 | 2,000.0 | 2.20× faster |
| signbit | 1,024 elements | 846.0 | 384.5 | 2.20× faster |
| integer multiply | 3 elements, int64 | 408.3 | 185.3 | 2.20× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 595.0 | 270.0 | 2.20× faster |
| Output reuse: equal | 512 × 3, float64 | 950.0 | 430.0 | 2.21× faster |
| arctan2 | 3 elements | 439.4 | 198.7 | 2.21× faster |
| integer floor divide | 3 elements, int64 | 431.7 | 195.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,100.0 | 2,300.0 | 2.22× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,450.0 | 8,750.0 | 2.22× faster |
| Output reuse: amax | 512 × 3, float64 | 15,265.0 | 6,865.0 | 2.22× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.0 | 490.0 | 2.22× faster |
| Output reuse: less | 512 × 3, float64 | 935.0 | 420.0 | 2.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 2,200.0 | 2.23× faster |
| isfinite | 1,024 elements | 886.5 | 398.0 | 2.23× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.0 | 175.0 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,000.0 | 2.23× faster |
| signbit | 3 elements | 387.5 | 173.5 | 2.23× faster |
| integer less | 3 elements, int64 | 413.4 | 185.0 | 2.23× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,450.0 | 8,700.0 | 2.24× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,146.1 | 512.6 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| Array protocol: pickle | 3 int64 elements | 5,930.5 | 2,638.5 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| sqrt out | 8 elements | 405.0 | 180.0 | 2.25× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| isfinite | 3 elements | 387.0 | 172.0 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,600.0 | 11,800.0 | 2.25× faster |
| Array method: astype | 1,024 elements | 972.2 | 431.2 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,100.0 | 12,000.0 | 2.26× faster |
| integer less equal | 1,024 elements, int64 | 841.3 | 371.9 | 2.26× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 1,700.0 | 2.26× faster |
| right shift | 3 elements | 417.6 | 184.3 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| add | 1,024 elements | 827.0 | 364.8 | 2.27× faster |
| matmul | 1,024 elements | 1,068.3 | 471.0 | 2.27× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,520.0 | 670.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,850.0 | 8,300.0 | 2.27× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 220.0 | 2.27× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 220.0 | 2.27× faster |
| left shift | 3 elements | 416.4 | 183.2 | 2.27× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,480.0 | 650.0 | 2.28× faster |
| isnan | 3 elements | 446.5 | 196.0 | 2.28× faster |
| cumprod | 1,024 elements | 4,946.0 | 2,169.6 | 2.28× faster |
| where(condition): 1d | 512 elements | 1,870.0 | 820.0 | 2.28× faster |
| Output reuse: take | 8 × 3, float64 | 1,870.0 | 820.0 | 2.28× faster |
| integer greater | 1,024 elements, int64 | 774.7 | 339.6 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,050.0 | 4,400.0 | 2.28× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 350.0 | 2.29× faster |
| Output reuse: not equal | 512 × 3, float64 | 960.0 | 420.0 | 2.29× faster |
| integer less | 1,024 elements, int64 | 789.9 | 344.8 | 2.29× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,370.0 | 2,780.0 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,500.0 | 2,400.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,600.0 | 8,550.0 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,700.0 | 2.29× faster |
| isinf | 3 elements | 449.5 | 195.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,500.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,600.0 | 2,000.0 | 2.30× faster |
| copy | 3 elements | 478.5 | 208.0 | 2.30× faster |
| integer greater equal | 1,024 elements, int64 | 789.3 | 342.1 | 2.31× faster |
| integer mod | 3 elements, int64 | 423.2 | 183.1 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| integer power | 3 elements, int64 | 407.0 | 175.6 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 4,400.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,200.0 | 4,400.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,050.0 | 8,200.0 | 2.32× faster |
| integer pow | 3 elements, int64 | 408.8 | 175.8 | 2.33× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,500.0 | 8,800.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| Output reuse: fabs | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| bitwise xor | 3 elements | 402.6 | 172.5 | 2.33× faster |
| integer remainder | 3 elements, int64 | 427.8 | 183.1 | 2.34× faster |
| bitwise and | 3 elements | 401.5 | 171.4 | 2.34× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,191.6 | 506.1 | 2.35× faster |
| squeeze | 1 × 16 × 64 | 357.0 | 151.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,500.0 | 11,600.0 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,200.0 | 4,300.0 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| integer less equal | 3 elements, int64 | 434.3 | 182.7 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,700.0 | 8,700.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,700.0 | 11,200.0 | 2.38× faster |
| 3D vector component-wise division | pre-existing rows | 461.3 | 193.2 | 2.39× faster |
| ceil | 3 elements | 396.4 | 165.8 | 2.39× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,700.0 | 2,800.0 | 2.39× faster |
| less equal | 3 elements | 433.7 | 181.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,600.0 | 11,500.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 250.0 | 2.40× faster |
| integer greater | 3 elements, int64 | 413.4 | 172.0 | 2.40× faster |
| rollaxis | 1 × 3 | 775.5 | 322.5 | 2.40× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,600.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,500.0 | 11,000.0 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 2,200.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,750.0 | 11,100.0 | 2.41× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 170.0 | 2.41× faster |
| bitwise or | 3 elements | 413.4 | 171.2 | 2.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,300.0 | 8,400.0 | 2.42× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,450.0 | 600.0 | 2.42× faster |
| floor | 3 elements | 396.4 | 164.0 | 2.42× faster |
| Array method: astype | 3 elements | 366.7 | 151.7 | 2.42× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,850.0 | 11,100.0 | 2.42× faster |
| not equal | 3 elements | 432.9 | 178.4 | 2.43× faster |
| 2D vector component-wise division | pre-existing rows | 456.5 | 188.1 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| integer negative | 1,024 elements, int64 | 669.7 | 275.1 | 2.43× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,400.0 | 575.0 | 2.43× faster |
| integer greater equal | 3 elements, int64 | 417.9 | 171.3 | 2.44× faster |
| integer not equal | 3 elements, int64 | 419.4 | 171.5 | 2.45× faster |
| integer equal | 3 elements, int64 | 418.7 | 171.1 | 2.45× faster |
| maximum | 3 elements | 444.0 | 181.0 | 2.45× faster |
| bincount | 3 elements | 487.0 | 198.5 | 2.45× faster |
| dot | 1,024 elements | 870.6 | 354.7 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,750.0 | 2.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,550.0 | 4,700.0 | 2.46× faster |
| greater equal | 3 elements | 455.4 | 185.0 | 2.46× faster |
| logical and | 3 elements | 438.5 | 178.1 | 2.46× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,750.0 | 710.0 | 2.46× faster |
| less | 3 elements | 441.0 | 178.9 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,700.0 | 2.47× faster |
| Output reuse: isnan | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| concatenate | 1,024 elements | 1,493.0 | 604.0 | 2.47× faster |
| minimum | 3 elements | 445.5 | 180.2 | 2.47× faster |
| count nonzero | 3 elements | 295.5 | 119.5 | 2.47× faster |
| hypot | 3 elements | 418.0 | 168.4 | 2.48× faster |
| greater | 3 elements | 424.3 | 170.2 | 2.49× faster |
| around.decimals | 3 elements | 2,618.0 | 1,048.0 | 2.50× faster |
| column stack | 1,024 elements | 3,592.0 | 1,437.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,500.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 200.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,750.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,550.0 | 10,550.0 | 2.52× faster |
| operator.divmod | 3 elements | 1,131.5 | 449.4 | 2.52× faster |
| Arguments: bincount weights | 8 elements | 680.0 | 270.0 | 2.52× faster |
| integer equal | 1,024 elements, int64 | 737.6 | 291.7 | 2.53× faster |
| equal | 3 elements | 424.3 | 167.6 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,500.0 | 2.53× faster |
| integer divmod | 3 elements, int64 | 1,036.7 | 407.9 | 2.54× faster |
| where(condition): 2d | 512 × 2 | 6,230.0 | 2,450.0 | 2.54× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,420.0 | 950.0 | 2.55× faster |
| Output reuse: invert | 512 × 3, int64 | 1,200.0 | 470.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,025.0 | 400.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,300.0 | 10,650.0 | 2.56× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,670.0 | 1,430.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,150.0 | 7,400.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| indices | 32 × 32 | 3,957.0 | 1,528.5 | 2.59× faster |
| integer not equal | 1,024 elements, int64 | 762.5 | 294.1 | 2.59× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,040.0 | 400.0 | 2.60× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 414.0 | 159.0 | 2.60× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,350.0 | 900.0 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,200.0 | 7,350.0 | 2.61× faster |
| arccos | 3 elements | 407.6 | 156.0 | 2.61× faster |
| integer operator.less | 1,024 elements, int64 | 838.2 | 320.5 | 2.62× faster |
| Array method: flatten | 1,024 elements | 511.1 | 195.2 | 2.62× faster |
| transpose | 1 × 3 | 399.5 | 152.5 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,100.0 | 800.0 | 2.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| arange | 3 elements | 470.7 | 178.9 | 2.63× faster |
| result type | 3 elements | 215.0 | 81.7 | 2.63× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,000.0 | 380.0 | 2.63× faster |
| inner | 1,024 elements | 1,069.5 | 405.5 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,400.0 | 2.64× faster |
| shape | 1,024 elements | 223.5 | 84.5 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| result type | 1,024 elements | 217.5 | 82.0 | 2.65× faster |
| integer operator.add | 3 elements, int64 | 448.6 | 169.1 | 2.65× faster |
| nanmin | 1,024 elements, finite/NaN | 3,209.0 | 1,209.5 | 2.65× faster |
| nonzero | 3 elements | 558.5 | 210.5 | 2.65× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.0 | 290.0 | 2.66× faster |
| round.decimals | 3 elements | 2,879.5 | 1,080.5 | 2.66× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,050.0 | 10,150.0 | 2.67× faster |
| sin | 3 elements | 388.3 | 145.7 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| integer operator.greater | 1,024 elements, int64 | 856.5 | 321.0 | 2.67× faster |
| operator.floordiv | 3 elements | 480.6 | 180.0 | 2.67× faster |
| shape | 3 elements | 223.0 | 83.5 | 2.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 866.9 | 324.6 | 2.67× faster |
| unravel index | 3 elements | 857.0 | 320.5 | 2.67× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,070.0 | 400.0 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,550.0 | 1,700.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 865.2 | 322.5 | 2.68× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,900.0 | 2.68× faster |
| Array method: copy | 1,024 elements | 521.0 | 193.9 | 2.69× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,150.0 | 800.0 | 2.69× faster |
| integer operator.multiply | 3 elements, int64 | 456.1 | 169.4 | 2.69× faster |
| cos | 3 elements | 390.2 | 144.6 | 2.70× faster |
| integer operator.subtract | 3 elements, int64 | 458.8 | 170.0 | 2.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,350.0 | 500.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,200.0 | 9,700.0 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,490.0 | 550.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 350.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 28,000.0 | 10,300.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,600.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,350.0 | 1,600.0 | 2.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,250.0 | 4,500.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| logical not | 3 elements | 407.2 | 149.5 | 2.72× faster |
| bitwise invert | 3 elements | 397.0 | 145.6 | 2.73× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| positive | 3 elements | 386.4 | 141.6 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,200.0 | 9,600.0 | 2.73× faster |
| integer operator.negative | 1,024 elements, int64 | 713.7 | 261.5 | 2.73× faster |
| invert | 3 elements | 396.8 | 145.3 | 2.73× faster |
| interp.unordered | 1,024 elements | 37,829.5 | 13,833.5 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 10,700.0 | 3,900.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 400.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 200.0 | 2.75× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 2,500.0 | 2.76× faster |
| sign | 3 elements | 396.7 | 143.5 | 2.76× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,700.0 | 2.76× faster |
| Output reuse: add | 8 × 3, float64 | 665.0 | 240.0 | 2.77× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 220.0 | 2.77× faster |
| operator.matmul | 1,024 elements | 1,094.5 | 394.5 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,600.0 | 6,700.0 | 2.78× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,950.0 | 700.0 | 2.79× faster |
| bitwise not | 3 elements | 402.7 | 144.5 | 2.79× faster |
| integer positive | 3 elements, int64 | 386.0 | 138.2 | 2.79× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,750.0 | 1,700.0 | 2.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,600.0 | 9,500.0 | 2.80× faster |
| isinf | 1,024 elements | 881.5 | 314.5 | 2.80× faster |
| integer operator.remainder | 3 elements, int64 | 468.7 | 167.1 | 2.80× faster |
| operator.left shift | 3 elements | 461.4 | 164.0 | 2.81× faster |
| integer maximum | 3 elements, int64 | 413.3 | 146.8 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,750.0 | 9,500.0 | 2.82× faster |
| operator.right shift | 3 elements | 459.9 | 163.3 | 2.82× faster |
| integer negative | 3 elements, int64 | 391.2 | 138.6 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| integer add | 1,024 elements, int64 | 1,051.5 | 370.4 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| reshape | 1,024 elements | 680.0 | 238.5 | 2.85× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,368.8 | 480.0 | 2.85× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| integer minimum | 3 elements, int64 | 415.8 | 145.3 | 2.86× faster |
| nanmax | 1,024 elements, finite/NaN | 3,354.0 | 1,169.5 | 2.87× faster |
| Output reuse: multiply | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,800.0 | 6,550.0 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,650.0 | 4,400.0 | 2.88× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,020.0 | 1,050.0 | 2.88× faster |
| integer operator.power | 3 elements, int64 | 460.5 | 160.1 | 2.88× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| abs | 3 elements | 397.4 | 137.8 | 2.88× faster |
| Arguments: searchsorted right | 512 elements | 1,155.0 | 400.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| integer absolute | 3 elements, int64 | 384.8 | 133.0 | 2.89× faster |
| squared length | 1,024 elements | 993.9 | 343.5 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 466.6 | 161.0 | 2.90× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 2,000.0 | 2.90× faster |
| integer operator.bitwise or | 3 elements, int64 | 466.7 | 160.7 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,950.0 | 1,700.0 | 2.91× faster |
| integer abs | 3 elements, int64 | 387.3 | 133.0 | 2.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,200.0 | 2.92× faster |
| transpose | 16 × 64 | 442.5 | 151.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,500.0 | 2.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,500.0 | 2.93× faster |
| Arguments: interp period | 512 elements | 21,620.0 | 7,370.0 | 2.93× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,350.0 | 460.0 | 2.93× faster |
| operator.xor | 3 elements | 473.8 | 161.4 | 2.94× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,200.0 | 4,150.0 | 2.94× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| Output reuse: round | 8 × 3, float64 | 1,060.0 | 360.0 | 2.94× faster |
| integer operator.not equal | 3 elements, int64 | 484.6 | 164.3 | 2.95× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 6,200.0 | 2,100.0 | 2.95× faster |
| Array protocol: contains | 1,024 int64 elements | 2,270.5 | 768.1 | 2.96× faster |
| absolute | 3 elements | 408.6 | 138.2 | 2.96× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 7,100.0 | 2,400.0 | 2.96× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 7,700.0 | 2,600.0 | 2.96× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,650.0 | 2.97× faster |
| integer operator.less | 3 elements, int64 | 455.0 | 153.1 | 2.97× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,490.0 | 500.0 | 2.98× faster |
| integer operator.greater | 3 elements, int64 | 458.9 | 153.4 | 2.99× faster |
| tan | 3 elements | 395.6 | 132.2 | 2.99× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 800.0 | 3.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,800.0 | 600.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: maximum | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| integer operator.greater equal | 3 elements, int64 | 461.2 | 153.7 | 3.00× faster |
| integer operator.equal | 1,024 elements, int64 | 874.5 | 291.3 | 3.00× faster |
| integer operator.less equal | 3 elements, int64 | 467.1 | 155.5 | 3.00× faster |
| 3D vector absolute value | pre-existing rows | 389.5 | 129.5 | 3.01× faster |
| squared distance | 1,024 elements | 2,167.8 | 720.1 | 3.01× faster |
| bool | scalar 3 | 271.0 | 90.0 | 3.01× faster |
| 2D vector absolute value | pre-existing rows | 389.8 | 129.2 | 3.02× faster |
| sqrt | 3 elements | 386.0 | 127.9 | 3.02× faster |
| integer operator.not equal | 1,024 elements, int64 | 841.1 | 278.6 | 3.02× faster |
| argmin | 1,024 elements | 1,198.0 | 396.5 | 3.02× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.0 | 1,600.0 | 3.03× faster |
| random.rand | 1,024 elements | 7,210.5 | 2,375.5 | 3.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,800.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| copy | 1,024 elements | 864.5 | 282.5 | 3.06× faster |
| integer subtract | 1,024 elements, int64 | 1,114.0 | 363.0 | 3.07× faster |
| negative | 3 elements | 402.1 | 130.9 | 3.07× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 650.0 | 3.08× faster |
| reshape | 3 elements | 691.5 | 224.5 | 3.08× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 600.0 | 3.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,850.0 | 600.0 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 230.0 | 3.09× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,950.0 | 1,600.0 | 3.09× faster |
| Output reuse: argmax | 8 × 3, float64 | 960.0 | 310.0 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,400.0 | 3.12× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,360.0 | 1,075.0 | 3.13× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,915.0 | 930.0 | 3.13× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,700.0 | 3.15× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,060.0 | 970.0 | 3.15× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 710.0 | 225.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,850.0 | 900.0 | 3.17× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Array method: prod | 3 elements | 705.0 | 222.5 | 3.17× faster |
| vector norm: ord=0, axis=0 | 512 elements | 3,970.0 | 1,250.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,100.0 | 3.18× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,415.0 | 2,330.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,600.0 | 3.19× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 4,750.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,800.0 | 1,500.0 | 3.20× faster |
| Output reuse: argmin | 8 × 3, float64 | 960.0 | 300.0 | 3.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,020.0 | 630.0 | 3.21× faster |
| where | 1,024 elements | 2,111.5 | 657.5 | 3.21× faster |
| linspace: dtype=float64 | 512 samples | 6,685.0 | 2,080.0 | 3.21× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 1,600.0 | 3.22× faster |
| integer operator.equal | 3 elements, int64 | 502.9 | 156.2 | 3.22× faster |
| integer divmod | 1,024 elements, int64 | 8,826.7 | 2,738.9 | 3.22× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: clip | 8 × 3, float64 | 2,035.0 | 630.0 | 3.23× faster |
| integer operator.add | 1,024 elements, int64 | 1,114.3 | 344.8 | 3.23× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,490.0 | 460.0 | 3.24× faster |
| 2D vector unary plus | pre-existing rows | 409.1 | 126.0 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| frombuffer.offset | 3 elements | 600.5 | 184.5 | 3.25× faster |
| operator.divmod | 1,024 elements | 8,928.4 | 2,740.4 | 3.26× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,900.0 | 1,500.0 | 3.27× faster |
| Array method: all | 1,024 elements | 2,468.4 | 754.5 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 601.0 | 183.5 | 3.28× faster |
| Output reuse: positive | 512 × 3, float64 | 950.0 | 290.0 | 3.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,800.0 | 3.28× faster |
| sort | 3 elements, non-monotonic | 939.5 | 286.5 | 3.28× faster |
| array equiv | 3 elements | 1,842.5 | 561.0 | 3.28× faster |
| bool | scalar 1,024 | 271.0 | 82.5 | 3.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 2,300.0 | 700.0 | 3.29× faster |
| unique: return counts | 512 elements | 13,785.0 | 4,195.0 | 3.29× faster |
| divmod | 1,024 elements | 13,556.5 | 4,120.3 | 3.29× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 1,700.0 | 3.29× faster |
| 3D vector unary plus | pre-existing rows | 415.5 | 125.9 | 3.30× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,420.0 | 430.0 | 3.30× faster |
| integer operator.negative | 3 elements, int64 | 417.5 | 126.4 | 3.30× faster |
| take | 1,024 elements | 4,278.0 | 1,294.0 | 3.31× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,550.0 | 5,000.0 | 3.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,600.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,600.0 | 3.31× faster |
| integer operator.positive | 3 elements, int64 | 417.6 | 126.0 | 3.31× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,520.0 | 1,060.0 | 3.32× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,650.0 | 1,700.0 | 3.32× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,975.0 | 4,500.0 | 3.33× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,161.5 | 348.9 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 210.0 | 3.33× faster |
| array equal | 1,024 elements | 1,961.5 | 588.0 | 3.34× faster |
| eye | 32 × 32 | 1,427.5 | 427.5 | 3.34× faster |
| linspace: dtype=bool | 512 samples | 7,580.0 | 2,270.0 | 3.34× faster |
| count nonzero | 1,024 elements | 987.5 | 295.5 | 3.34× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,350.0 | 1,900.0 | 3.34× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,440.0 | 430.0 | 3.35× faster |
| Output reuse: not equal | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| Output reuse: less | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,280.0 | 680.0 | 3.35× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,110.0 | 330.0 | 3.36× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,580.0 | 765.0 | 3.37× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,450.0 | 3.38× faster |
| array equal | 3 elements | 1,404.5 | 415.5 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,800.0 | 3.39× faster |
| integer operator.invert | 3 elements, int64 | 409.8 | 120.7 | 3.40× faster |
| bincount | 1,024 elements | 1,563.5 | 460.0 | 3.40× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| Output reuse: less equal | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| Output reuse: greater | 8 × 3, float64 | 680.0 | 200.0 | 3.40× faster |
| integer operator.absolute | 3 elements, int64 | 412.3 | 121.2 | 3.40× faster |
| around | 1,024 elements | 1,756.0 | 515.5 | 3.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,400.0 | 700.0 | 3.43× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,800.0 | 1,400.0 | 3.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,130.0 | 620.0 | 3.44× faster |
| Arguments: index range | 512 × 3, float64 | 29,855.0 | 8,690.0 | 3.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,800.0 | 3.44× faster |
| Array method: max | 3 elements | 691.9 | 200.3 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 550.0 | 3.45× faster |
| Array method: min | 3 elements | 680.4 | 196.6 | 3.46× faster |
| linspace: dtype=int64 | 512 samples | 8,225.0 | 2,375.0 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,900.0 | 1,700.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| fliplr | 3 elements | 415.5 | 119.5 | 3.48× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 357.0 | 102.5 | 3.48× faster |
| fliplr | 1,024 elements | 413.5 | 118.5 | 3.49× faster |
| moveaxis | 1 × 3 | 2,273.5 | 650.5 | 3.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,450.0 | 700.0 | 3.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,720.0 | 1,920.0 | 3.50× faster |
| isclose | 1,024 elements | 19,165.5 | 5,475.5 | 3.50× faster |
| array equiv | 1,024 elements | 2,486.0 | 709.5 | 3.50× faster |
| linspace: retstep=True | 512 samples | 6,255.0 | 1,785.0 | 3.50× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,000.0 | 570.0 | 3.51× faster |
| vstack | 1,024 elements | 3,427.0 | 976.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.0 | 3,750.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,600.0 | 4,700.0 | 3.53× faster |
| moveaxis | 16 × 64 | 2,304.0 | 652.0 | 3.53× faster |
| round | 1,024 elements | 1,593.4 | 449.5 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,900.0 | 1,100.0 | 3.55× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,861.0 | 9,266.8 | 3.55× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 974.0 | 274.2 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 1,900.0 | 3.55× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,300.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 970.1 | 272.2 | 3.56× faster |
| 2D vector addition | indexed row, tuple as left operand | 975.0 | 273.4 | 3.57× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D vector addition | indexed row, tuple as right operand | 971.8 | 271.8 | 3.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,220.0 | 340.0 | 3.59× faster |
| vstack | 3 elements | 2,577.0 | 716.0 | 3.60× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| ptp | 1,024 elements | 2,975.0 | 825.5 | 3.60× faster |
| Output reuse: sum | 512 × 3, float64 | 7,010.0 | 1,945.0 | 3.60× faster |
| random.uniform | 1,024 elements | 9,381.0 | 2,602.5 | 3.60× faster |
| column stack | 3 elements | 2,302.5 | 638.5 | 3.61× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,960.0 | 820.0 | 3.61× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,008.6 | 279.3 | 3.61× faster |
| divmod | 3 elements | 1,090.8 | 301.5 | 3.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,050.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 989.4 | 273.3 | 3.62× faster |
| flatnonzero | 3 elements | 1,053.5 | 291.0 | 3.62× faster |
| diag | 32 elements | 1,623.5 | 447.5 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,645.0 | 2,650.0 | 3.64× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| Output reuse: take | 512 × 3, float64 | 5,945.0 | 1,630.0 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,017.8 | 278.9 | 3.65× faster |
| Array method: sum | 1,024 elements | 1,031.1 | 282.4 | 3.65× faster |
| Array protocol: iter | 1,024 int64 elements | 32,680.0 | 8,947.3 | 3.65× faster |
| 3D vector negation | pre-existing rows | 425.1 | 116.3 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,004.6 | 274.8 | 3.66× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,015.6 | 277.5 | 3.66× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 983.9 | 268.4 | 3.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 2,200.0 | 600.0 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| 2D vector negation | pre-existing rows | 425.2 | 115.8 | 3.67× faster |
| allclose | 1,024 elements | 21,109.0 | 5,723.5 | 3.69× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,320.0 | 900.0 | 3.69× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 3,900.0 | 3.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| cumsum | 1,024 elements | 4,398.0 | 1,186.5 | 3.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,016.7 | 273.6 | 3.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,390.0 | 910.0 | 3.73× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 750.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 1,700.0 | 3.74× faster |
| linspace: endpoint=False | 512 samples | 5,355.0 | 1,430.0 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,250.0 | 3,800.0 | 3.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 400.0 | 3.75× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 983.8 | 262.2 | 3.75× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,515.0 | 670.0 | 3.75× faster |
| eye | 2 × 2 | 1,231.5 | 327.5 | 3.76× faster |
| Arguments: index range | 8 × 3, float64 | 2,370.0 | 630.0 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,033.8 | 274.5 | 3.77× faster |
| diag | 3 elements | 1,304.0 | 345.5 | 3.77× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 970.8 | 257.2 | 3.77× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,350.0 | 3,800.0 | 3.78× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,795.0 | 740.0 | 3.78× faster |
| distance | 1,024 elements | 2,921.4 | 772.2 | 3.78× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,007.5 | 266.3 | 3.78× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| int64 | scalar 3 | 318.0 | 84.0 | 3.79× faster |
| int64 | scalar 1,024 | 318.0 | 84.0 | 3.79× faster |
| random.rand | 3 elements | 684.0 | 180.5 | 3.79× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 500.0 | 3.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,900.0 | 500.0 | 3.80× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 760.0 | 200.0 | 3.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,450.0 | 3,800.0 | 3.80× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,560.0 | 410.0 | 3.80× faster |
| trace | 32 × 32 | 1,196.0 | 314.0 | 3.81× faster |
| diff | 3 elements | 2,097.0 | 550.5 | 3.81× faster |
| isneginf | 1,024 elements | 2,374.5 | 621.5 | 3.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,300.0 | 600.0 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,008.6 | 262.7 | 3.84× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,300.0 | 3.85× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,810.0 | 470.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,500.0 | 3,500.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,700.0 | 700.0 | 3.86× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 400.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,880.0 | 740.0 | 3.89× faster |
| Array method: any | 3 elements | 1,465.5 | 376.5 | 3.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,210.0 | 1,080.0 | 3.90× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,650.0 | 3,500.0 | 3.90× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,330.0 | 1,110.0 | 3.90× faster |
| amax | 1,024 elements | 1,613.6 | 413.0 | 3.91× faster |
| clip | 1,024 elements | 2,842.6 | 727.4 | 3.91× faster |
| Array protocol: iter | 3 int64 elements | 597.7 | 152.7 | 3.91× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,550.0 | 3,200.0 | 3.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,750.0 | 700.0 | 3.93× faster |
| intp | scalar 3 | 319.0 | 81.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| intp | scalar 1,024 | 317.5 | 80.5 | 3.94× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 14,020.0 | 3,550.0 | 3.95× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 200.0 | 3.95× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 200.0 | 3.95× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,250.0 | 1,070.0 | 3.97× faster |
| unique: return index | 512 elements | 16,455.0 | 4,140.0 | 3.97× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,830.0 | 460.0 | 3.98× faster |
| stack | 1,024 elements | 3,287.6 | 826.2 | 3.98× faster |
| identity | 2 × 2 | 1,438.5 | 361.0 | 3.98× faster |
| 2D vector addition | existing row, tuple as right operand | 764.4 | 191.5 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,300.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,800.0 | 700.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 2,000.0 | 500.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 500.0 | 4.00× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,005.0 | 1,740.0 | 4.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 3,800.0 | 4.03× faster |
| positive | 1,024 elements | 840.6 | 208.6 | 4.03× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,730.0 | 2,400.0 | 4.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 750.0 | 4.07× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,200.0 | 540.0 | 4.07× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,450.0 | 3,300.0 | 4.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,450.0 | 3,300.0 | 4.08× faster |
| take | 3 elements | 999.0 | 245.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,900.0 | 1,200.0 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 796.0 | 194.8 | 4.09× faster |
| 2D vector subtraction | existing row, tuple as right operand | 797.7 | 193.8 | 4.12× faster |
| identity | 32 × 32 | 1,962.0 | 476.5 | 4.12× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,000.0 | 3,400.0 | 4.12× faster |
| amin | 1,024 elements | 1,635.2 | 397.1 | 4.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,250.0 | 3,200.0 | 4.14× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,325.0 | 320.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| Arguments: searchsorted right | 8 elements | 1,120.0 | 270.0 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,450.0 | 3,000.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,900.0 | 5,750.0 | 4.16× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,800.0 | 3,800.0 | 4.16× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 27,900.0 | 6,700.0 | 4.16× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,750.0 | 3,300.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| ravel multi index | 3 elements | 1,100.0 | 263.5 | 4.17× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,300.0 | 4.18× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 500.0 | 4.20× faster |
| cross | 1,024 × 3 | 26,697.0 | 6,348.4 | 4.21× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,430.0 | 340.0 | 4.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 875.4 | 207.8 | 4.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,800.0 | 3,750.0 | 4.21× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,340.0 | 1,030.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,400.0 | 4.21× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,770.0 | 420.0 | 4.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 3,700.0 | 4.22× faster |
| trace | 1 × 3 | 1,192.0 | 282.5 | 4.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 764.7 | 181.1 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,700.0 | 3,000.0 | 4.23× faster |
| ix  | 1,024 elements | 2,184.9 | 514.6 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,450.0 | 3,400.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,400.0 | 800.0 | 4.25× faster |
| Output reuse: stack | 8 × 3, float64 | 2,850.0 | 670.0 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 799.3 | 187.8 | 4.26× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 764.1 | 179.3 | 4.26× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,370.0 | 555.0 | 4.27× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,200.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| rollaxis | 16 × 64 | 770.5 | 179.5 | 4.29× faster |
| 3D vector subtraction | existing row, tuple as left operand | 801.4 | 186.5 | 4.30× faster |
| broadcast arrays | 3 elements | 1,395.5 | 324.5 | 4.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,600.0 | 4.31× faster |
| 2D vector subtraction | existing row, tuple as left operand | 765.1 | 176.6 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,900.0 | 900.0 | 4.33× faster |
| isposinf | 1,024 elements | 2,883.0 | 664.5 | 4.34× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,785.0 | 870.0 | 4.35× faster |
| 3D vector subtraction | existing row, tuple as right operand | 802.8 | 184.5 | 4.35× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 767.1 | 175.9 | 4.36× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,310.0 | 300.0 | 4.37× faster |
| ix  | 3 elements | 2,204.9 | 502.4 | 4.39× faster |
| rad2deg | 1,024 elements | 2,050.9 | 467.3 | 4.39× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,300.0 | 750.0 | 4.40× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 250.0 | 4.40× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,400.0 | 1,000.0 | 4.40× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,600.0 | 590.0 | 4.41× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 45,050.0 | 10,200.0 | 4.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,990.0 | 450.0 | 4.42× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| degrees | 1,024 elements | 2,046.8 | 462.1 | 4.43× faster |
| 2D vector addition | existing row, tuple as left operand | 773.6 | 174.6 | 4.43× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 1,600.0 | 4.44× faster |
| full like | 3 elements | 1,053.5 | 237.0 | 4.45× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 800.0 | 179.7 | 4.45× faster |
| Output reuse: var | 512 × 3, float64 | 27,365.0 | 6,140.0 | 4.46× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,650.0 | 2,160.0 | 4.47× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,790.0 | 400.0 | 4.48× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 27,800.0 | 6,200.0 | 4.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,800.0 | 3,300.0 | 4.48× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 26,700.0 | 5,950.0 | 4.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,350.0 | 5,200.0 | 4.49× faster |
| Output reuse: std | 512 × 3, float64 | 28,650.0 | 6,380.0 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,800.0 | 400.0 | 4.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,800.0 | 400.0 | 4.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,640.0 | 1,695.0 | 4.51× faster |
| Arguments: take clip | 512 × 3, float64 | 6,330.0 | 1,400.0 | 4.52× faster |
| integer positive | 1,024 elements, int64 | 907.7 | 200.7 | 4.52× faster |
| broadcast arrays | 1,024 elements | 1,409.5 | 311.5 | 4.52× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,360.0 | 300.0 | 4.53× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 4,600.0 | 4.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,000.0 | 3,300.0 | 4.55× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,000.0 | 440.0 | 4.55× faster |
| integer true divide | 3 elements, int64 | 952.0 | 208.9 | 4.56× faster |
| integer divide | 3 elements, int64 | 948.2 | 207.8 | 4.56× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,780.0 | 390.0 | 4.56× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 760.2 | 166.5 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| diff | 1,024 elements | 2,949.0 | 644.5 | 4.58× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,100.0 | 3,300.0 | 4.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,600.0 | 4,500.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| full | 3 elements | 806.0 | 175.5 | 4.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 3,200.0 | 4.59× faster |
| meshgrid | two 32-element vectors | 13,391.0 | 2,914.5 | 4.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,150.0 | 4.60× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 797.6 | 173.1 | 4.61× faster |
| 3D vector addition | existing row, tuple as left operand | 819.2 | 177.7 | 4.61× faster |
| interp.unordered | 3 elements | 1,033.0 | 223.5 | 4.62× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,850.0 | 400.0 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,750.0 | 4,700.0 | 4.63× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 4,600.0 | 4.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 4,500.0 | 4.64× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 801.9 | 172.2 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,000.0 | 4,500.0 | 4.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,000.0 | 4,500.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,400.0 | 300.0 | 4.67× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 2,100.0 | 450.0 | 4.67× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,200.0 | 4.68× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,090.0 | 660.0 | 4.68× faster |
| expand dims | 1,024 elements | 1,470.0 | 313.0 | 4.70× faster |
| all | 1,024 elements | 3,405.6 | 724.1 | 4.70× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 25,500.0 | 5,400.0 | 4.72× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,200.0 | 4,700.0 | 4.72× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 550.0 | 4.73× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,400.0 | 4.75× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,555.0 | 1,380.0 | 4.75× faster |
| left shift | 1,024 elements | 1,596.7 | 335.8 | 4.75× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 2,700.0 | 4.78× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,530.0 | 320.0 | 4.78× faster |
| determinant | 32 × 32 | 10,501.0 | 2,195.9 | 4.78× faster |
| expand dims | 3 elements | 1,461.5 | 305.5 | 4.78× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 2,400.0 | 500.0 | 4.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,360.0 | 700.0 | 4.80× faster |
| broadcast to | 3 elements | 2,314.5 | 482.0 | 4.80× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,450.0 | 4.81× faster |
| full like | 1,024 elements | 1,345.5 | 279.5 | 4.81× faster |
| right shift | 1,024 elements | 1,903.6 | 395.1 | 4.82× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,800.0 | 1,200.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,190.0 | 660.0 | 4.83× faster |
| broadcast to | 1,024 elements | 2,392.5 | 493.0 | 4.85× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,400.0 | 700.0 | 4.86× faster |
| linalg.det | 32 × 32 | 10,772.0 | 2,211.6 | 4.87× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,650.0 | 4,230.0 | 4.88× faster |
| stack | 3 elements | 2,502.3 | 511.5 | 4.89× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,135.0 | 1,660.0 | 4.90× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,320.0 | 1,900.0 | 4.91× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| flatnonzero | 1,024 elements | 4,801.5 | 974.5 | 4.93× faster |
| broadcast shapes | 1,024 elements | 1,379.0 | 279.5 | 4.93× faster |
| interp | 3 elements | 1,158.5 | 234.5 | 4.94× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,300.0 | 4,300.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 1,300.0 | 4.96× faster |
| broadcast shapes | 3 elements | 1,322.5 | 266.5 | 4.96× faster |
| full | 1,024 elements | 1,075.5 | 216.0 | 4.98× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,140.0 | 630.0 | 4.98× faster |
| vecdot | 3 elements | 802.5 | 161.0 | 4.98× faster |
| Output reuse: radians | 512 × 3, float64 | 2,595.0 | 520.0 | 4.99× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,750.0 | 550.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 2,000.0 | 400.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 200.0 | 5.00× faster |
| matmul | 3 elements | 944.0 | 188.8 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,500.0 | 300.0 | 5.00× faster |
| nonzero | 1,024 elements | 4,359.0 | 870.5 | 5.01× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,255.0 | 650.0 | 5.01× faster |
| searchsorted | 1,024 elements | 14,737.0 | 2,940.5 | 5.01× faster |
| integer operator.positive | 1,024 elements, int64 | 940.3 | 187.1 | 5.03× faster |
| Arguments: std correction | 512 × 3, float64 | 27,325.0 | 5,405.0 | 5.06× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,300.0 | 4,200.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,300.0 | 2,800.0 | 5.11× faster |
| operator.left shift | 1,024 elements | 1,641.0 | 320.1 | 5.13× faster |
| Arguments: var correction | 512 × 3, float64 | 27,505.0 | 5,340.0 | 5.15× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,850.0 | 2,300.0 | 5.15× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: prod | 512 × 3, float64 | 6,255.0 | 1,210.0 | 5.17× faster |
| operator.right shift | 1,024 elements | 1,910.0 | 369.4 | 5.17× faster |
| outer | 1,024 elements | 15,718.5 | 3,032.5 | 5.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,800.0 | 4,200.0 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,040.0 | 200.0 | 5.20× faster |
| argmax | 3 elements | 981.0 | 188.5 | 5.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,200.0 | 5.21× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 2,800.0 | 5.21× faster |
| where | 3 elements | 937.4 | 179.7 | 5.22× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,950.0 | 4,200.0 | 5.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,100.0 | 4,200.0 | 5.26× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,350.0 | 1,200.0 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,000.0 | 5.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,990.0 | 5,630.0 | 5.33× faster |
| Array protocol: repr | 1,024 int64 elements | 31,977.0 | 5,999.4 | 5.33× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,305.0 | 2,120.0 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| argsort | 3 elements, non-monotonic | 1,159.0 | 217.0 | 5.34× faster |
| Output reuse: stack | 512 × 3, float64 | 8,295.0 | 1,540.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: mean | 512 × 3, float64 | 10,090.0 | 1,865.0 | 5.41× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,250.0 | 600.0 | 5.42× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,060.0 | 380.0 | 5.42× faster |
| repeat | 3 elements | 1,073.5 | 198.0 | 5.42× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,100.0 | 2,600.0 | 5.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,530.0 | 650.0 | 5.43× faster |
| searchsorted | 3 elements | 1,075.5 | 198.0 | 5.43× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,840.0 | 520.0 | 5.46× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,800.0 | 5.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,110.0 | 5,495.0 | 5.48× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,850.0 | 700.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| fabs | 1,024 elements | 2,454.0 | 446.0 | 5.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,190.0 | 760.0 | 5.51× faster |
| integer operator.true divide | 3 elements, int64 | 1,029.2 | 186.6 | 5.52× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,100.0 | 3,280.0 | 5.52× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,165.0 | 5,275.0 | 5.53× faster |
| hstack | 1,024 elements | 2,498.2 | 451.8 | 5.53× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 2,800.0 | 5.54× faster |
| Array method: mean | 1,024 elements | 2,830.5 | 510.5 | 5.54× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,550.0 | 1,000.0 | 5.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,280.0 | 770.0 | 5.56× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,820.0 | 3,380.0 | 5.57× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,300.0 | 5.61× faster |
| integer operator.matmul | 3 elements, int64 | 922.1 | 163.7 | 5.63× faster |
| 2D vector cross product | pre-existing rows | 467.6 | 82.6 | 5.66× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,120.0 | 5,140.0 | 5.67× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 700.0 | 5.71× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,575.0 | 450.0 | 5.72× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 2,800.0 | 5.79× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| zeros like: dtype=bool | 8 elements | 1,160.0 | 200.0 | 5.80× faster |
| repeat | 1,024 elements | 6,599.0 | 1,136.0 | 5.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,125.0 | 710.0 | 5.81× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,845.0 | 3,230.0 | 5.83× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,350.0 | 2,105.0 | 5.87× faster |
| interp | 1,024 elements | 7,570.0 | 1,290.0 | 5.87× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,650.0 | 450.0 | 5.89× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,200.0 | 2,750.0 | 5.89× faster |
| around | 3 elements | 1,197.5 | 203.0 | 5.90× faster |
| argmin | 3 elements | 1,079.0 | 182.0 | 5.93× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,215.0 | 1,210.0 | 5.96× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,950.0 | 3,000.0 | 5.98× faster |
| ravel multi index | 1,024 elements | 5,791.0 | 967.5 | 5.99× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,310.0 | 720.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 2,750.0 | 6.00× faster |
| Arguments: unique equal nan | 512 elements | 14,395.0 | 2,380.0 | 6.05× faster |
| std | 1,024 elements | 12,220.5 | 2,013.0 | 6.07× faster |
| random.randint | 1,024 elements | 12,411.0 | 2,042.5 | 6.08× faster |
| Output reuse: amax | 8 × 3, float64 | 2,090.0 | 340.0 | 6.15× faster |
| sum | 1,024 elements | 1,784.7 | 290.1 | 6.15× faster |
| radians | 1,024 elements | 2,042.9 | 330.6 | 6.18× faster |
| split | 1,024 elements | 7,615.5 | 1,231.0 | 6.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,900.0 | 1,600.0 | 6.19× faster |
| deg2rad | 1,024 elements | 2,035.7 | 328.7 | 6.19× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,785.0 | 11,585.0 | 6.20× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 61,045.0 | 9,850.0 | 6.20× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: amin | 8 × 3, float64 | 2,110.0 | 340.0 | 6.21× faster |
| zeros like: dtype=float | 8 elements | 1,180.0 | 190.0 | 6.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,400.0 | 2,800.0 | 6.21× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| zeros like: dtype=bool | 512 elements | 1,250.0 | 200.0 | 6.25× faster |
| operator.matmul | 3 elements | 907.5 | 145.0 | 6.26× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,050.0 | 3,200.0 | 6.27× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,570.0 | 250.0 | 6.28× faster |
| Array method: sum | 3 elements | 715.7 | 113.8 | 6.29× faster |
| array | 1,024 elements | 36,059.5 | 5,731.0 | 6.29× faster |
| meshgrid | two 3-element vectors | 12,075.0 | 1,916.0 | 6.30× faster |
| array split | 1,024 elements | 7,007.0 | 1,109.5 | 6.32× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,035.0 | 11,390.0 | 6.32× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 24,320.0 | 3,820.5 | 6.37× faster |
| split | 3 elements | 6,845.0 | 1,068.5 | 6.41× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,700.0 | 6.41× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,150.0 | 490.0 | 6.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,700.0 | 2,900.0 | 6.45× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,225.0 | 500.0 | 6.45× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,395.0 | 990.0 | 6.46× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,675.0 | 1,030.0 | 6.48× faster |
| zeros like: dtype=float | 512 elements | 1,365.0 | 210.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| Array method: all | 3 elements | 1,311.8 | 200.5 | 6.54× faster |
| array split | 3 elements | 6,196.5 | 945.0 | 6.56× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,150.0 | 480.0 | 6.56× faster |
| Array method: mean | 3 elements | 2,347.0 | 355.5 | 6.60× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,800.0 | 6.64× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 68,650.0 | 10,265.0 | 6.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,800.0 | 3,100.0 | 6.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,770.0 | 700.0 | 6.81× faster |
| argwhere | 1,024 elements | 7,404.1 | 1,081.7 | 6.84× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,375.0 | 490.0 | 6.89× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 2,600.0 | 6.92× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,935.0 | 1,000.0 | 6.94× faster |
| ones | 1,024 elements | 1,292.6 | 185.6 | 6.96× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,840.0 | 550.0 | 6.98× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,285.0 | 900.0 | 6.98× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,700.0 | 3,500.0 | 7.06× faster |
| ones like | 1,024 elements | 1,549.5 | 219.0 | 7.08× faster |
| nansum | 1,024 elements, finite/NaN | 10,574.5 | 1,488.0 | 7.11× faster |
| prod | 3 elements | 1,366.5 | 191.0 | 7.15× faster |
| zeros like: dtype=int | 8 elements | 1,360.0 | 190.0 | 7.16× faster |
| Array method: any | 1,024 elements | 2,554.0 | 355.0 | 7.19× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,550.0 | 350.0 | 7.29× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 600.0 | 7.33× faster |
| ones like | 3 elements | 1,270.0 | 173.0 | 7.34× faster |
| Output reuse: prod | 8 × 3, float64 | 1,910.0 | 260.0 | 7.35× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,915.0 | 260.0 | 7.37× faster |
| inner | 3 elements | 957.5 | 130.0 | 7.37× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,745.0 | 4,570.0 | 7.38× faster |
| cos | 1,024 elements | 4,235.3 | 572.5 | 7.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,450.0 | 600.0 | 7.42× faster |
| sin | 1,024 elements | 4,245.0 | 569.0 | 7.46× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,065.0 | 3,220.0 | 7.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: sum | 8 × 3, float64 | 1,950.0 | 260.0 | 7.50× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,815.0 | 640.0 | 7.52× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 430.0 | 7.56× faster |
| Arguments: unique options | 512 elements | 34,025.0 | 4,490.0 | 7.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,900.0 | 7.58× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,300.0 | 3,600.0 | 7.58× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 3,300.0 | 7.61× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,685.0 | 220.0 | 7.66× faster |
| zeros like | 1,024 elements | 1,379.3 | 179.4 | 7.69× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| cumsum | 3 elements | 1,601.0 | 207.0 | 7.73× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,050.0 | 3,100.0 | 7.76× faster |
| round | 3 elements | 1,091.6 | 140.6 | 7.76× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,900.0 | 3,200.0 | 7.78× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,300.0 | 7.82× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 318,440.0 | 40,580.0 | 7.85× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,120.5 | 2,520.5 | 7.98× faster |
| mean method: out | 8 × 4 × 3, float64 | 4,870.0 | 610.0 | 7.98× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 350.0 | 8.00× faster |
| isneginf | 3 elements | 1,349.0 | 167.0 | 8.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,440.0 | 920.0 | 8.09× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,810.0 | 590.0 | 8.15× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,880.0 | 230.0 | 8.17× faster |
| indices | 2 × 2 | 2,693.5 | 328.0 | 8.21× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,800.0 | 8.22× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,770.0 | 580.0 | 8.22× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,400.0 | 170.0 | 8.24× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 350.0 | 8.29× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,160.0 | 260.0 | 8.31× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,325.0 | 400.0 | 8.31× faster |
| mean | 1,024 elements | 3,375.5 | 405.5 | 8.32× faster |
| ones | 3 elements | 976.7 | 115.9 | 8.43× faster |
| outer | 3 elements | 2,063.5 | 242.0 | 8.53× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,700.0 | 550.0 | 8.55× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,320.0 | 620.0 | 8.58× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,325.0 | 610.0 | 8.73× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,660.0 | 190.0 | 8.74× faster |
| Output reuse: all | 8 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| clip | 3 elements | 2,129.5 | 243.0 | 8.76× faster |
| any | 3 elements | 2,172.0 | 247.5 | 8.78× faster |
| Arguments: interp period | 8 elements | 11,160.0 | 1,270.0 | 8.79× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,115.0 | 240.0 | 8.81× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 350.0 | 8.86× faster |
| hstack | 3 elements | 1,751.0 | 196.2 | 8.92× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,885.0 | 210.0 | 8.98× faster |
| random.uniform | 3 elements | 2,221.0 | 244.0 | 9.10× faster |
| zeros like | 3 elements | 1,108.7 | 121.3 | 9.14× faster |
| interp.periodic | 3 elements | 11,490.0 | 1,255.0 | 9.16× faster |
| ptp | 3 elements | 2,464.5 | 268.5 | 9.18× faster |
| unique: return index | 8 elements | 5,535.0 | 600.0 | 9.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 400.0 | 9.25× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,670.0 | 180.0 | 9.28× faster |
| Output reuse: any | 8 × 3, float64 | 2,140.0 | 230.0 | 9.30× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,080.0 | 5,765.0 | 9.38× faster |
| 3D vector dot product | pre-existing rows | 743.9 | 79.3 | 9.38× faster |
| linspace | 1,024 elements | 6,775.8 | 721.8 | 9.39× faster |
| dot | 3 elements | 767.8 | 81.1 | 9.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 53,755.0 | 5,670.0 | 9.48× faster |
| 2D vector dot product | pre-existing rows | 745.6 | 78.6 | 9.49× faster |
| diagflat | 32 elements | 4,855.5 | 511.5 | 9.49× faster |
| linspace: dtype=int64 | 8 samples | 6,810.0 | 710.0 | 9.59× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,735.0 | 6,420.0 | 9.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,435.0 | 5,880.0 | 9.77× faster |
| amax | 3 elements | 1,344.5 | 137.1 | 9.81× faster |
| amin | 3 elements | 1,336.0 | 135.5 | 9.86× faster |
| tile | 1,024 elements | 3,420.0 | 345.0 | 9.91× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,150.0 | 5,855.0 | 9.93× faster |
| tan | 1,024 elements | 5,751.7 | 575.1 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 9,815.0 | 980.0 | 10.02× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,415.0 | 540.0 | 10.03× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,305.0 | 5,795.0 | 10.06× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,215.0 | 5,780.0 | 10.07× faster |
| linspace: dtype=float64 | 8 samples | 5,745.0 | 570.0 | 10.08× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,475.0 | 540.0 | 10.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 20,880.0 | 2,040.0 | 10.24× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,170.0 | 210.0 | 10.33× faster |
| diagflat | 3 elements | 4,371.5 | 422.5 | 10.35× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,780.0 | 170.0 | 10.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,905.0 | 5,710.0 | 10.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 19,915.0 | 1,890.0 | 10.54× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,095.0 | 1,900.0 | 10.58× faster |
| cumprod | 3 elements | 1,442.0 | 136.3 | 10.58× faster |
| isposinf | 3 elements | 1,756.5 | 166.0 | 10.58× faster |
| arccos | 1,024 elements | 6,536.3 | 615.2 | 10.62× faster |
| sum | 3 elements | 1,378.1 | 129.4 | 10.65× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,150.0 | 200.0 | 10.75× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 52,900.0 | 4,700.0 | 11.26× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,320.0 | 380.0 | 11.37× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,500.0 | 4,750.0 | 11.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,330.0 | 290.0 | 11.48× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,230.0 | 280.0 | 11.54× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,730.0 | 580.0 | 11.60× faster |
| linspace: dtype=bool | 8 samples | 6,435.0 | 550.0 | 11.70× faster |
| unique: axis=0, return counts | 512 × 2 | 222,635.0 | 18,840.0 | 11.82× faster |
| mean | 3 elements | 2,789.5 | 235.5 | 11.85× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,700.0 | 1,400.0 | 11.93× faster |
| squared length | 3 elements | 879.0 | 73.5 | 11.96× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,175.0 | 1,510.0 | 12.04× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,460.0 | 370.0 | 12.05× faster |
| nansum | 3 elements, finite/NaN | 4,442.5 | 368.0 | 12.07× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,580.0 | 210.0 | 12.29× faster |
| 3D vector squared length | pre-existing rows | 889.5 | 70.7 | 12.58× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,350.0 | 2,000.0 | 12.68× faster |
| 2D vector squared length | pre-existing rows | 884.6 | 69.3 | 12.76× faster |
| unique: axis=0, return index | 512 × 2 | 246,505.0 | 19,285.0 | 12.78× faster |
| zeros like: dtype=int | 512 elements | 2,710.0 | 210.0 | 12.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,800.0 | 1,300.0 | 12.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,450.0 | 2,100.0 | 13.07× faster |
| linspace: endpoint=False | 8 samples | 4,845.0 | 370.0 | 13.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,450.0 | 1,100.0 | 13.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,500.0 | 1,100.0 | 13.18× faster |
| linspace: retstep=True | 8 samples | 5,280.0 | 400.0 | 13.20× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,170.0 | 540.0 | 13.28× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 1,100.0 | 13.36× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 54,510.0 | 4,060.0 | 13.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,200.0 | 1,050.0 | 13.52× faster |
| random.seed | seed value | 1,399.0 | 103.0 | 13.58× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 264,835.0 | 19,365.0 | 13.68× faster |
| mean method: out | 512 × 4 × 3, float64 | 57,940.0 | 4,220.0 | 13.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 400.0 | 13.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| distance | 3 elements | 2,189.4 | 157.1 | 13.94× faster |
| unravel index | 1,024 elements | 14,728.5 | 1,053.0 | 13.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,250.0 | 1,050.0 | 14.52× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,600.0 | 1,000.0 | 14.60× faster |
| all | 3 elements | 2,090.8 | 142.5 | 14.67× faster |
| tile | 3 elements | 2,854.5 | 194.5 | 14.68× faster |
| 3D vector distance | pre-existing rows | 2,176.9 | 148.1 | 14.70× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,675.0 | 250.0 | 14.70× faster |
| 2D vector distance | pre-existing rows | 2,159.1 | 146.0 | 14.79× faster |
| any | 1,024 elements | 3,699.0 | 249.0 | 14.86× faster |
| vector norm: ord=0, axis=0 | 8 elements | 2,900.0 | 190.0 | 15.26× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,800.0 | 1,100.0 | 15.27× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,100.0 | 15.45× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 58,225.0 | 3,750.0 | 15.53× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,550.0 | 1,000.0 | 15.55× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,340.0 | 3,770.0 | 15.74× faster |
| linalg.norm | 3 elements | 1,460.0 | 91.7 | 15.92× faster |
| 3D vector length (norm) | pre-existing rows | 1,455.8 | 89.4 | 16.28× faster |
| roll | 1,024 elements | 9,325.5 | 572.5 | 16.29× faster |
| squared distance | 3 elements | 1,426.4 | 87.0 | 16.40× faster |
| Output reuse: mean | 8 × 3, float64 | 4,430.0 | 270.0 | 16.41× faster |
| 2D vector length (norm) | pre-existing rows | 1,466.0 | 88.4 | 16.58× faster |
| linalg.det | 3 × 3 | 2,867.6 | 171.8 | 16.69× faster |
| determinant | 3 × 3 | 2,879.6 | 171.2 | 16.82× faster |
| argwhere | 3 elements | 2,536.6 | 148.8 | 17.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,375.0 | 255.0 | 17.16× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,795.0 | 970.0 | 17.31× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 800.0 | 17.38× faster |
| random.randint | 3 elements | 5,098.0 | 290.0 | 17.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 300.0 | 18.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,630.0 | 200.0 | 18.15× faster |
| 3D vector squared distance | pre-existing rows | 1,551.4 | 85.0 | 18.25× faster |
| nanmax | 3 elements, finite/NaN | 2,772.5 | 150.5 | 18.42× faster |
| Output reuse: std | 8 × 3, float64 | 11,255.0 | 610.0 | 18.45× faster |
| Output reuse: any | 512 × 3, float64 | 9,230.0 | 500.0 | 18.46× faster |
| 2D vector squared distance | pre-existing rows | 1,550.0 | 83.6 | 18.54× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,950.0 | 800.0 | 18.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,000.0 | 800.0 | 18.75× faster |
| Output reuse: var | 8 × 3, float64 | 10,830.0 | 570.0 | 19.00× faster |
| nanmin | 3 elements, finite/NaN | 2,905.5 | 151.0 | 19.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 700.0 | 19.71× faster |
| normalize | 3 elements | 2,523.9 | 128.0 | 19.72× faster |
| roll | 3 elements | 8,360.5 | 421.5 | 19.84× faster |
| unique: return counts | 8 elements | 10,525.0 | 530.0 | 19.86× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,000.0 | 750.0 | 20.00× faster |
| 2D vector normalization | pre-existing rows | 2,457.9 | 122.5 | 20.06× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,645.0 | 280.0 | 20.16× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,185.0 | 2,810.0 | 20.35× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 70,525.0 | 3,450.0 | 20.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,550.0 | 600.0 | 20.92× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,650.0 | 700.0 | 20.93× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 78,495.0 | 3,670.0 | 21.39× faster |
| linspace | 3 elements | 5,333.7 | 249.2 | 21.40× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,900.0 | 600.0 | 21.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,050.0 | 600.0 | 21.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 52,640.0 | 2,420.0 | 21.75× faster |
| 3D vector normalization | pre-existing rows | 2,720.1 | 124.2 | 21.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,300.0 | 600.0 | 22.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 52,460.0 | 2,360.0 | 22.23× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,025.0 | 850.0 | 22.38× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,145.0 | 3,340.0 | 22.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 550.0 | 22.73× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 79,390.0 | 3,425.0 | 23.18× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,730.0 | 2,410.0 | 23.95× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,450.0 | 600.0 | 24.08× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,500.0 | 600.0 | 24.17× faster |
| Arguments: unique equal nan | 8 elements | 10,490.0 | 430.0 | 24.40× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,195.0 | 450.0 | 24.88× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,500.0 | 500.0 | 25.00× faster |
| Arguments: unique options | 8 elements | 19,240.0 | 750.0 | 25.65× faster |
| Array protocol: contains | 3 int64 elements | 1,722.5 | 66.9 | 25.75× faster |
| Arguments: var correction | 8 × 3, float64 | 10,890.0 | 420.0 | 25.93× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,740.0 | 440.0 | 26.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,065.0 | 400.0 | 27.66× faster |
| Arguments: std correction | 8 × 3, float64 | 11,400.0 | 410.0 | 27.80× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,635.0 | 400.0 | 29.09× faster |
| unique | 3 elements | 7,700.0 | 258.5 | 29.79× faster |
| std | 3 elements | 10,078.5 | 305.0 | 33.04× faster |
| isclose | 3 elements | 14,549.5 | 411.0 | 35.40× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,075.0 | 910.0 | 48.43× faster |
| unique: axis=0, return index | 8 × 2 | 33,690.0 | 620.0 | 54.34× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,685.0 | 870.0 | 58.26× faster |
| unique: axis=0, return counts | 8 × 2 | 39,805.0 | 620.0 | 64.20× faster |
| allclose | 3 elements | 16,303.0 | 251.0 | 64.95× faster |
| cross | 3 elements | 17,541.5 | 138.1 | 127.02× faster |
| 3D vector cross product | pre-existing rows | 17,555.0 | 134.5 | 130.52× faster |
| Array protocol: repr | 3 int64 elements | 21,426.0 | 100.5 | 213.19× faster |
| coplanar | 4 points | 24,063.0 | 67.5 | 356.49× faster |
| coplanar | 1,024 points | 1,579,365.5 | 2,085.0 | 757.49× faster |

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
