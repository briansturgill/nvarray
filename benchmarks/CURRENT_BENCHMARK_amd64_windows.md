# nvarray full benchmark (amd64, windows)

**2026-12-16 02:00 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **3.00× faster** · Average nvarray vs NumPy: **5.14× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 9,880.0 | 13,125.0 | 1.33× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 25,500.0 | 30,190.0 | 1.18× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 93.0 | 104.0 | 1.12× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 11,430.0 | 12,110.0 | 1.06× slower |
| Output reuse: log2 **NumPy wins** | 512 × 3, float64 | 12,720.0 | 13,120.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 94.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 94.5 | 1.02× slower |
| Output reuse: log **NumPy wins** | 512 × 3, float64 | 7,515.0 | 7,600.0 | 1.01× slower |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 1,000.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.2 | 53.1 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 52.9 | 52.8 | 1.00× faster |
| Array method: tobytes | 3 elements | 98.2 | 97.5 | 1.01× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,215.0 | 8,120.0 | 1.01× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,790.0 | 7,550.0 | 1.03× faster |
| Output reuse: exp | 512 × 3, float64 | 7,570.0 | 7,310.0 | 1.04× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,175.0 | 23,285.0 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,880.0 | 19,840.0 | 1.05× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,000.0 | 1,900.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 28,790.0 | 27,305.0 | 1.05× faster |
| Output reuse: sign | 512 × 3, float64 | 1,470.0 | 1,390.0 | 1.06× faster |
| log1p | 1,024 elements | 7,260.5 | 6,807.5 | 1.07× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,610.0 | 9,010.0 | 1.07× faster |
| arctan2 | 1,024 elements | 13,564.0 | 12,605.5 | 1.08× faster |
| Array method: tolist | 1,024 elements | 15,988.0 | 14,820.0 | 1.08× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,065.0 | 8,330.0 | 1.09× faster |
| asarray | 1,024 elements | 103.0 | 94.5 | 1.09× faster |
| log2 | 1,024 elements | 9,586.0 | 8,790.5 | 1.09× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 630.0 | 1.10× faster |
| Output reuse: hypot | 512 × 3, float64 | 8,170.0 | 7,420.0 | 1.10× faster |
| Array method: tolist | 3 elements | 133.3 | 120.4 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 252.7 | 227.8 | 1.11× faster |
| log10 | 1,024 elements | 6,058.5 | 5,460.0 | 1.11× faster |
| expm1 | 1,024 elements | 6,351.5 | 5,712.0 | 1.11× faster |
| Output reuse: tan | 512 × 3, float64 | 6,140.0 | 5,520.0 | 1.11× faster |
| arcsinh | 1,024 elements | 18,644.5 | 16,752.5 | 1.11× faster |
| sinh | 1,024 elements | 8,644.0 | 7,740.0 | 1.12× faster |
| exp | 1,024 elements | 5,358.0 | 4,793.0 | 1.12× faster |
| arcsin | 1,024 elements | 6,807.5 | 6,070.0 | 1.12× faster |
| Output reuse: arcsin | 512 × 3, float64 | 11,335.0 | 10,060.0 | 1.13× faster |
| floor divide | 1,024 elements | 15,018.0 | 13,283.0 | 1.13× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,487.5 | 79,888.5 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,675.5 | 67,670.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 338.2 | 293.8 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| log | 1,024 elements | 5,932.5 | 5,113.0 | 1.16× faster |
| sin out | 512 elements | 3,100.0 | 2,660.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,695.1 | 2,306.8 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,751.0 | 58,422.5 | 1.18× faster |
| bitwise not | 1,024 elements | 1,038.9 | 877.2 | 1.18× faster |
| bitwise invert | 1,024 elements | 1,040.8 | 876.3 | 1.19× faster |
| invert | 1,024 elements | 1,040.2 | 875.7 | 1.19× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,700.5 | 46,159.0 | 1.21× faster |
| arctan | 1,024 elements | 5,973.5 | 4,924.5 | 1.21× faster |
| Output reuse: trunc | 512 × 3, float64 | 850.0 | 700.0 | 1.21× faster |
| Output reuse: ceil | 512 × 3, float64 | 790.0 | 650.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 680.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| logical and | 1,024 elements | 1,574.6 | 1,283.0 | 1.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 775.0 | 630.0 | 1.23× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: cos | 512 × 3, float64 | 4,520.0 | 3,650.0 | 1.24× faster |
| vecdot | 1,024 elements | 980.0 | 790.0 | 1.24× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 4,500.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 3,200.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| integer operator.invert | 1,024 elements, int64 | 1,082.6 | 863.2 | 1.25× faster |
| Array method: transpose | 3 elements | 256.5 | 204.5 | 1.25× faster |
| copysign | 1,024 elements | 2,793.5 | 2,226.5 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,100.0 | 11,185.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 3,300.0 | 1.27× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,880.0 | 4,620.0 | 1.27× faster |
| Output reuse: rint | 512 × 3, float64 | 830.0 | 650.0 | 1.28× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,555.0 | 4,350.0 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,000.0 | 10,940.0 | 1.28× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.5 | 173.0 | 1.28× faster |
| Output reuse: sin | 512 × 3, float64 | 4,675.0 | 3,640.0 | 1.28× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,400.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,000.0 | 6,900.0 | 1.30× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,240.0 | 1.31× faster |
| Output reuse: log1p | 8 × 3, float64 | 530.0 | 405.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 3,800.0 | 1.32× faster |
| Array method: transpose | 1,024 elements | 266.5 | 202.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 3,900.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 3,400.0 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,700.0 | 7,300.0 | 1.33× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 3,000.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Output reuse: signbit | 512 × 3, float64 | 760.0 | 570.0 | 1.33× faster |
| fmax | 1,024 elements | 894.0 | 670.5 | 1.33× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 176.5 | 131.0 | 1.35× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,470.0 | 1,085.0 | 1.35× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 1,900.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 8,900.0 | 6,500.0 | 1.37× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 4,300.0 | 1.37× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,750.0 | 2,700.0 | 1.39× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,600.0 | 4,750.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,300.0 | 1.39× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,650.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.0 | 400.0 | 1.40× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,391.5 | 2,417.4 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,400.0 | 6,700.0 | 1.40× faster |
| maximum | 1,024 elements | 837.3 | 595.6 | 1.41× faster |
| float64 | scalar 1,024 | 131.5 | 93.5 | 1.41× faster |
| divide | 1,024 elements | 1,017.3 | 721.0 | 1.41× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,500.0 | 4,600.0 | 1.41× faster |
| minimum | 1,024 elements | 853.8 | 603.1 | 1.42× faster |
| fmin.different | 1,024 elements | 865.5 | 608.5 | 1.42× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,440.0 | 19,290.0 | 1.42× faster |
| rint | 1,024 elements | 786.5 | 552.0 | 1.42× faster |
| float64 | scalar 3 | 132.0 | 92.5 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,750.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| true divide | 1,024 elements | 1,015.0 | 707.1 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,355.0 | 3,020.0 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 3,600.0 | 1.44× faster |
| Output reuse: arcsin | 8 × 3, float64 | 520.0 | 360.0 | 1.44× faster |
| logical not | 1,024 elements | 1,210.7 | 834.5 | 1.45× faster |
| fmin | 1,024 elements | 945.5 | 651.0 | 1.45× faster |
| Array method: reshape | 1,024 elements | 214.5 | 147.3 | 1.46× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,650.0 | 2,500.0 | 1.46× faster |
| Output reuse: round | 512 × 3, float64 | 1,550.0 | 1,060.0 | 1.46× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 3,200.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,700.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,800.0 | 4,615.0 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| pow | 3 elements | 479.7 | 325.4 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,150.0 | 6,200.0 | 1.48× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 4,400.0 | 1.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,195.0 | 4,180.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,600.0 | 3,100.0 | 1.48× faster |
| power | 3 elements | 483.3 | 322.8 | 1.50× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: expm1 | 8 × 3, float64 | 510.0 | 340.0 | 1.50× faster |
| iterable | 1,024 elements | 134.0 | 89.0 | 1.51× faster |
| operator.floordiv | 1,024 elements | 7,983.9 | 5,301.0 | 1.51× faster |
| multiply | 3 elements | 427.3 | 282.9 | 1.51× faster |
| integer floor divide | 1,024 elements, int64 | 8,152.9 | 5,380.4 | 1.52× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,850.0 | 3,200.0 | 1.52× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 3,100.0 | 1.52× faster |
| sqrt | 1,024 elements | 1,145.8 | 755.7 | 1.52× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,950.0 | 2,600.0 | 1.52× faster |
| iterable | 3 elements | 134.5 | 88.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,500.0 | 6,200.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,700.0 | 1.54× faster |
| subtract | 3 elements | 425.2 | 275.9 | 1.54× faster |
| Arguments: bincount weights | 512 elements | 1,220.0 | 790.0 | 1.54× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,200.0 | 775.0 | 1.55× faster |
| Output reuse: exp | 8 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,460.0 | 940.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| integer minimum | 1,024 elements, int64 | 829.6 | 530.3 | 1.56× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,630.0 | 1,040.0 | 1.57× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,800.0 | 3,700.0 | 1.57× faster |
| trunc | 1,024 elements | 811.0 | 514.0 | 1.58× faster |
| Array method: ravel | 1,024 elements | 148.5 | 94.0 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,100.0 | 1.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 4,080.0 | 2,580.0 | 1.58× faster |
| add | 3 elements | 421.9 | 266.6 | 1.58× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,400.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 8,900.0 | 5,600.0 | 1.59× faster |
| Array method: ravel | 3 elements | 147.4 | 92.4 | 1.60× faster |
| sqrt out | 512 elements | 830.0 | 520.0 | 1.60× faster |
| integer maximum | 1,024 elements, int64 | 821.0 | 513.8 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,680.0 | 1,050.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| fromiter | 1,024 elements | 17,850.5 | 11,084.5 | 1.61× faster |
| atleast 1d | 3 elements | 300.5 | 186.5 | 1.61× faster |
| logical xor | 1,024 elements | 2,138.8 | 1,321.4 | 1.62× faster |
| remainder | 3 elements | 477.9 | 295.2 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 301.5 | 185.5 | 1.63× faster |
| round.decimals | 1,024 elements | 4,168.5 | 2,561.0 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 1,630.0 | 1,000.0 | 1.63× faster |
| Array method: prod | 1,024 elements | 1,910.5 | 1,170.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 3,300.0 | 1.64× faster |
| Array method: reshape | 3 elements | 215.1 | 131.4 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,500.0 | 5,800.0 | 1.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 2,900.0 | 1.64× faster |
| around.decimals | 1,024 elements | 4,191.0 | 2,555.5 | 1.64× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,600.0 | 18,615.0 | 1.64× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,390.0 | 1,450.0 | 1.65× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,600.0 | 970.0 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 259.0 | 156.0 | 1.66× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,250.0 | 1.66× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,010.0 | 1,810.0 | 1.66× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,730.0 | 1,040.0 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 3,300.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 3,350.0 | 1.67× faster |
| arange | 1,024 elements | 786.4 | 470.0 | 1.67× faster |
| mod | 3 elements | 467.4 | 278.8 | 1.68× faster |
| bitwise or | 1,024 elements | 1,098.4 | 654.3 | 1.68× faster |
| Output reuse: square | 512 × 3, float64 | 890.0 | 530.0 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| floor | 1,024 elements | 737.8 | 439.0 | 1.68× faster |
| Arguments: fromiter count | 512 Python integers | 9,165.0 | 5,445.0 | 1.68× faster |
| frombuffer.writable | 3 elements | 264.0 | 156.5 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 3,200.0 | 1.69× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,700.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,250.0 | 13,050.0 | 1.70× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 715.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 2,100.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,905.0 | 1,690.0 | 1.72× faster |
| trunc | 3 elements | 416.0 | 242.0 | 1.72× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,321.4 | 2,510.0 | 1.72× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,400.0 | 3,700.0 | 1.73× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,500.0 | 2,600.0 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| Output reuse: arccos | 8 × 3, float64 | 520.0 | 300.0 | 1.73× faster |
| nvarray | 3 elements | 193.1 | 111.3 | 1.73× faster |
| integer abs | 1,024 elements, int64 | 1,062.4 | 612.2 | 1.74× faster |
| flip | 1,024 elements | 499.0 | 287.5 | 1.74× faster |
| Output reuse: clip | 512 × 3, float64 | 2,900.0 | 1,670.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,450.0 | 13,500.0 | 1.74× faster |
| Output reuse: power | 8 × 3, float64 | 1,060.0 | 610.0 | 1.74× faster |
| ceil | 1,024 elements | 760.9 | 437.4 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,650.0 | 13,000.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,350.0 | 13,400.0 | 1.74× faster |
| logical or | 1,024 elements | 1,579.1 | 905.4 | 1.74× faster |
| negative | 1,024 elements | 660.9 | 378.2 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,000.0 | 1.75× faster |
| Output reuse: floor divide | 8 × 3, float64 | 980.0 | 560.0 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,550.0 | 13,450.0 | 1.75× faster |
| zeros | 3 elements | 187.9 | 107.0 | 1.76× faster |
| integer absolute | 1,024 elements, int64 | 1,076.3 | 612.8 | 1.76× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,500.0 | 1.76× faster |
| flip | 3 elements | 514.5 | 292.0 | 1.76× faster |
| Arguments: transpose axes | 512 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,600.0 | 4,300.0 | 1.77× faster |
| empty | 3 elements | 186.0 | 105.2 | 1.77× faster |
| Arguments: fromiter count | 8 Python integers | 780.0 | 440.0 | 1.77× faster |
| Output reuse: isfinite | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| frombuffer | 3 elements | 273.0 | 154.0 | 1.77× faster |
| divide | 3 elements | 395.8 | 222.8 | 1.78× faster |
| frombuffer | 1,024 elements | 274.5 | 154.5 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,100.0 | 13,000.0 | 1.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,400.0 | 3,600.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 450.0 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,400.0 | 3,600.0 | 1.78× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,725.0 | 970.0 | 1.78× faster |
| hypot | 1,024 elements | 5,335.4 | 2,994.1 | 1.78× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,470.0 | 3,625.0 | 1.78× faster |
| Arguments: transpose axes | 8 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,900.0 | 3,300.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,300.0 | 2,400.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,300.0 | 2,400.0 | 1.79× faster |
| copysign | 3 elements | 438.0 | 244.0 | 1.80× faster |
| Output reuse: isinf | 512 × 3, float64 | 790.0 | 440.0 | 1.80× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,302.6 | 4,064.0 | 1.80× faster |
| Output reuse: negative | 512 × 3, float64 | 740.0 | 410.0 | 1.80× faster |
| 3D vector component-wise multiplication | pre-existing rows | 460.6 | 255.0 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 2,641.2 | 1,461.7 | 1.81× faster |
| floor divide | 3 elements | 464.3 | 256.7 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| add | 1,024 elements | 790.7 | 436.3 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 2,700.0 | 1.81× faster |
| Output reuse: tan | 8 × 3, float64 | 490.0 | 270.0 | 1.81× faster |
| squeeze | 1 × 3 | 374.0 | 206.0 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| ndim | 1,024 elements | 210.0 | 115.5 | 1.82× faster |
| true divide | 3 elements | 416.8 | 229.0 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,642.3 | 1,451.0 | 1.82× faster |
| unique | 1,024 elements | 13,636.0 | 7,481.3 | 1.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,660.0 | 15,170.0 | 1.82× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,535.0 | 15,095.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,650.0 | 2,000.0 | 1.83× faster |
| sign | 1,024 elements | 1,529.6 | 838.1 | 1.83× faster |
| 3D vector addition | pre-existing rows | 457.2 | 250.3 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,143.7 | 625.4 | 1.83× faster |
| subtract | 1,024 elements | 803.2 | 439.0 | 1.83× faster |
| ndim | 3 elements | 209.5 | 114.5 | 1.83× faster |
| size | 1,024 elements | 245.5 | 134.0 | 1.83× faster |
| sin out | 8 elements | 440.0 | 240.0 | 1.83× faster |
| 3D vector subtraction | pre-existing rows | 476.6 | 259.3 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 3,100.0 | 1.84× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| Arguments: empty like shape | 512 × 3, float64 | 460.0 | 250.0 | 1.84× faster |
| fabs | 3 elements | 425.5 | 231.0 | 1.84× faster |
| size | 3 elements | 247.0 | 134.0 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,300.0 | 4,500.0 | 1.84× faster |
| var | 1,024 elements | 11,983.0 | 6,486.5 | 1.85× faster |
| 2D vector addition | pre-existing rows | 460.1 | 249.0 | 1.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,200.0 | 12,550.0 | 1.85× faster |
| zeros | 1,024 elements | 327.5 | 176.8 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: trunc | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| 2D vector component-wise multiplication | pre-existing rows | 465.2 | 250.4 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,250.0 | 12,500.0 | 1.86× faster |
| Output reuse: radians | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| diagonal | 32 × 32 | 720.5 | 386.5 | 1.86× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,950.0 | 2,655.0 | 1.86× faster |
| where(condition): 2d | 8 × 2 | 690.0 | 370.0 | 1.86× faster |
| fmin | 3 elements | 464.5 | 249.0 | 1.87× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,100.0 | 1.87× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 580.0 | 310.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,300.0 | 5,500.0 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,500.0 | 2,400.0 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,680.7 | 1,429.0 | 1.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,640.0 | 15,260.0 | 1.88× faster |
| fmax | 3 elements | 481.0 | 256.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D vector subtraction | pre-existing rows | 480.2 | 255.4 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,600.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| absolute | 1,024 elements | 741.1 | 391.7 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,900.0 | 12,100.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,200.0 | 11,200.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| Output reuse: cos | 8 × 3, float64 | 455.0 | 240.0 | 1.90× faster |
| diagonal | 1 × 3 | 741.5 | 391.0 | 1.90× faster |
| square | 3 elements | 432.0 | 227.5 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,700.0 | 3,000.0 | 1.90× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 760.0 | 400.0 | 1.90× faster |
| empty like | 3 elements | 333.5 | 175.5 | 1.90× faster |
| interp.periodic | 1,024 elements | 51,899.0 | 27,293.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 3,200.0 | 1.91× faster |
| abs | 1,024 elements | 740.4 | 388.2 | 1.91× faster |
| mod | 1,024 elements | 14,890.0 | 7,804.1 | 1.91× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,660.0 | 12,370.0 | 1.91× faster |
| remainder | 1,024 elements | 14,942.0 | 7,811.2 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,700.0 | 3,500.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,600.0 | 5,000.0 | 1.92× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,720.0 | 7,110.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 2,900.0 | 1.93× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,306.3 | 675.0 | 1.94× faster |
| greater | 1,024 elements | 713.8 | 368.7 | 1.94× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,639.4 | 846.1 | 1.94× faster |
| isscalar | 1,024 elements | 643.0 | 331.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,750.0 | 11,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,850.0 | 1.95× faster |
| multiply | 1,024 elements | 842.9 | 433.1 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 760.0 | 390.0 | 1.95× faster |
| Array method: min | 1,024 elements | 916.8 | 470.0 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 3,824.0 | 1,960.0 | 1.95× faster |
| greater equal | 1,024 elements | 721.4 | 369.1 | 1.95× faster |
| var | 3 elements | 9,790.5 | 5,008.5 | 1.95× faster |
| less | 1,024 elements | 721.1 | 368.4 | 1.96× faster |
| arcsinh | 3 elements | 463.0 | 236.5 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,400.0 | 1.96× faster |
| concatenate | 3 elements | 781.0 | 398.0 | 1.96× faster |
| fromiter | 3 elements | 656.0 | 334.0 | 1.96× faster |
| isscalar | 3 elements | 643.0 | 327.0 | 1.97× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,000.0 | 1.97× faster |
| nvarray | 1,024 elements | 328.7 | 166.8 | 1.97× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,400.0 | 10,850.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,300.0 | 3,700.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 3,800.0 | 1.97× faster |
| arcsin | 3 elements | 432.5 | 219.0 | 1.97× faster |
| Output reuse: abs | 512 × 3, float64 | 810.0 | 410.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,800.0 | 4,950.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 5,200.0 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,750.0 | 6,895.0 | 1.99× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,750.0 | 10,400.0 | 2.00× faster |
| equal | 1,024 elements | 740.0 | 370.4 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 2,000.0 | 1,000.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 900.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 350.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 760.0 | 380.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,650.0 | 11,800.0 | 2.00× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,550.0 | 10,250.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,700.0 | 11,300.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,950.0 | 11,400.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,600.0 | 11,700.0 | 2.02× faster |
| Array method: max | 1,024 elements | 975.1 | 480.6 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,200.0 | 2.03× faster |
| Array method: flatten | 3 elements | 276.5 | 135.7 | 2.04× faster |
| empty | 1,024 elements | 232.6 | 114.0 | 2.04× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 2,300.0 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 940.0 | 460.0 | 2.04× faster |
| exp | 3 elements | 420.0 | 205.5 | 2.04× faster |
| Arguments: take clip | 8 × 3, float64 | 1,250.0 | 610.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,800.0 | 3,800.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 3,600.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| arctan | 3 elements | 397.5 | 193.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,800.0 | 3,300.0 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,800.0 | 3,300.0 | 2.06× faster |
| Array method: copy | 3 elements | 273.6 | 132.5 | 2.06× faster |
| degrees | 3 elements | 386.8 | 187.0 | 2.07× faster |
| bitwise xor | 1,024 elements | 1,102.2 | 532.5 | 2.07× faster |
| log2 | 3 elements | 448.5 | 216.5 | 2.07× faster |
| Output reuse: stack | 512 × 3, float64 | 8,470.0 | 4,080.0 | 2.08× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,600.0 | 2.08× faster |
| rint | 3 elements | 411.5 | 198.0 | 2.08× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,620.0 | 2,700.0 | 2.08× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 500.0 | 240.0 | 2.08× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,800.0 | 2,300.0 | 2.09× faster |
| log1p | 3 elements | 443.5 | 212.5 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 3,400.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 3,300.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 3,300.0 | 2.09× faster |
| power | 1,024 elements | 17,959.0 | 8,586.3 | 2.09× faster |
| fmin.different | 3 elements | 430.0 | 205.5 | 2.09× faster |
| sinh | 3 elements | 439.5 | 210.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| integer multiply | 1,024 elements, int64 | 1,086.1 | 518.2 | 2.10× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,100.0 | 2.10× faster |
| pow | 1,024 elements | 18,032.0 | 8,587.6 | 2.10× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,145.0 | 13,880.0 | 2.10× faster |
| expm1 | 3 elements | 431.5 | 205.0 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,380.0 | 655.0 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,850.0 | 2.11× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 950.0 | 450.0 | 2.11× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,700.0 | 2,700.0 | 2.11× faster |
| Output reuse: rint | 8 × 3, float64 | 380.0 | 180.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 439.6 | 207.8 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 850.0 | 2.12× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,610.0 | 760.0 | 2.12× faster |
| logical xor | 3 elements | 431.7 | 203.4 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 2,400.0 | 2.12× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,445.0 | 1,150.0 | 2.13× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,105.0 | 1,460.0 | 2.13× faster |
| rad2deg | 3 elements | 376.9 | 177.2 | 2.13× faster |
| logical or | 3 elements | 434.3 | 203.8 | 2.13× faster |
| Output reuse: negative | 8 × 3, float64 | 405.0 | 190.0 | 2.13× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,620.0 | 760.0 | 2.13× faster |
| not equal | 1,024 elements | 727.2 | 340.9 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| log | 3 elements | 436.5 | 204.5 | 2.13× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,260.0 | 590.0 | 2.14× faster |
| bitwise and | 1,024 elements | 1,149.3 | 537.9 | 2.14× faster |
| normalize | 1,024 elements | 3,709.3 | 1,735.4 | 2.14× faster |
| operator.xor | 1,024 elements | 1,118.3 | 522.2 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,000.0 | 2,800.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 3,400.0 | 2.15× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 2,700.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,700.0 | 8,700.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| isnan | 1,024 elements | 1,019.0 | 473.0 | 2.15× faster |
| less equal | 1,024 elements | 730.6 | 339.1 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,900.0 | 2.16× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,151.5 | 533.4 | 2.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,500.0 | 2.16× faster |
| square | 1,024 elements | 835.5 | 386.5 | 2.16× faster |
| Output reuse: take | 8 × 3, float64 | 1,850.0 | 855.0 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 443.1 | 204.7 | 2.16× faster |
| argmax | 1,024 elements | 1,282.5 | 592.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 240.0 | 2.17× faster |
| Output reuse: positive | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| isfinite | 1,024 elements | 1,033.5 | 476.5 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,100.0 | 4,650.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| array | 3 elements | 396.5 | 182.5 | 2.17× faster |
| prod | 1,024 elements | 2,578.0 | 1,185.5 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: add | 512 × 3, float64 | 1,155.0 | 530.0 | 2.18× faster |
| Array protocol: pickle | 3 int64 elements | 6,159.9 | 2,825.4 | 2.18× faster |
| atleast 2d | 3 elements | 608.5 | 278.5 | 2.18× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| deg2rad | 3 elements | 392.9 | 179.5 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,700.0 | 9,000.0 | 2.19× faster |
| radians | 3 elements | 379.4 | 172.9 | 2.19× faster |
| Output reuse: ceil | 8 × 3, float64 | 395.0 | 180.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| in-place mod | 3 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer mod | 3 elements, int64 | 396.2 | 180.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,600.0 | 8,450.0 | 2.20× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,520.0 | 690.0 | 2.20× faster |
| atleast 2d | 1,024 elements | 612.5 | 278.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,400.0 | 8,800.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,650.0 | 1,200.0 | 2.21× faster |
| log10 | 3 elements | 452.0 | 204.0 | 2.22× faster |
| sqrt out | 8 elements | 410.0 | 185.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,100.0 | 3,200.0 | 2.22× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: invert | 8 × 3, int64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,630.0 | 730.0 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 3,000.0 | 2.23× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,600.0 | 11,900.0 | 2.24× faster |
| integer mod | 1,024 elements, int64 | 7,751.9 | 3,463.9 | 2.24× faster |
| arctan2 | 3 elements | 452.3 | 202.1 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.0 | 9,000.0 | 2.24× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,190.0 | 530.0 | 2.25× faster |
| integer remainder | 1,024 elements, int64 | 7,976.7 | 3,552.5 | 2.25× faster |
| signbit | 3 elements | 433.5 | 193.0 | 2.25× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,650.0 | 8,300.0 | 2.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 2,800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| empty like | 1,024 elements | 380.5 | 169.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,700.0 | 4,300.0 | 2.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 3,100.0 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,000.0 | 11,500.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 750.0 | 2.27× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,132.2 | 3,575.4 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 2,500.0 | 2.28× faster |
| left shift | 3 elements | 428.2 | 187.8 | 2.28× faster |
| Output reuse: equal | 512 × 3, float64 | 1,050.0 | 460.0 | 2.28× faster |
| integer pow | 3 elements, int64 | 421.2 | 184.4 | 2.28× faster |
| arange | 3 elements | 492.0 | 215.3 | 2.29× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 2,800.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,200.0 | 11,900.0 | 2.29× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 700.0 | 2.29× faster |
| integer greater | 1,024 elements, int64 | 807.5 | 353.0 | 2.29× faster |
| integer less | 1,024 elements, int64 | 807.3 | 352.7 | 2.29× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,580.0 | 690.0 | 2.29× faster |
| in-place mod | 1,024 elements | 9,400.0 | 4,100.0 | 2.29× faster |
| isfinite | 3 elements | 442.5 | 193.0 | 2.29× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| right shift | 3 elements | 435.5 | 189.8 | 2.29× faster |
| integer pow | 1,024 elements, int64 | 2,172.8 | 946.6 | 2.30× faster |
| cumprod | 1,024 elements | 4,985.5 | 2,171.9 | 2.30× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 620.0 | 270.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,750.0 | 8,600.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,150.0 | 500.0 | 2.30× faster |
| integer less equal | 1,024 elements, int64 | 816.6 | 354.8 | 2.30× faster |
| integer power | 3 elements, int64 | 421.8 | 183.1 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,800.0 | 4,250.0 | 2.31× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,200.0 | 520.0 | 2.31× faster |
| isinf | 3 elements | 445.5 | 193.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,500.0 | 11,450.0 | 2.31× faster |
| 3D vector component-wise division | pre-existing rows | 478.7 | 206.7 | 2.32× faster |
| integer greater equal | 1,024 elements, int64 | 822.3 | 355.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,000.0 | 11,200.0 | 2.32× faster |
| matmul | 1,024 elements | 1,063.3 | 457.7 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,250.0 | 11,700.0 | 2.33× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 850.0 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,250.0 | 4,400.0 | 2.33× faster |
| bitwise and | 3 elements | 416.9 | 178.8 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,900.0 | 11,500.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,650.0 | 8,400.0 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,650.0 | 2.34× faster |
| Output reuse: fabs | 8 × 3, float64 | 410.0 | 175.0 | 2.34× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,640.0 | 700.0 | 2.34× faster |
| integer greater | 3 elements, int64 | 425.7 | 181.6 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,100.0 | 2,600.0 | 2.35× faster |
| integer add | 3 elements, int64 | 419.1 | 178.5 | 2.35× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| integer equal | 3 elements, int64 | 430.4 | 182.7 | 2.36× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,650.0 | 700.0 | 2.36× faster |
| Output reuse: ptp | 512 × 3, float64 | 29,820.0 | 12,650.0 | 2.36× faster |
| Output reuse: floor | 8 × 3, float64 | 425.0 | 180.0 | 2.36× faster |
| bitwise xor | 3 elements | 421.3 | 178.0 | 2.37× faster |
| integer power | 1,024 elements, int64 | 2,196.9 | 927.9 | 2.37× faster |
| integer less equal | 3 elements, int64 | 423.5 | 178.8 | 2.37× faster |
| Output reuse: greater equal | 512 × 3, float64 | 1,020.0 | 430.0 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 476.6 | 200.9 | 2.37× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| around.decimals | 3 elements | 2,666.0 | 1,122.0 | 2.38× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,850.0 | 2.38× faster |
| squeeze | 1 × 16 × 64 | 377.0 | 158.0 | 2.39× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,530.0 | 640.0 | 2.39× faster |
| integer not equal | 3 elements, int64 | 426.7 | 178.4 | 2.39× faster |
| bitwise or | 3 elements | 425.1 | 177.3 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 750.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| integer subtract | 3 elements, int64 | 422.1 | 175.5 | 2.41× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| hypot | 3 elements | 432.7 | 179.4 | 2.41× faster |
| integer greater equal | 3 elements, int64 | 429.6 | 178.0 | 2.41× faster |
| integer multiply | 3 elements, int64 | 423.8 | 175.5 | 2.41× faster |
| integer less | 3 elements, int64 | 428.5 | 177.3 | 2.42× faster |
| dot | 1,024 elements | 853.6 | 352.7 | 2.42× faster |
| Array method: astype | 1,024 elements | 1,069.9 | 441.8 | 2.42× faster |
| Array method: astype | 3 elements | 368.8 | 152.2 | 2.42× faster |
| copy | 3 elements | 509.0 | 210.0 | 2.42× faster |
| integer remainder | 3 elements, int64 | 422.5 | 174.3 | 2.42× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| floor | 3 elements | 394.2 | 162.2 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| less | 3 elements | 438.8 | 179.7 | 2.44× faster |
| integer equal | 1,024 elements, int64 | 749.8 | 306.8 | 2.44× faster |
| less equal | 3 elements | 439.2 | 179.7 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| maximum | 3 elements | 441.0 | 180.2 | 2.45× faster |
| integer negative | 1,024 elements, int64 | 699.6 | 285.7 | 2.45× faster |
| concatenate | 1,024 elements | 1,506.5 | 615.0 | 2.45× faster |
| Output reuse: remainder | 8 × 3, float64 | 980.0 | 400.0 | 2.45× faster |
| minimum | 3 elements | 443.9 | 181.1 | 2.45× faster |
| ceil | 3 elements | 399.0 | 162.2 | 2.46× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,241.5 | 504.6 | 2.46× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,600.0 | 650.0 | 2.46× faster |
| logical and | 3 elements | 437.2 | 177.4 | 2.46× faster |
| Output reuse: greater | 512 × 3, float64 | 1,060.0 | 430.0 | 2.47× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,900.0 | 3,200.0 | 2.47× faster |
| greater | 3 elements | 441.5 | 178.8 | 2.47× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| not equal | 3 elements | 439.4 | 177.2 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,700.0 | 2,700.0 | 2.48× faster |
| operator.matmul | 1,024 elements | 1,051.5 | 422.5 | 2.49× faster |
| greater equal | 3 elements | 444.9 | 178.7 | 2.49× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,305.0 | 2,130.0 | 2.49× faster |
| column stack | 1,024 elements | 3,564.0 | 1,427.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 8,000.0 | 3,200.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| in-place right shift | 1,024 elements | 2,000.0 | 800.0 | 2.50× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 420.5 | 168.0 | 2.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,810.0 | 1,520.0 | 2.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,800.0 | 3,100.0 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,000.0 | 10,700.0 | 2.52× faster |
| equal | 3 elements | 448.5 | 177.6 | 2.53× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,440.0 | 570.0 | 2.53× faster |
| operator.divmod | 3 elements | 1,123.9 | 444.7 | 2.53× faster |
| interp.unordered | 1,024 elements | 38,552.5 | 15,225.5 | 2.53× faster |
| integer divmod | 3 elements, int64 | 1,099.7 | 432.0 | 2.55× faster |
| where(condition): 2d | 512 × 2 | 6,550.0 | 2,570.0 | 2.55× faster |
| integer operator.power | 1,024 elements, int64 | 2,303.7 | 903.0 | 2.55× faster |
| integer operator.less | 1,024 elements, int64 | 865.6 | 339.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,650.0 | 2,600.0 | 2.56× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,700.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,700.0 | 10,400.0 | 2.57× faster |
| integer not equal | 1,024 elements, int64 | 790.0 | 307.5 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| round.decimals | 3 elements | 2,735.0 | 1,059.0 | 2.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,800.0 | 2.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| operator.floordiv | 3 elements | 480.8 | 186.1 | 2.58× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,950.0 | 10,400.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| in-place power | 1,024 elements | 1,300.0 | 500.0 | 2.60× faster |
| arccos | 3 elements | 402.0 | 154.6 | 2.60× faster |
| transpose | 16 × 64 | 407.0 | 156.5 | 2.60× faster |
| bincount | 3 elements | 534.5 | 205.5 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,900.0 | 9,950.0 | 2.60× faster |
| Array method: flatten | 1,024 elements | 521.4 | 200.2 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 650.0 | 2.62× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 650.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,100.0 | 7,300.0 | 2.62× faster |
| shape | 3 elements | 240.0 | 91.5 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,150.0 | 10,350.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,900.0 | 7,200.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,600.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| signbit | 1,024 elements | 1,138.5 | 433.0 | 2.63× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,470.0 | 2,460.0 | 2.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 872.5 | 331.6 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,350.0 | 10,000.0 | 2.63× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,250.0 | 9,950.0 | 2.64× faster |
| squared length | 1,024 elements | 923.4 | 349.7 | 2.64× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,850.0 | 700.0 | 2.64× faster |
| Array method: copy | 1,024 elements | 518.8 | 196.3 | 2.64× faster |
| transpose | 1 × 3 | 419.0 | 158.5 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: amax | 512 × 3, float64 | 16,380.0 | 6,185.0 | 2.65× faster |
| integer operator.greater | 1,024 elements, int64 | 875.1 | 330.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,500.0 | 9,600.0 | 2.66× faster |
| shape | 1,024 elements | 242.0 | 91.0 | 2.66× faster |
| nonzero | 3 elements | 585.5 | 220.0 | 2.66× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 2,400.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: less equal | 512 × 3, float64 | 1,040.0 | 390.0 | 2.67× faster |
| sin | 3 elements | 382.6 | 143.4 | 2.67× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,950.0 | 2,600.0 | 2.67× faster |
| cumsum | 1,024 elements | 4,597.0 | 1,719.5 | 2.67× faster |
| tan | 3 elements | 391.8 | 146.3 | 2.68× faster |
| invert | 3 elements | 388.1 | 144.9 | 2.68× faster |
| bitwise not | 3 elements | 387.1 | 144.5 | 2.68× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| nanmin | 1,024 elements, finite/NaN | 3,348.0 | 1,246.5 | 2.69× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| Arguments: bincount weights | 8 elements | 700.0 | 260.0 | 2.69× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 260.0 | 2.69× faster |
| integer operator.negative | 1,024 elements, int64 | 702.6 | 260.8 | 2.69× faster |
| integer negative | 3 elements, int64 | 395.4 | 146.6 | 2.70× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,350.0 | 500.0 | 2.70× faster |
| count nonzero | 3 elements | 315.0 | 116.5 | 2.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 860.4 | 317.9 | 2.71× faster |
| inner | 1,024 elements | 1,113.0 | 411.0 | 2.71× faster |
| sign | 3 elements | 392.2 | 144.7 | 2.71× faster |
| Output reuse: less | 512 × 3, float64 | 1,030.0 | 380.0 | 2.71× faster |
| bitwise invert | 3 elements | 392.0 | 144.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| cos | 3 elements | 397.2 | 146.2 | 2.72× faster |
| result type | 1,024 elements | 219.2 | 80.6 | 2.72× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 980.0 | 360.0 | 2.72× faster |
| unravel index | 3 elements | 897.0 | 329.0 | 2.73× faster |
| integer positive | 3 elements, int64 | 389.4 | 142.7 | 2.73× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,100.0 | 5,900.0 | 2.73× faster |
| positive | 3 elements | 378.4 | 138.5 | 2.73× faster |
| logical not | 3 elements | 400.2 | 146.4 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,700.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| Arguments: interp period | 512 elements | 21,585.0 | 7,885.0 | 2.74× faster |
| integer absolute | 3 elements, int64 | 385.4 | 140.7 | 2.74× faster |
| result type | 3 elements | 218.7 | 79.7 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: hypot | 8 × 3, float64 | 770.0 | 280.0 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 483.5 | 175.6 | 2.75× faster |
| integer abs | 3 elements, int64 | 388.1 | 140.5 | 2.76× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,460.0 | 890.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| operator.right shift | 3 elements | 464.2 | 167.7 | 2.77× faster |
| in-place bitwise or | 1,024 elements | 1,800.0 | 650.0 | 2.77× faster |
| operator.left shift | 3 elements | 468.4 | 168.8 | 2.77× faster |
| nanmax | 1,024 elements, finite/NaN | 3,518.0 | 1,267.5 | 2.78× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,550.0 | 5,600.0 | 2.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,590.0 | 930.0 | 2.78× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 700.0 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,150.0 | 4,700.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,500.0 | 2.80× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 225.0 | 2.80× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,500.0 | 6,600.0 | 2.80× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,000.0 | 5,700.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,500.0 | 5,500.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,600.0 | 6,600.0 | 2.82× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,100.0 | 390.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,045.0 | 370.0 | 2.82× faster |
| Output reuse: subtract | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| Output reuse: amin | 512 × 3, float64 | 16,400.0 | 5,795.0 | 2.83× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| operator.xor | 3 elements | 468.9 | 165.4 | 2.83× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,880.0 | 1,720.0 | 2.84× faster |
| integer maximum | 3 elements, int64 | 433.3 | 152.7 | 2.84× faster |
| integer operator.power | 3 elements, int64 | 478.6 | 168.6 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 473.5 | 166.5 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,700.0 | 2,000.0 | 2.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.bitwise or | 3 elements, int64 | 491.4 | 171.9 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,800.0 | 2.86× faster |
| integer minimum | 3 elements, int64 | 437.0 | 152.7 | 2.86× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,450.0 | 1,900.0 | 2.87× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 230.0 | 2.87× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| Output reuse: round | 8 × 3, float64 | 1,070.0 | 370.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,900.0 | 2.89× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,406.2 | 485.7 | 2.90× faster |
| integer operator.less | 3 elements, int64 | 465.0 | 160.4 | 2.90× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,450.0 | 500.0 | 2.90× faster |
| integer operator.not equal | 3 elements, int64 | 457.8 | 157.7 | 2.90× faster |
| integer operator.add | 3 elements, int64 | 461.8 | 159.0 | 2.90× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,700.0 | 5,400.0 | 2.91× faster |
| integer operator.greater equal | 3 elements, int64 | 461.8 | 158.8 | 2.91× faster |
| integer operator.not equal | 1,024 elements, int64 | 826.3 | 284.0 | 2.91× faster |
| integer operator.greater | 3 elements, int64 | 460.2 | 158.1 | 2.91× faster |
| Output reuse: add | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 230.0 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: invert | 512 × 3, int64 | 1,170.0 | 400.0 | 2.92× faster |
| integer operator.equal | 3 elements, int64 | 456.9 | 155.6 | 2.94× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,470.0 | 500.0 | 2.94× faster |
| integer add | 1,024 elements, int64 | 1,092.3 | 371.5 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| integer operator.equal | 1,024 elements, int64 | 827.5 | 280.5 | 2.95× faster |
| integer operator.multiply | 3 elements, int64 | 467.6 | 158.4 | 2.95× faster |
| integer operator.subtract | 3 elements, int64 | 471.8 | 159.6 | 2.96× faster |
| abs | 3 elements | 400.3 | 135.4 | 2.96× faster |
| 2D vector absolute value | pre-existing rows | 394.0 | 133.2 | 2.96× faster |
| absolute | 3 elements | 400.7 | 135.4 | 2.96× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,750.0 | 1,600.0 | 2.97× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,800.0 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,600.0 | 3,900.0 | 2.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,800.0 | 4,300.0 | 2.98× faster |
| squared distance | 1,024 elements | 2,167.4 | 727.3 | 2.98× faster |
| sqrt | 3 elements | 379.7 | 127.4 | 2.98× faster |
| integer operator.less equal | 3 elements, int64 | 487.0 | 162.7 | 2.99× faster |
| random.rand | 1,024 elements | 7,241.0 | 2,416.0 | 3.00× faster |
| 3D vector absolute value | pre-existing rows | 396.4 | 132.2 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,500.0 | 500.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,100.0 | 700.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: less | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| isinf | 1,024 elements | 1,068.5 | 355.5 | 3.01× faster |
| Arguments: searchsorted right | 512 elements | 1,235.0 | 410.0 | 3.01× faster |
| argmin | 1,024 elements | 1,312.5 | 435.0 | 3.02× faster |
| Output reuse: maximum | 8 × 3, float64 | 665.0 | 220.0 | 3.02× faster |
| where | 1,024 elements | 2,135.2 | 704.8 | 3.03× faster |
| negative | 3 elements | 404.4 | 133.3 | 3.03× faster |
| integer subtract | 1,024 elements, int64 | 1,118.8 | 365.9 | 3.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,500.0 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 920.0 | 300.0 | 3.07× faster |
| around | 1,024 elements | 1,679.5 | 546.5 | 3.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,950.0 | 3.08× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,020.0 | 1,305.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,850.0 | 600.0 | 3.08× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| reshape | 1,024 elements | 777.5 | 251.5 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,950.0 | 1,600.0 | 3.09× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,700.0 | 3.12× faster |
| integer operator.invert | 3 elements, int64 | 411.0 | 131.4 | 3.13× faster |
| Output reuse: argmax | 8 × 3, float64 | 970.0 | 310.0 | 3.13× faster |
| reshape | 3 elements | 738.5 | 236.0 | 3.13× faster |
| Output reuse: copysign | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 4,100.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 40,450.0 | 12,850.0 | 3.15× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,600.0 | 4,000.0 | 3.15× faster |
| round | 1,024 elements | 1,582.0 | 501.4 | 3.16× faster |
| Arguments: index range | 512 × 3, float64 | 26,775.0 | 8,485.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,940.0 | 930.0 | 3.16× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| integer operator.negative | 3 elements, int64 | 409.5 | 129.3 | 3.17× faster |
| 3D vector unary plus | pre-existing rows | 413.8 | 130.6 | 3.17× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,520.0 | 1,100.0 | 3.20× faster |
| integer operator.positive | 3 elements, int64 | 413.6 | 129.1 | 3.20× faster |
| indices | 32 × 32 | 4,242.5 | 1,323.5 | 3.21× faster |
| 2D vector unary plus | pre-existing rows | 417.7 | 130.3 | 3.21× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 215.0 | 3.21× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,300.0 | 3.22× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| copy | 1,024 elements | 884.0 | 274.5 | 3.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,800.0 | 1,800.0 | 3.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,160.0 | 670.0 | 3.22× faster |
| Array method: prod | 3 elements | 703.5 | 217.5 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 4,100.0 | 3.24× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,840.0 | 3,030.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,300.0 | 400.0 | 3.25× faster |
| in-place floor divide | 3 elements | 1,300.0 | 400.0 | 3.25× faster |
| array equiv | 3 elements | 2,031.5 | 624.0 | 3.26× faster |
| integer divmod | 1,024 elements, int64 | 9,776.9 | 3,001.0 | 3.26× faster |
| Array method: all | 1,024 elements | 2,478.3 | 760.1 | 3.26× faster |
| divmod | 1,024 elements | 14,623.0 | 4,484.9 | 3.26× faster |
| operator.divmod | 1,024 elements | 9,141.3 | 2,798.5 | 3.27× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| linspace: dtype=float64 | 512 samples | 7,190.0 | 2,200.0 | 3.27× faster |
| bool | scalar 3 | 286.0 | 87.5 | 3.27× faster |
| take | 1,024 elements | 4,537.0 | 1,388.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,800.0 | 3,900.0 | 3.28× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| bool | scalar 1,024 | 287.5 | 87.5 | 3.29× faster |
| integer operator.absolute | 3 elements, int64 | 423.2 | 127.7 | 3.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| frombuffer.offset | 1,024 elements | 577.5 | 173.5 | 3.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 300.0 | 3.33× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,350.0 | 4,300.0 | 3.34× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,350.0 | 1,900.0 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 1,600.0 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,850.0 | 1,150.0 | 3.35× faster |
| frombuffer.offset | 3 elements | 576.0 | 172.0 | 3.35× faster |
| sort | 3 elements, non-monotonic | 991.5 | 296.0 | 3.35× faster |
| Output reuse: less equal | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| Output reuse: greater | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| Output reuse: greater equal | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| bincount | 1,024 elements | 1,773.0 | 529.0 | 3.35× faster |
| unique: return counts | 512 elements | 14,840.0 | 4,420.0 | 3.36× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,860.0 | 2,040.0 | 3.36× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,200.0 | 950.0 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 400.0 | 3.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 400.0 | 3.38× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,385.0 | 4,555.0 | 3.38× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,200.0 | 3,900.0 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 987.5 | 290.8 | 3.40× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| array equal | 3 elements | 1,589.0 | 467.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,700.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| eye | 32 × 32 | 1,657.5 | 483.5 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 970.0 | 282.9 | 3.43× faster |
| isclose | 1,024 elements | 19,642.5 | 5,717.0 | 3.44× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,450.0 | 4,200.0 | 3.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,500.0 | 4,200.0 | 3.45× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,140.0 | 330.0 | 3.45× faster |
| count nonzero | 1,024 elements | 1,059.5 | 306.5 | 3.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,800.0 | 3,700.0 | 3.46× faster |
| fliplr | 1,024 elements | 434.5 | 125.5 | 3.46× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,565.0 | 740.0 | 3.47× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,500.0 | 3.47× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,080.0 | 600.0 | 3.47× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,025.3 | 294.8 | 3.48× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,410.0 | 980.0 | 3.48× faster |
| Output reuse: clip | 8 × 3, float64 | 2,060.0 | 590.0 | 3.49× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,480.0 | 710.0 | 3.49× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 369.0 | 105.5 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,750.0 | 500.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| random.uniform | 1,024 elements | 9,328.5 | 2,658.0 | 3.51× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 985.9 | 280.9 | 3.51× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,400.0 | 4,100.0 | 3.51× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,230.0 | 350.0 | 3.51× faster |
| linspace: endpoint=False | 512 samples | 5,600.0 | 1,590.0 | 3.52× faster |
| divmod | 3 elements | 1,144.4 | 323.6 | 3.54× faster |
| array equal | 1,024 elements | 2,340.5 | 661.0 | 3.54× faster |
| Array method: max | 3 elements | 693.8 | 195.6 | 3.55× faster |
| fliplr | 3 elements | 435.0 | 122.5 | 3.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,240.0 | 630.0 | 3.56× faster |
| 2D vector negation | pre-existing rows | 421.7 | 118.6 | 3.56× faster |
| column stack | 3 elements | 2,315.0 | 651.0 | 3.56× faster |
| linspace: dtype=bool | 512 samples | 8,210.0 | 2,300.0 | 3.57× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,021.6 | 285.6 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 1,800.0 | 3.58× faster |
| random.rand | 3 elements | 672.0 | 187.5 | 3.58× faster |
| linspace: retstep=True | 512 samples | 6,600.0 | 1,840.0 | 3.59× faster |
| moveaxis | 1 × 3 | 2,479.0 | 690.0 | 3.59× faster |
| 3D vector negation | pre-existing rows | 427.5 | 118.9 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,520.0 | 700.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,850.0 | 1,900.0 | 3.61× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,252.4 | 347.3 | 3.61× faster |
| Array method: min | 3 elements | 734.0 | 203.5 | 3.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| array equiv | 1,024 elements | 2,826.5 | 780.0 | 3.62× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,250.0 | 2,000.0 | 3.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,450.0 | 400.0 | 3.62× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,970.0 | 1,920.0 | 3.63× faster |
| diag | 32 elements | 1,698.5 | 467.5 | 3.63× faster |
| Array method: sum | 1,024 elements | 982.8 | 270.5 | 3.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,021.9 | 281.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,015.7 | 278.9 | 3.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 33,155.0 | 9,103.9 | 3.64× faster |
| diag | 3 elements | 1,297.5 | 356.0 | 3.64× faster |
| flatnonzero | 3 elements | 1,101.5 | 302.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,150.0 | 3,600.0 | 3.65× faster |
| integer operator.add | 1,024 elements, int64 | 1,245.6 | 340.6 | 3.66× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,195.0 | 3,330.0 | 3.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 1,500.0 | 3.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,400.0 | 4,200.0 | 3.67× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 300.0 | 3.67× faster |
| linspace: dtype=int64 | 512 samples | 8,730.0 | 2,380.0 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,033.4 | 281.2 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| moveaxis | 16 × 64 | 2,507.0 | 679.0 | 3.69× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,046.3 | 282.9 | 3.70× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 740.0 | 200.0 | 3.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,550.0 | 4,200.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 3,400.0 | 3.71× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,560.0 | 690.0 | 3.71× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,040.8 | 280.5 | 3.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| Output reuse: sum | 512 × 3, float64 | 7,730.0 | 2,080.0 | 3.72× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,250.0 | 4,100.0 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,030.1 | 276.5 | 3.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,425.0 | 1,185.0 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,200.0 | 3,800.0 | 3.74× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,055.7 | 282.2 | 3.74× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Array protocol: iter | 1,024 int64 elements | 33,303.0 | 8,869.6 | 3.75× faster |
| Arguments: take clip | 512 × 3, float64 | 6,395.0 | 1,700.0 | 3.76× faster |
| distance | 1,024 elements | 2,904.5 | 771.6 | 3.76× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,072.8 | 284.9 | 3.77× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,850.0 | 3,400.0 | 3.78× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,740.0 | 460.0 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| diff | 3 elements | 2,224.5 | 587.5 | 3.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,560.0 | 940.0 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,086.8 | 286.7 | 3.79× faster |
| vstack | 1,024 elements | 3,603.0 | 950.0 | 3.79× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,610.0 | 950.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,850.0 | 750.0 | 3.80× faster |
| Output reuse: right shift | 8 × 3, int64 | 760.0 | 200.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,000.0 | 3,400.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,150.0 | 3,700.0 | 3.82× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 994.8 | 260.0 | 3.83× faster |
| Array method: any | 3 elements | 1,399.0 | 365.0 | 3.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,550.0 | 1,700.0 | 3.85× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| int64 | scalar 1,024 | 330.0 | 85.5 | 3.86× faster |
| int64 | scalar 3 | 326.5 | 84.5 | 3.86× faster |
| trace | 32 × 32 | 1,253.0 | 324.0 | 3.87× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,700.0 | 3,800.0 | 3.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,500.0 | 4,000.0 | 3.88× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,525.0 | 1,680.0 | 3.88× faster |
| vstack | 3 elements | 2,553.5 | 657.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.0 | 1,700.0 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,039.0 | 265.6 | 3.91× faster |
| allclose | 1,024 elements | 22,071.0 | 5,636.0 | 3.92× faster |
| Arguments: index range | 8 × 3, float64 | 2,390.0 | 610.0 | 3.92× faster |
| ptp | 1,024 elements | 3,195.0 | 813.5 | 3.93× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,850.0 | 470.0 | 3.94× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,200.0 | 3.94× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,490.0 | 1,140.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| intp | scalar 1,024 | 335.0 | 85.0 | 3.94× faster |
| intp | scalar 3 | 334.0 | 84.5 | 3.95× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,985.0 | 1,260.0 | 3.96× faster |
| eye | 2 × 2 | 1,450.5 | 366.5 | 3.96× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,930.0 | 740.0 | 3.96× faster |
| 2D vector subtraction | existing row, tuple as left operand | 766.7 | 193.1 | 3.97× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,300.0 | 3,600.0 | 3.97× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,300.0 | 5,100.0 | 3.98× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,500.0 | 5,150.0 | 3.98× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 5,400.0 | 3.98× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,150.0 | 3,300.0 | 3.98× faster |
| Output reuse: take | 512 × 3, float64 | 5,790.0 | 1,450.0 | 3.99× faster |
| Array protocol: iter | 3 int64 elements | 615.4 | 154.1 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,800.0 | 700.0 | 4.00× faster |
| unique: return index | 512 elements | 16,915.0 | 4,225.0 | 4.00× faster |
| amin | 1,024 elements | 1,713.2 | 427.4 | 4.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 784.5 | 195.7 | 4.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,250.0 | 5,300.0 | 4.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 769.9 | 192.0 | 4.01× faster |
| Output reuse: var | 512 × 3, float64 | 27,450.0 | 6,830.0 | 4.02× faster |
| 2D vector addition | existing row, tuple as left operand | 768.5 | 191.2 | 4.02× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,300.0 | 820.0 | 4.02× faster |
| positive | 1,024 elements | 820.7 | 203.5 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,000.0 | 3,700.0 | 4.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 3D vector subtraction | existing row, tuple as right operand | 816.1 | 200.9 | 4.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 882.4 | 217.2 | 4.06× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,565.0 | 385.0 | 4.06× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,930.0 | 720.0 | 4.07× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,710.0 | 420.0 | 4.07× faster |
| 2D vector addition | existing row, tuple as right operand | 775.3 | 190.3 | 4.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 5,200.0 | 4.08× faster |
| 3D vector subtraction | existing row, tuple as left operand | 802.7 | 196.6 | 4.08× faster |
| amax | 1,024 elements | 1,705.2 | 416.8 | 4.09× faster |
| isnan | 3 elements | 776.0 | 189.5 | 4.09× faster |
| trace | 1 × 3 | 1,195.5 | 291.5 | 4.10× faster |
| 3D vector addition | existing row, tuple as right operand | 809.6 | 197.3 | 4.10× faster |
| Output reuse: left shift | 8 × 3, int64 | 780.0 | 190.0 | 4.11× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,730.0 | 1,150.0 | 4.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 813.8 | 197.5 | 4.12× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,950.0 | 1,200.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 3,100.0 | 750.0 | 4.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,300.0 | 3,700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,300.0 | 3,700.0 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as right operand | 808.7 | 195.5 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| clip | 1,024 elements | 2,880.6 | 693.7 | 4.15× faster |
| isneginf | 1,024 elements | 2,711.5 | 652.5 | 4.16× faster |
| ravel multi index | 3 elements | 1,100.5 | 264.5 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 1,150.0 | 4.17× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,300.0 | 5,100.0 | 4.18× faster |
| stack | 1,024 elements | 3,366.1 | 804.2 | 4.19× faster |
| diff | 1,024 elements | 3,022.5 | 722.0 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,200.0 | 1,700.0 | 4.24× faster |
| ix  | 1,024 elements | 2,155.3 | 507.9 | 4.24× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 600.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| in-place left shift | 1,024 elements | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,950.0 | 6,100.0 | 4.25× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,400.0 | 5,500.0 | 4.25× faster |
| rollaxis | 1 × 3 | 793.0 | 186.0 | 4.26× faster |
| identity | 2 × 2 | 1,734.0 | 406.5 | 4.27× faster |
| cross | 1,024 × 3 | 26,339.5 | 6,166.1 | 4.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,400.0 | 3,600.0 | 4.28× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,150.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: searchsorted right | 8 elements | 1,160.0 | 270.0 | 4.30× faster |
| 3D vector addition | existing row, tuple as left operand | 834.5 | 193.8 | 4.31× faster |
| meshgrid | two 32-element vectors | 13,978.0 | 3,246.0 | 4.31× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,370.0 | 550.0 | 4.31× faster |
| rollaxis | 16 × 64 | 808.0 | 187.5 | 4.31× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,370.0 | 1,710.0 | 4.31× faster |
| take | 3 elements | 1,084.5 | 251.5 | 4.31× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,380.0 | 320.0 | 4.31× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,340.0 | 310.0 | 4.32× faster |
| identity | 32 × 32 | 2,276.5 | 526.5 | 4.32× faster |
| broadcast arrays | 1,024 elements | 1,478.0 | 341.5 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,000.0 | 3,000.0 | 4.33× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,400.0 | 5,400.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,815.0 | 880.0 | 4.34× faster |
| interp.unordered | 3 elements | 967.5 | 223.0 | 4.34× faster |
| Output reuse: stack | 8 × 3, float64 | 2,865.0 | 660.0 | 4.34× faster |
| right shift | 1,024 elements | 1,934.0 | 444.2 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| broadcast arrays | 3 elements | 1,483.0 | 339.5 | 4.37× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,000.0 | 1,600.0 | 4.38× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 789.2 | 180.1 | 4.38× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,360.0 | 310.0 | 4.39× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| ix  | 3 elements | 2,185.8 | 496.6 | 4.40× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,850.0 | 2,900.0 | 4.43× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,150.0 | 4.43× faster |
| Output reuse: std | 512 × 3, float64 | 28,600.0 | 6,445.0 | 4.44× faster |
| Array protocol: contains | 1,024 int64 elements | 2,439.4 | 549.3 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 802.5 | 180.4 | 4.45× faster |
| integer positive | 1,024 elements, int64 | 929.9 | 208.8 | 4.45× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 832.8 | 186.7 | 4.46× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,150.0 | 1,600.0 | 4.47× faster |
| integer true divide | 3 elements, int64 | 982.6 | 219.8 | 4.47× faster |
| integer divide | 3 elements, int64 | 985.6 | 220.2 | 4.48× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,350.0 | 525.0 | 4.48× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,480.0 | 330.0 | 4.48× faster |
| rad2deg | 1,024 elements | 2,017.6 | 449.5 | 4.49× faster |
| degrees | 1,024 elements | 2,070.0 | 461.1 | 4.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,900.0 | 2,200.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 400.0 | 4.50× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 793.6 | 175.4 | 4.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 835.3 | 184.3 | 4.53× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,350.0 | 1,400.0 | 4.54× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,050.0 | 5,300.0 | 4.54× faster |
| expand dims | 1,024 elements | 1,513.5 | 333.5 | 4.54× faster |
| Arguments: var correction | 512 × 3, float64 | 27,240.0 | 5,995.0 | 4.54× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,820.0 | 400.0 | 4.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 900.0 | 4.56× faster |
| integer operator.positive | 1,024 elements, int64 | 915.5 | 200.9 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,750.0 | 600.0 | 4.58× faster |
| expand dims | 3 elements | 1,506.5 | 328.5 | 4.59× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,810.0 | 610.0 | 4.61× faster |
| Output reuse: radians | 512 × 3, float64 | 2,585.0 | 560.0 | 4.62× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,455.0 | 1,615.0 | 4.62× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 5,600.0 | 4.62× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,855.0 | 400.0 | 4.64× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,410.0 | 1,590.0 | 4.66× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,450.0 | 4,600.0 | 4.66× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| full like | 3 elements | 1,219.0 | 260.0 | 4.69× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,250.0 | 690.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,300.0 | 700.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,800.0 | 800.0 | 4.75× faster |
| full | 3 elements | 944.0 | 198.5 | 4.76× faster |
| Arguments: std correction | 512 × 3, float64 | 28,305.0 | 5,935.0 | 4.77× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 650.0 | 4.77× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,565.0 | 6,180.0 | 4.78× faster |
| determinant | 32 × 32 | 11,137.0 | 2,318.8 | 4.80× faster |
| all | 1,024 elements | 3,751.4 | 780.6 | 4.81× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 550.0 | 4.82× faster |
| broadcast shapes | 3 elements | 1,382.5 | 286.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,450.0 | 300.0 | 4.83× faster |
| isposinf | 1,024 elements | 3,315.5 | 685.0 | 4.84× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,390.0 | 700.0 | 4.84× faster |
| interp | 3 elements | 1,053.5 | 217.5 | 4.84× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,800.0 | 4,500.0 | 4.84× faster |
| broadcast shapes | 1,024 elements | 1,434.5 | 296.0 | 4.85× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,210.0 | 1,900.0 | 4.85× faster |
| where | 3 elements | 945.0 | 194.9 | 4.85× faster |
| left shift | 1,024 elements | 1,637.9 | 337.1 | 4.86× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,575.0 | 6,270.0 | 4.88× faster |
| operator.right shift | 1,024 elements | 2,052.8 | 419.4 | 4.89× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,200.0 | 650.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| searchsorted | 1,024 elements | 15,757.0 | 3,188.0 | 4.94× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,080.0 | 420.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,450.0 | 1,300.0 | 4.96× faster |
| vecdot | 3 elements | 861.0 | 173.5 | 4.96× faster |
| linalg.det | 32 × 32 | 11,445.5 | 2,305.8 | 4.96× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.0 | 310.0 | 4.97× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,900.0 | 4,400.0 | 4.98× faster |
| full | 1,024 elements | 1,232.0 | 246.5 | 5.00× faster |
| flatnonzero | 1,024 elements | 5,089.0 | 1,018.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,400.0 | 5.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,550.0 | 710.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,500.0 | 700.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,100.0 | 420.0 | 5.00× faster |
| full like | 1,024 elements | 1,545.5 | 307.0 | 5.03× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,370.0 | 1,860.0 | 5.04× faster |
| nonzero | 1,024 elements | 4,694.5 | 930.5 | 5.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,100.0 | 2,200.0 | 5.05× faster |
| matmul | 3 elements | 927.5 | 182.9 | 5.07× faster |
| outer | 1,024 elements | 17,166.5 | 3,380.5 | 5.08× faster |
| stack | 3 elements | 2,596.1 | 511.1 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,110.0 | 2,180.0 | 5.10× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 2,600.0 | 5.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| broadcast to | 1,024 elements | 2,428.0 | 472.0 | 5.14× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 4,600.0 | 5.15× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,405.0 | 660.0 | 5.16× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,590.0 | 5,725.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,700.0 | 1,100.0 | 5.18× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,150.0 | 800.0 | 5.19× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,480.0 | 670.0 | 5.19× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| broadcast to | 3 elements | 2,465.5 | 472.5 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,300.0 | 5.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,050.0 | 200.0 | 5.25× faster |
| integer operator.true divide | 3 elements, int64 | 1,038.7 | 197.4 | 5.26× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,700.0 | 700.0 | 5.29× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,870.0 | 5,820.0 | 5.30× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 2,300.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,300.0 | 5.31× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| operator.left shift | 1,024 elements | 1,678.2 | 314.5 | 5.34× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,530.0 | 660.0 | 5.35× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,070.0 | 1,695.0 | 5.35× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,400.0 | 5.38× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 800.0 | 5.38× faster |
| fabs | 1,024 elements | 2,708.0 | 503.5 | 5.38× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 3,900.0 | 5.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,000.0 | 2,600.0 | 5.38× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,600.0 | 4,000.0 | 5.40× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,110.0 | 390.0 | 5.41× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 1,200.0 | 5.42× faster |
| hstack | 1,024 elements | 2,418.0 | 444.8 | 5.44× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,250.0 | 5.44× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 2,700.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,550.0 | 1,200.0 | 5.46× faster |
| Array protocol: repr | 1,024 int64 elements | 33,979.0 | 6,224.7 | 5.46× faster |
| argmax | 3 elements | 1,007.0 | 183.5 | 5.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,000.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,000.0 | 5.50× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise and | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,605.0 | 1,380.0 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,050.0 | 4,000.0 | 5.51× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 3,900.0 | 5.54× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 2,500.0 | 5.56× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,615.0 | 470.0 | 5.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,960.0 | 530.0 | 5.58× faster |
| Output reuse: mean | 512 × 3, float64 | 11,010.0 | 1,970.0 | 5.59× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 1,250.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,400.0 | 4,000.0 | 5.60× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,600.0 | 2,600.0 | 5.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.0 | 780.0 | 5.62× faster |
| integer operator.matmul | 3 elements, int64 | 906.2 | 160.4 | 5.65× faster |
| repeat | 3 elements | 1,134.0 | 200.5 | 5.66× faster |
| searchsorted | 3 elements | 1,128.5 | 199.5 | 5.66× faster |
| interp | 1,024 elements | 7,928.0 | 1,392.0 | 5.70× faster |
| Array method: mean | 1,024 elements | 2,847.5 | 499.5 | 5.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,565.0 | 800.0 | 5.71× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,560.0 | 795.0 | 5.74× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| Output reuse: divmod | 512 × 3, float64 | 20,940.0 | 3,630.0 | 5.77× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 450.0 | 5.78× faster |
| 2D vector cross product | pre-existing rows | 483.3 | 83.6 | 5.78× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 950.0 | 5.79× faster |
| Array method: sum | 3 elements | 636.8 | 109.8 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| argmin | 3 elements | 1,118.5 | 191.5 | 5.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,750.0 | 5.85× faster |
| repeat | 1,024 elements | 6,854.5 | 1,169.5 | 5.86× faster |
| argsort | 3 elements, non-monotonic | 1,267.0 | 216.0 | 5.87× faster |
| Arguments: unique equal nan | 512 elements | 14,710.0 | 2,500.0 | 5.88× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,530.0 | 260.0 | 5.88× faster |
| std | 1,024 elements | 12,601.5 | 2,131.0 | 5.91× faster |
| random.randint | 1,024 elements | 12,515.0 | 2,107.0 | 5.94× faster |
| array split | 1,024 elements | 7,094.0 | 1,187.5 | 5.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,260.0 | 710.0 | 6.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,455.0 | 3,070.0 | 6.01× faster |
| sum | 1,024 elements | 1,762.4 | 291.6 | 6.04× faster |
| around | 3 elements | 1,154.0 | 190.5 | 6.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 2,700.0 | 6.07× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,810.0 | 12,100.0 | 6.10× faster |
| zeros like: dtype=int | 8 elements | 1,160.0 | 190.0 | 6.11× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,450.5 | 4,168.0 | 6.11× faster |
| zeros like: dtype=bool | 8 elements | 1,230.0 | 200.0 | 6.15× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,900.0 | 2,900.0 | 6.17× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,805.0 | 1,100.0 | 6.19× faster |
| array | 1,024 elements | 35,811.0 | 5,750.5 | 6.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,710.0 | 11,970.0 | 6.24× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,930.0 | 10,715.0 | 6.25× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,109.5 | 3,366.0 | 6.27× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 2,900.0 | 6.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,300.0 | 1,800.0 | 6.28× faster |
| zeros like: dtype=bool | 512 elements | 1,320.0 | 210.0 | 6.29× faster |
| ravel multi index | 1,024 elements | 6,245.5 | 990.0 | 6.31× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,195.0 | 2,880.0 | 6.32× faster |
| split | 1,024 elements | 7,927.5 | 1,253.0 | 6.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 900.0 | 6.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,000.0 | 3,000.0 | 6.33× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,600.0 | 1,040.0 | 6.35× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 190.0 | 6.37× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,700.0 | 6.41× faster |
| Output reuse: amax | 8 × 3, float64 | 2,125.0 | 330.0 | 6.44× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,220.0 | 500.0 | 6.44× faster |
| radians | 1,024 elements | 1,988.5 | 308.2 | 6.45× faster |
| Output reuse: amin | 8 × 3, float64 | 2,130.0 | 330.0 | 6.45× faster |
| meshgrid | two 3-element vectors | 12,811.0 | 1,979.0 | 6.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,800.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| deg2rad | 1,024 elements | 2,118.6 | 325.5 | 6.51× faster |
| split | 3 elements | 7,108.0 | 1,082.5 | 6.57× faster |
| zeros like: dtype=int | 512 elements | 1,380.0 | 210.0 | 6.57× faster |
| Array method: all | 3 elements | 1,324.5 | 200.9 | 6.59× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,810.0 | 1,030.0 | 6.61× faster |
| Output reuse: prod | 512 × 3, float64 | 6,880.0 | 1,040.0 | 6.62× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 19,900.0 | 3,000.0 | 6.63× faster |
| operator.matmul | 3 elements | 917.5 | 138.0 | 6.65× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 18,800.0 | 2,800.0 | 6.71× faster |
| array split | 3 elements | 6,388.0 | 950.0 | 6.72× faster |
| Array method: any | 1,024 elements | 2,647.0 | 393.5 | 6.73× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,410.0 | 2,710.0 | 6.79× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,450.0 | 800.0 | 6.81× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,270.0 | 480.0 | 6.81× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,700.0 | 6.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 70,355.0 | 10,285.0 | 6.84× faster |
| zeros like: dtype=float | 512 elements | 1,510.0 | 220.0 | 6.86× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,800.0 | 260.0 | 6.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 27,700.0 | 4,000.0 | 6.92× faster |
| argwhere | 1,024 elements | 7,501.4 | 1,081.8 | 6.93× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 22,950.0 | 3,300.0 | 6.95× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| ones | 1,024 elements | 1,309.0 | 184.6 | 7.09× faster |
| ones like | 3 elements | 1,436.5 | 202.5 | 7.09× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,940.0 | 695.0 | 7.11× faster |
| Output reuse: nansum | 512 × 3, float64 | 13,105.0 | 1,840.0 | 7.12× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 400.0 | 7.12× faster |
| prod | 3 elements | 1,372.5 | 191.5 | 7.17× faster |
| nansum | 1,024 elements, finite/NaN | 10,587.0 | 1,471.0 | 7.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 400.0 | 7.25× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,500.0 | 2,000.0 | 7.25× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,485.0 | 480.0 | 7.26× faster |
| Output reuse: sum | 8 × 3, float64 | 1,900.0 | 260.0 | 7.31× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,635.0 | 4,720.0 | 7.34× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,900.0 | 530.0 | 7.36× faster |
| cos | 1,024 elements | 4,298.3 | 582.6 | 7.38× faster |
| sin | 1,024 elements | 4,170.3 | 564.2 | 7.39× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,455.0 | 870.0 | 7.42× faster |
| Array method: mean | 3 elements | 2,538.0 | 342.0 | 7.42× faster |
| Arguments: unique options | 512 elements | 34,530.0 | 4,620.0 | 7.47× faster |
| ones like | 1,024 elements | 1,783.0 | 238.0 | 7.49× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,625.0 | 350.0 | 7.50× faster |
| unique with inverse indices | 512 elements, int64, reversed | 30,200.0 | 4,000.0 | 7.55× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 23,700.0 | 3,100.0 | 7.65× faster |
| zeros like | 1,024 elements | 1,378.4 | 179.6 | 7.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,600.0 | 3,200.0 | 7.69× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,800.0 | 1,900.0 | 7.79× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 550.0 | 7.82× faster |
| random.uniform | 3 elements | 2,070.0 | 263.5 | 7.86× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,130.0 | 650.0 | 7.89× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,300.0 | 3,200.0 | 7.91× faster |
| inner | 3 elements | 1,002.5 | 126.5 | 7.92× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,640.0 | 960.0 | 7.96× faster |
| Output reuse: prod | 8 × 3, float64 | 1,990.0 | 250.0 | 7.96× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,670.0 | 460.0 | 7.98× faster |
| round | 3 elements | 1,106.9 | 138.7 | 7.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,800.0 | 600.0 | 8.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,800.0 | 600.0 | 8.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,840.0 | 230.0 | 8.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,850.0 | 230.0 | 8.04× faster |
| cumsum | 3 elements | 1,598.5 | 198.0 | 8.07× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 56,215.0 | 6,930.0 | 8.11× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,680.0 | 6,950.0 | 8.16× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,410.0 | 170.0 | 8.29× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,900.0 | 590.0 | 8.31× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,650.0 | 7,170.0 | 8.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,660.0 | 7,350.0 | 8.39× faster |
| isneginf | 3 elements | 1,539.5 | 183.0 | 8.41× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,085.0 | 600.0 | 8.47× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,050.0 | 590.0 | 8.56× faster |
| diagflat | 32 elements | 5,064.5 | 590.5 | 8.58× faster |
| Output reuse: all | 8 × 3, float64 | 2,060.0 | 240.0 | 8.58× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,720.0 | 6,950.0 | 8.59× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,730.0 | 200.0 | 8.65× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,255.0 | 260.0 | 8.67× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,470.0 | 400.0 | 8.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,855.0 | 6,950.0 | 8.76× faster |
| Arguments: interp period | 8 elements | 11,325.0 | 1,290.0 | 8.78× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,110.0 | 240.0 | 8.79× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,825.0 | 6,900.0 | 8.82× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 300.0 | 8.83× faster |
| indices | 2 × 2 | 3,041.5 | 344.0 | 8.84× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 350.0 | 8.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,860.0 | 210.0 | 8.86× faster |
| clip | 3 elements | 2,109.6 | 238.1 | 8.86× faster |
| any | 3 elements | 2,188.0 | 245.0 | 8.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| ptp | 3 elements | 2,417.5 | 268.0 | 9.02× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,700.0 | 630.0 | 9.05× faster |
| zeros like | 3 elements | 1,128.5 | 124.5 | 9.06× faster |
| mean | 1,024 elements | 3,531.0 | 389.0 | 9.08× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,840.0 | 6,580.0 | 9.09× faster |
| outer | 3 elements | 2,433.5 | 267.5 | 9.10× faster |
| ones | 3 elements | 1,055.4 | 115.9 | 9.11× faster |
| linspace | 1,024 elements | 6,574.8 | 719.3 | 9.14× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 320,710.0 | 35,035.0 | 9.15× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,650.0 | 180.0 | 9.17× faster |
| hstack | 3 elements | 1,763.1 | 191.9 | 9.19× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,860.0 | 420.0 | 9.19× faster |
| dot | 3 elements | 747.7 | 81.2 | 9.21× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,620.0 | 610.0 | 9.21× faster |
| 3D vector dot product | pre-existing rows | 752.4 | 81.3 | 9.25× faster |
| 2D vector dot product | pre-existing rows | 756.0 | 81.1 | 9.32× faster |
| unique: return index | 8 elements | 5,910.0 | 620.0 | 9.53× faster |
| Output reuse: any | 8 × 3, float64 | 2,210.0 | 230.0 | 9.61× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| interp.periodic | 3 elements | 12,127.0 | 1,249.0 | 9.71× faster |
| diagflat | 3 elements | 4,579.5 | 467.0 | 9.81× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,750.0 | 2,500.0 | 9.90× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,790.0 | 180.0 | 9.94× faster |
| tile | 1,024 elements | 3,539.5 | 355.0 | 9.97× faster |
| linspace: dtype=int64 | 8 samples | 7,195.0 | 720.0 | 9.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| amax | 3 elements | 1,460.4 | 143.8 | 10.16× faster |
| tan | 1,024 elements | 6,140.7 | 596.0 | 10.30× faster |
| amin | 3 elements | 1,386.4 | 134.3 | 10.32× faster |
| cumprod | 3 elements | 1,461.2 | 141.4 | 10.33× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,280.0 | 220.0 | 10.36× faster |
| unique: axis=0, return counts | 512 × 2 | 233,825.0 | 22,290.0 | 10.49× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,090.0 | 2,010.0 | 10.49× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,800.0 | 550.0 | 10.55× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,220.0 | 210.0 | 10.57× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,385.0 | 2,020.0 | 10.59× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,120.0 | 2,080.0 | 10.63× faster |
| sum | 3 elements | 1,386.7 | 129.9 | 10.68× faster |
| arccos | 1,024 elements | 6,692.3 | 626.9 | 10.68× faster |
| linspace: dtype=float64 | 8 samples | 6,220.0 | 580.0 | 10.72× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,810.0 | 530.0 | 10.96× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,740.0 | 610.0 | 11.05× faster |
| isposinf | 3 elements | 2,025.0 | 181.5 | 11.16× faster |
| unique: axis=0, return index | 512 × 2 | 245,435.0 | 21,870.0 | 11.22× faster |
| Output reuse: all | 512 × 3, float64 | 10,155.0 | 885.0 | 11.47× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 51,700.0 | 4,500.0 | 11.49× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 51,000.0 | 4,400.0 | 11.59× faster |
| squared length | 3 elements | 848.1 | 72.5 | 11.70× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,570.0 | 390.0 | 11.72× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 270,200.0 | 23,040.0 | 11.73× faster |
| unique with inverse indices | 512 elements, float64, reversed | 30,500.0 | 2,600.0 | 11.73× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,610.0 | 390.0 | 11.82× faster |
| linspace: dtype=bool | 8 samples | 6,745.0 | 570.0 | 11.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,320.0 | 280.0 | 11.86× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,260.0 | 270.0 | 12.07× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,900.0 | 1,150.0 | 12.09× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,125.0 | 1,490.0 | 12.16× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,780.0 | 220.0 | 12.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,700.0 | 1,400.0 | 12.64× faster |
| nansum | 3 elements, finite/NaN | 4,630.0 | 365.5 | 12.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,100.0 | 1,100.0 | 12.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,150.0 | 1,100.0 | 12.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,150.0 | 1,100.0 | 12.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 400.0 | 13.00× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,900.0 | 1,300.0 | 13.00× faster |
| linspace: endpoint=False | 8 samples | 5,000.0 | 380.0 | 13.16× faster |
| mean | 3 elements | 2,904.0 | 219.5 | 13.23× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,430.0 | 560.0 | 13.27× faster |
| 3D vector squared length | pre-existing rows | 948.3 | 70.6 | 13.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,200.0 | 1,100.0 | 13.82× faster |
| unravel index | 1,024 elements | 15,293.5 | 1,105.0 | 13.84× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,550.0 | 400.0 | 13.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,300.0 | 1,100.0 | 13.91× faster |
| linspace: retstep=True | 8 samples | 5,680.0 | 405.0 | 14.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,050.0 | 1,000.0 | 14.05× faster |
| 3D vector squared distance | pre-existing rows | 1,434.5 | 101.9 | 14.08× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,000.0 | 1,200.0 | 14.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,600.0 | 1,100.0 | 14.18× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,035.0 | 210.0 | 14.45× faster |
| tile | 3 elements | 2,912.0 | 200.0 | 14.56× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,790.0 | 260.0 | 14.58× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,150.0 | 1,150.0 | 14.91× faster |
| random.seed | seed value | 1,433.0 | 96.0 | 14.93× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,245.0 | 4,010.0 | 15.02× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,015.0 | 3,970.0 | 15.12× faster |
| 3D vector distance | pre-existing rows | 2,184.6 | 143.5 | 15.22× faster |
| 2D vector distance | pre-existing rows | 2,154.4 | 139.1 | 15.49× faster |
| any | 1,024 elements | 3,832.0 | 246.5 | 15.55× faster |
| roll | 1,024 elements | 9,552.0 | 614.0 | 15.56× faster |
| distance | 3 elements | 2,189.2 | 139.6 | 15.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,120.0 | 3,840.0 | 15.92× faster |
| 3D vector length (norm) | pre-existing rows | 1,477.6 | 92.7 | 15.94× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,950.0 | 3,810.0 | 16.00× faster |
| 2D vector length (norm) | pre-existing rows | 1,467.4 | 91.2 | 16.09× faster |
| linalg.norm | 3 elements | 1,470.0 | 90.7 | 16.21× faster |
| squared distance | 3 elements | 1,465.1 | 89.3 | 16.41× faster |
| Output reuse: mean | 8 × 3, float64 | 4,445.0 | 270.0 | 16.46× faster |
| determinant | 3 × 3 | 3,029.0 | 182.6 | 16.59× faster |
| argwhere | 3 elements | 2,505.4 | 150.4 | 16.66× faster |
| random.randint | 3 elements | 4,909.5 | 293.5 | 16.73× faster |
| all | 3 elements | 2,241.8 | 132.0 | 16.98× faster |
| 2D vector squared distance | pre-existing rows | 1,457.6 | 84.7 | 17.21× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,245.0 | 1,000.0 | 17.25× faster |
| linalg.det | 3 × 3 | 3,126.5 | 180.8 | 17.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,100.0 | 800.0 | 17.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,200.0 | 800.0 | 17.75× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,250.0 | 800.0 | 17.81× faster |
| nanmax | 3 elements, finite/NaN | 2,963.0 | 165.5 | 17.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,350.0 | 800.0 | 17.94× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,800.0 | 210.0 | 18.10× faster |
| Output reuse: var | 8 × 3, float64 | 10,370.0 | 570.0 | 18.19× faster |
| Output reuse: any | 512 × 3, float64 | 8,380.0 | 460.0 | 18.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| normalize | 3 elements | 2,432.9 | 129.6 | 18.77× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,250.0 | 800.0 | 19.06× faster |
| Output reuse: std | 8 × 3, float64 | 11,110.0 | 580.0 | 19.16× faster |
| 3D vector normalization | pre-existing rows | 2,497.9 | 127.8 | 19.55× faster |
| 2D vector normalization | pre-existing rows | 2,535.4 | 125.5 | 20.20× faster |
| roll | 3 elements | 8,471.0 | 419.0 | 20.22× faster |
| unique: return counts | 8 elements | 10,925.0 | 540.0 | 20.23× faster |
| nanmin | 3 elements, finite/NaN | 3,157.5 | 155.5 | 20.31× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,860.0 | 3,630.0 | 20.35× faster |
| unique with inverse indices | 8 elements, int64, reversed | 14,400.0 | 700.0 | 20.57× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,650.0 | 2,790.0 | 20.66× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 14,500.0 | 700.0 | 20.71× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,710.0 | 270.0 | 21.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,700.0 | 600.0 | 21.17× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,750.0 | 600.0 | 21.25× faster |
| linspace | 3 elements | 5,268.1 | 242.3 | 21.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,300.0 | 700.0 | 21.86× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,925.0 | 2,550.0 | 21.93× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,325.0 | 3,610.0 | 22.53× faster |
| unique with inverse indices | 8 elements, float64, reversed | 15,850.0 | 700.0 | 22.64× faster |
| Output reuse: logical or | 512 × 3, float64 | 5,000.0 | 220.0 | 22.73× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,310.0 | 3,300.0 | 22.82× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,825.0 | 3,550.0 | 23.33× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,325.0 | 2,490.0 | 23.42× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,375.0 | 2,430.0 | 23.61× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,220.0 | 470.0 | 23.87× faster |
| 2D vector squared length | pre-existing rows | 1,774.3 | 73.7 | 24.07× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,450.0 | 600.0 | 24.08× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,840.0 | 860.0 | 24.23× faster |
| Arguments: unique equal nan | 8 elements | 10,760.0 | 430.0 | 25.02× faster |
| Arguments: var correction | 8 × 3, float64 | 11,095.0 | 440.0 | 25.22× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,930.0 | 470.0 | 25.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,700.0 | 500.0 | 25.40× faster |
| Array protocol: contains | 3 int64 elements | 1,813.2 | 70.8 | 25.61× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 500.0 | 25.80× faster |
| Arguments: unique options | 8 elements | 19,205.0 | 740.0 | 25.95× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,260.0 | 410.0 | 27.46× faster |
| Arguments: std correction | 8 × 3, float64 | 12,010.0 | 410.0 | 29.29× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,850.0 | 400.0 | 29.63× faster |
| unique | 3 elements | 7,800.0 | 255.9 | 30.48× faster |
| std | 3 elements | 10,488.0 | 293.5 | 35.73× faster |
| isclose | 3 elements | 15,298.0 | 418.5 | 36.55× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,985.0 | 970.0 | 46.38× faster |
| unique: axis=0, return index | 8 × 2 | 35,775.0 | 650.0 | 55.04× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,230.0 | 920.0 | 57.86× faster |
| unique: axis=0, return counts | 8 × 2 | 42,160.0 | 660.0 | 63.88× faster |
| allclose | 3 elements | 17,326.0 | 258.0 | 67.16× faster |
| cross | 3 elements | 17,249.0 | 134.4 | 128.34× faster |
| 3D vector cross product | pre-existing rows | 19,132.0 | 137.1 | 139.55× faster |
| Array protocol: repr | 3 int64 elements | 22,596.0 | 108.2 | 208.84× faster |
| coplanar | 4 points | 23,965.5 | 69.5 | 344.83× faster |
| coplanar | 1,024 points | 1,567,784.5 | 2,142.5 | 731.75× faster |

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
