# nvarray full benchmark (amd64, windows)

**2026-12-16 03:45 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **3.20× faster** · Average nvarray vs NumPy: **5.39× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 9,480.0 | 10,505.0 | 1.11× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 91.0 | 95.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 94.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 93.5 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 94.0 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 50.0 | 49.7 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 248.5 | 246.4 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 49.9 | 49.3 | 1.01× faster |
| Output reuse: exp | 512 × 3, float64 | 6,970.0 | 6,875.0 | 1.01× faster |
| Array method: tobytes | 3 elements | 97.7 | 96.1 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 8,905.0 | 8,530.0 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 25,870.0 | 24,295.0 | 1.06× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 25,685.0 | 23,985.0 | 1.07× faster |
| expm1 | 1,024 elements | 6,295.5 | 5,875.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,710.0 | 8,075.0 | 1.08× faster |
| Output reuse: log | 512 × 3, float64 | 8,180.0 | 7,580.0 | 1.08× faster |
| sin out | 512 elements | 2,875.0 | 2,650.0 | 1.08× faster |
| Output reuse: sinh | 512 × 3, float64 | 11,720.0 | 10,760.0 | 1.09× faster |
| log | 1,024 elements | 5,616.5 | 5,104.0 | 1.10× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,070.0 | 17,260.0 | 1.10× faster |
| Array method: tolist | 3 elements | 133.8 | 120.9 | 1.11× faster |
| log1p | 1,024 elements | 7,741.0 | 6,962.5 | 1.11× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,520.0 | 6,700.0 | 1.12× faster |
| log2 | 1,024 elements | 9,188.5 | 8,185.0 | 1.12× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,876.0 | 79,903.0 | 1.12× faster |
| exp | 1,024 elements | 5,449.0 | 4,843.0 | 1.13× faster |
| arcsinh | 1,024 elements | 18,927.5 | 16,817.0 | 1.13× faster |
| log10 | 1,024 elements | 6,041.0 | 5,357.5 | 1.13× faster |
| arcsin | 1,024 elements | 6,818.5 | 6,033.5 | 1.13× faster |
| Array method: tolist | 1,024 elements | 16,875.0 | 14,854.0 | 1.14× faster |
| sinh | 1,024 elements | 8,808.5 | 7,752.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 322.7 | 281.8 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,342.0 | 67,335.5 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,679.1 | 2,305.2 | 1.16× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 120.0 | 1.17× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,700.0 | 48,589.5 | 1.19× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,850.0 | 1.19× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,710.0 | 7,310.0 | 1.19× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,685.0 | 8,115.0 | 1.19× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,096.0 | 58,722.0 | 1.19× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 125.0 | 1.20× faster |
| Array method: transpose | 3 elements | 250.0 | 206.5 | 1.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,550.0 | 1.21× faster |
| Array method: tolist.rows | 3 × 3 float64 | 213.5 | 176.0 | 1.21× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 211.6 | 172.3 | 1.23× faster |
| Output reuse: log2 | 512 × 3, float64 | 14,330.0 | 11,640.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 244.5 | 198.5 | 1.23× faster |
| arctan | 1,024 elements | 6,093.5 | 4,931.5 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 3,500.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: tan | 512 × 3, float64 | 6,940.0 | 5,360.0 | 1.29× faster |
| vector norm: ord=3, axis=0 | 512 elements | 15,485.0 | 11,930.0 | 1.30× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 15,595.0 | 11,970.0 | 1.30× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,850.0 | 2,170.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 175.5 | 133.0 | 1.32× faster |
| fmin | 1,024 elements | 897.5 | 675.0 | 1.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,300.0 | 1,700.0 | 1.35× faster |
| Output reuse: trunc | 512 × 3, float64 | 800.0 | 590.0 | 1.36× faster |
| Array method: reshape | 3 elements | 209.3 | 154.3 | 1.36× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,600.0 | 2,650.0 | 1.36× faster |
| fmin.different | 1,024 elements | 848.5 | 621.0 | 1.37× faster |
| fmax | 1,024 elements | 892.5 | 650.5 | 1.37× faster |
| copysign | 1,024 elements | 2,832.5 | 2,061.5 | 1.37× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 770.0 | 560.0 | 1.38× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| Output reuse: cos | 512 × 3, float64 | 4,930.0 | 3,560.0 | 1.38× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,300.4 | 2,375.6 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,650.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,460.0 | 1,040.0 | 1.40× faster |
| floor | 1,024 elements | 707.7 | 500.8 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,400.0 | 2,400.0 | 1.42× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,700.0 | 1,200.0 | 1.42× faster |
| maximum | 1,024 elements | 802.9 | 565.3 | 1.42× faster |
| frombuffer.writable | 1,024 elements | 272.5 | 191.5 | 1.42× faster |
| float64 | scalar 3 | 131.0 | 92.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: bincount weights | 512 elements | 1,180.0 | 820.0 | 1.44× faster |
| divide | 1,024 elements | 986.4 | 685.0 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 780.0 | 540.0 | 1.44× faster |
| float64 | scalar 1,024 | 131.5 | 91.0 | 1.45× faster |
| iterable | 3 elements | 129.5 | 89.5 | 1.45× faster |
| true divide | 1,024 elements | 1,035.5 | 714.7 | 1.45× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,735.0 | 2,570.0 | 1.45× faster |
| minimum | 1,024 elements | 816.4 | 559.9 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,400.0 | 1.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,570.0 | 1,760.0 | 1.46× faster |
| isnan | 1,024 elements | 733.0 | 495.0 | 1.48× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,700.0 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,990.0 | 4,035.0 | 1.48× faster |
| ceil | 1,024 elements | 747.1 | 502.7 | 1.49× faster |
| Output reuse: floor | 512 × 3, float64 | 820.0 | 550.0 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,110.0 | 2,750.0 | 1.49× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 630.0 | 420.0 | 1.50× faster |
| vector norm: ord=2, axis=0 | 512 elements | 3,060.0 | 2,035.0 | 1.50× faster |
| power | 3 elements | 499.7 | 331.9 | 1.51× faster |
| sqrt | 1,024 elements | 1,138.2 | 755.0 | 1.51× faster |
| logical not | 1,024 elements | 1,177.6 | 780.5 | 1.51× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.0 | 370.0 | 1.51× faster |
| Output reuse: sin | 512 × 3, float64 | 5,390.0 | 3,560.0 | 1.51× faster |
| Output reuse: log1p | 8 × 3, float64 | 530.0 | 350.0 | 1.51× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,200.0 | 790.0 | 1.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 25,685.0 | 16,860.0 | 1.52× faster |
| trunc | 1,024 elements | 770.5 | 504.5 | 1.53× faster |
| pow | 3 elements | 497.0 | 325.2 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| iterable | 1,024 elements | 135.5 | 87.5 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| Output reuse: sinh | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,400.0 | 1.57× faster |
| atleast 1d | 1,024 elements | 302.0 | 192.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,300.0 | 1.58× faster |
| add | 3 elements | 417.8 | 264.1 | 1.58× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,650.0 | 1,040.0 | 1.59× faster |
| atleast 1d | 3 elements | 301.5 | 190.0 | 1.59× faster |
| round.decimals | 1,024 elements | 3,958.5 | 2,492.5 | 1.59× faster |
| multiply | 3 elements | 430.9 | 270.6 | 1.59× faster |
| Output reuse: divide | 512 × 3, float64 | 1,420.0 | 890.0 | 1.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,660.0 | 1,040.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,400.0 | 870.0 | 1.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 28,680.0 | 17,810.0 | 1.61× faster |
| Output reuse: expm1 | 8 × 3, float64 | 510.0 | 315.0 | 1.62× faster |
| Output reuse: arcsin | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| subtract | 3 elements | 441.6 | 271.6 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,550.0 | 3,400.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 3,000.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Array method: ravel | 3 elements | 144.8 | 88.5 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 2,500.0 | 1.64× faster |
| sqrt out | 512 elements | 820.0 | 500.0 | 1.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,800.0 | 1.64× faster |
| around.decimals | 1,024 elements | 4,079.5 | 2,481.5 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,100.0 | 1.65× faster |
| Array method: ravel | 1,024 elements | 145.3 | 88.3 | 1.65× faster |
| isfinite | 1,024 elements | 758.0 | 458.5 | 1.65× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| integer minimum | 1,024 elements, int64 | 846.9 | 504.8 | 1.68× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| integer maximum | 1,024 elements, int64 | 849.7 | 505.6 | 1.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| remainder | 3 elements | 478.7 | 284.1 | 1.68× faster |
| frombuffer.writable | 3 elements | 272.0 | 161.0 | 1.69× faster |
| bitwise or | 1,024 elements | 1,078.3 | 636.9 | 1.69× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,190.0 | 700.0 | 1.70× faster |
| mod | 3 elements | 452.0 | 265.1 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,100.0 | 1.71× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 2,800.0 | 1.71× faster |
| Arguments: transpose axes | 512 × 3, float64 | 480.0 | 280.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,250.0 | 13,550.0 | 1.72× faster |
| Arguments: empty like shape | 8 × 3, float64 | 430.0 | 250.0 | 1.72× faster |
| logical xor | 1,024 elements | 2,059.6 | 1,196.7 | 1.72× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,300.0 | 13,500.0 | 1.73× faster |
| Output reuse: exp | 8 × 3, float64 | 485.0 | 280.0 | 1.73× faster |
| where(condition): 1d | 8 elements | 400.0 | 230.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 2,900.0 | 1.74× faster |
| sign | 1,024 elements | 1,495.8 | 855.6 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 25,700.0 | 14,700.0 | 1.75× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| copysign | 3 elements | 450.0 | 257.0 | 1.75× faster |
| Output reuse: clip | 512 × 3, float64 | 2,710.0 | 1,540.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,400.0 | 2,500.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,150.0 | 13,100.0 | 1.77× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,021.0 | 2,269.3 | 1.77× faster |
| Output reuse: square | 512 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| fmin | 3 elements | 466.0 | 262.0 | 1.78× faster |
| nvarray | 3 elements | 201.4 | 113.1 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,704.2 | 3,762.8 | 1.78× faster |
| logical or | 1,024 elements | 1,506.9 | 845.4 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| empty | 3 elements | 196.2 | 110.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,300.0 | 13,050.0 | 1.79× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| flip | 1,024 elements | 518.5 | 289.5 | 1.79× faster |
| Output reuse: arctan | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| fabs | 3 elements | 422.5 | 235.5 | 1.79× faster |
| flip | 3 elements | 517.5 | 288.0 | 1.80× faster |
| zeros | 3 elements | 191.4 | 106.4 | 1.80× faster |
| var | 1,024 elements | 11,834.5 | 6,576.5 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,500.0 | 13,600.0 | 1.80× faster |
| frombuffer | 1,024 elements | 282.5 | 156.5 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,600.0 | 3,100.0 | 1.81× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,600.0 | 3,100.0 | 1.81× faster |
| frombuffer | 3 elements | 286.5 | 158.5 | 1.81× faster |
| zeros | 1,024 elements | 327.8 | 181.0 | 1.81× faster |
| Output reuse: round | 512 × 3, float64 | 1,540.0 | 850.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,800.0 | 3,200.0 | 1.81× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,670.0 | 920.0 | 1.82× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 1,900.0 | 1.82× faster |
| Output reuse: arccos | 8 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| Output reuse: isnan | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| trunc | 3 elements | 418.0 | 228.5 | 1.83× faster |
| negative | 1,024 elements | 683.6 | 373.6 | 1.83× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 27,965.0 | 15,280.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,850.0 | 1.84× faster |
| divide | 3 elements | 433.2 | 235.7 | 1.84× faster |
| fmax | 3 elements | 467.5 | 254.0 | 1.84× faster |
| Output reuse: power | 8 × 3, float64 | 1,050.0 | 570.0 | 1.84× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,625.0 | 6,850.0 | 1.84× faster |
| integer mod | 1,024 elements, int64 | 7,752.3 | 4,205.4 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 2,950.0 | 1.85× faster |
| integer remainder | 1,024 elements, int64 | 7,755.8 | 4,197.8 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 3,400.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,900.0 | 1.86× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,671.4 | 4,116.3 | 1.86× faster |
| empty like | 3 elements | 331.0 | 177.5 | 1.86× faster |
| integer divide | 1,024 elements, int64 | 2,609.9 | 1,398.0 | 1.87× faster |
| true divide | 3 elements | 430.2 | 229.9 | 1.87× faster |
| 3D vector addition | pre-existing rows | 463.4 | 247.3 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| signbit | 1,024 elements | 730.5 | 389.5 | 1.88× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,154.4 | 614.8 | 1.88× faster |
| floor divide | 3 elements | 455.2 | 242.4 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,200.0 | 3,300.0 | 1.88× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,572.7 | 1,368.0 | 1.88× faster |
| where(condition): 2d | 8 × 2 | 810.0 | 430.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 4,900.0 | 2,600.0 | 1.88× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,900.0 | 2,600.0 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 2,660.4 | 1,411.2 | 1.89× faster |
| ndim | 1,024 elements | 210.5 | 111.5 | 1.89× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,400.0 | 1,800.0 | 1.89× faster |
| integer absolute | 1,024 elements, int64 | 1,028.3 | 544.3 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 950.0 | 1.89× faster |
| ndim | 3 elements | 210.5 | 111.0 | 1.90× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,950.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,835.0 | 6,760.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,550.0 | 12,400.0 | 1.90× faster |
| linalg.norm | 1,024 elements | 1,658.6 | 873.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| size | 3 elements | 248.0 | 130.5 | 1.90× faster |
| add | 1,024 elements | 765.8 | 402.5 | 1.90× faster |
| diagonal | 1 × 3 | 698.5 | 367.0 | 1.90× faster |
| interp.periodic | 1,024 elements | 51,811.0 | 27,210.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| diagonal | 32 × 32 | 702.5 | 368.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,300.0 | 5,400.0 | 1.91× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 3,400.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,700.0 | 3,500.0 | 1.91× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 7,000.0 | 3,650.0 | 1.92× faster |
| size | 1,024 elements | 248.5 | 129.5 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,000.0 | 520.0 | 1.92× faster |
| Output reuse: rint | 512 × 3, float64 | 790.0 | 410.0 | 1.93× faster |
| integer abs | 1,024 elements, int64 | 1,047.1 | 543.1 | 1.93× faster |
| square | 3 elements | 442.5 | 229.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,800.0 | 5,600.0 | 1.93× faster |
| logical and | 1,024 elements | 1,528.5 | 791.4 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,000.0 | 1.93× faster |
| 3D vector component-wise multiplication | pre-existing rows | 469.1 | 242.4 | 1.94× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| Output reuse: tan | 8 × 3, float64 | 485.0 | 250.0 | 1.94× faster |
| 2D vector addition | pre-existing rows | 473.1 | 243.8 | 1.94× faster |
| arcsinh | 3 elements | 463.5 | 238.5 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 10,700.0 | 5,500.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 3,800.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,400.0 | 3,800.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,500.0 | 3,850.0 | 1.95× faster |
| absolute | 1,024 elements | 715.6 | 367.3 | 1.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,360.0 | 13,525.0 | 1.95× faster |
| 2D vector subtraction | pre-existing rows | 467.9 | 239.9 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,800.0 | 12,200.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| in-place mod | 1,024 elements | 8,600.0 | 4,400.0 | 1.95× faster |
| abs | 1,024 elements | 780.1 | 399.1 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,300.0 | 1.96× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,500.0 | 2,300.0 | 1.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,270.0 | 13,420.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,100.0 | 11,800.0 | 1.96× faster |
| 2D vector component-wise multiplication | pre-existing rows | 466.8 | 238.4 | 1.96× faster |
| Arguments: empty like shape | 512 × 3, float64 | 480.0 | 245.0 | 1.96× faster |
| isscalar | 3 elements | 658.0 | 335.5 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 25,700.0 | 13,100.0 | 1.96× faster |
| 3D vector subtraction | pre-existing rows | 478.1 | 243.7 | 1.96× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,800.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 2,112.9 | 1,074.6 | 1.97× faster |
| integer pow | 1,024 elements, int64 | 2,263.4 | 1,150.2 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 3,500.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,900.0 | 3,500.0 | 1.97× faster |
| Output reuse: isinf | 512 × 3, float64 | 690.0 | 350.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,000.0 | 3,550.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,750.0 | 1,900.0 | 1.97× faster |
| Array protocol: unpickle | 3 int64 elements | 3,615.3 | 1,828.4 | 1.98× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,840.0 | 930.0 | 1.98× faster |
| less equal | 1,024 elements | 697.3 | 351.9 | 1.98× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,320.0 | 1,170.0 | 1.98× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 3,600.0 | 1.99× faster |
| Array method: min | 1,024 elements | 923.1 | 464.6 | 1.99× faster |
| not equal | 1,024 elements | 745.0 | 374.5 | 1.99× faster |
| mod | 1,024 elements | 13,808.5 | 6,939.6 | 1.99× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,260.0 | 2,640.0 | 1.99× faster |
| isscalar | 1,024 elements | 658.0 | 329.5 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 3,800.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,000.0 | 3,500.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,000.0 | 2,500.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: isfinite | 512 × 3, float64 | 700.0 | 350.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,700.0 | 11,800.0 | 2.01× faster |
| array | 3 elements | 413.8 | 205.7 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,850.0 | 3,400.0 | 2.01× faster |
| bitwise and | 1,024 elements | 1,054.8 | 522.6 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,500.0 | 11,600.0 | 2.03× faster |
| multiply | 1,024 elements | 809.0 | 398.4 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,100.0 | 3,000.0 | 2.03× faster |
| Array method: max | 1,024 elements | 912.5 | 447.7 | 2.04× faster |
| integer add | 3 elements, int64 | 415.1 | 203.4 | 2.04× faster |
| log2 | 3 elements | 436.0 | 213.5 | 2.04× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| rint | 1,024 elements | 770.0 | 376.0 | 2.05× faster |
| Output reuse: radians | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| sinh | 3 elements | 447.0 | 218.0 | 2.05× faster |
| Output reuse: trunc | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| pow | 1,024 elements | 18,164.0 | 8,844.8 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 3,400.0 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 1,080.0 | 524.5 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,200.0 | 11,250.0 | 2.06× faster |
| arcsin | 3 elements | 441.0 | 213.5 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 3,000.0 | 2.07× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| nvarray | 1,024 elements | 350.1 | 169.4 | 2.07× faster |
| rint | 3 elements | 414.5 | 200.5 | 2.07× faster |
| remainder | 1,024 elements | 14,941.5 | 7,223.9 | 2.07× faster |
| empty | 1,024 elements | 248.8 | 120.0 | 2.07× faster |
| subtract | 1,024 elements | 817.8 | 394.3 | 2.07× faster |
| exp | 3 elements | 437.5 | 210.5 | 2.08× faster |
| arctan | 3 elements | 410.5 | 197.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,550.0 | 11,300.0 | 2.08× faster |
| expm1 | 3 elements | 430.5 | 206.5 | 2.08× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,130.0 | 2,460.0 | 2.09× faster |
| normalize | 1,024 elements | 3,444.6 | 1,651.1 | 2.09× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,850.0 | 2,800.0 | 2.09× faster |
| square | 1,024 elements | 812.5 | 388.5 | 2.09× faster |
| var | 3 elements | 10,035.5 | 4,796.0 | 2.09× faster |
| log1p | 3 elements | 414.5 | 197.5 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 2,000.0 | 2.10× faster |
| sin out | 8 elements | 420.0 | 200.0 | 2.10× faster |
| Output reuse: remainder | 512 × 3, float64 | 21,985.0 | 10,460.0 | 2.10× faster |
| Array method: copy | 3 elements | 279.8 | 132.7 | 2.11× faster |
| power | 1,024 elements | 18,883.0 | 8,952.7 | 2.11× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,101.5 | 522.0 | 2.11× faster |
| log10 | 3 elements | 430.5 | 204.0 | 2.11× faster |
| integer operator.power | 1,024 elements, int64 | 2,187.6 | 1,036.5 | 2.11× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| fmin.different | 3 elements | 446.5 | 211.5 | 2.11× faster |
| less | 1,024 elements | 695.5 | 329.2 | 2.11× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 930.0 | 440.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,200.0 | 3,400.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 850.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,450.0 | 2,100.0 | 2.12× faster |
| logical xor | 3 elements | 416.3 | 196.4 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,150.0 | 2,900.0 | 2.12× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,600.0 | 2.12× faster |
| bitwise xor | 1,024 elements | 1,222.6 | 574.8 | 2.13× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 490.0 | 230.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 21,000.0 | 9,850.0 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,550.0 | 8,700.0 | 2.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,450.0 | 680.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 470.0 | 220.0 | 2.14× faster |
| arctan2 | 1,024 elements | 13,046.5 | 6,098.2 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,000.0 | 2,800.0 | 2.14× faster |
| Output reuse: cos | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| log | 3 elements | 435.5 | 202.5 | 2.15× faster |
| greater | 1,024 elements | 696.8 | 323.9 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 5,670.1 | 2,625.7 | 2.16× faster |
| isinf | 1,024 elements | 762.0 | 352.5 | 2.16× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,350.0 | 3,400.0 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 457.9 | 211.8 | 2.16× faster |
| logical or | 3 elements | 420.1 | 194.0 | 2.17× faster |
| Array method: flatten | 3 elements | 278.6 | 128.6 | 2.17× faster |
| equal | 1,024 elements | 701.1 | 323.6 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: fromiter count | 8 Python integers | 780.0 | 360.0 | 2.17× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,540.0 | 710.0 | 2.17× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| greater equal | 1,024 elements | 711.0 | 326.2 | 2.18× faster |
| fromiter | 3 elements | 716.0 | 328.0 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 21,900.0 | 10,000.0 | 2.19× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| atleast 2d | 3 elements | 611.5 | 278.5 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 2,550.0 | 2.20× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,560.0 | 710.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| left shift | 3 elements | 414.0 | 187.4 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 8,600.0 | 2.21× faster |
| integer subtract | 3 elements, int64 | 417.3 | 188.7 | 2.21× faster |
| degrees | 3 elements | 375.4 | 169.7 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,050.0 | 8,600.0 | 2.22× faster |
| right shift | 3 elements | 440.9 | 198.9 | 2.22× faster |
| argmax | 1,024 elements | 1,299.5 | 586.0 | 2.22× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,310.0 | 590.0 | 2.22× faster |
| integer multiply | 3 elements, int64 | 420.0 | 189.1 | 2.22× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,800.0 | 2.22× faster |
| rad2deg | 3 elements | 379.8 | 170.5 | 2.23× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,300.0 | 2.23× faster |
| atleast 2d | 1,024 elements | 614.0 | 275.0 | 2.23× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,800.0 | 12,000.0 | 2.23× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| where(condition): 1d | 512 elements | 2,125.0 | 950.0 | 2.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,500.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 2,900.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,900.0 | 2.24× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,650.0 | 2.24× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,650.0 | 2.24× faster |
| where(condition): 2d | 512 × 2 | 7,010.0 | 3,120.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| Output reuse: abs | 512 × 3, float64 | 900.0 | 400.0 | 2.25× faster |
| integer pow | 3 elements, int64 | 422.6 | 187.8 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,700.0 | 12,300.0 | 2.25× faster |
| empty like | 1,024 elements | 379.5 | 168.5 | 2.25× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,420.0 | 630.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,600.0 | 4,700.0 | 2.26× faster |
| Output reuse: negative | 512 × 3, float64 | 880.0 | 390.0 | 2.26× faster |
| radians | 3 elements | 376.2 | 166.4 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,900.0 | 2.26× faster |
| integer floor divide | 3 elements, int64 | 442.0 | 195.3 | 2.26× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,500.0 | 2.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,065.0 | 1,350.0 | 2.27× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,450.0 | 4,600.0 | 2.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,800.0 | 2,550.0 | 2.27× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,205.0 | 13,275.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 20,500.0 | 9,000.0 | 2.28× faster |
| deg2rad | 3 elements | 378.0 | 165.9 | 2.28× faster |
| isfinite | 3 elements | 441.0 | 193.5 | 2.28× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 2,500.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 29,650.0 | 13,000.0 | 2.28× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,273.1 | 558.1 | 2.28× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 350.0 | 2.29× faster |
| Output reuse: add | 512 × 3, float64 | 1,040.0 | 455.0 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,600.0 | 9,000.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 29,800.0 | 13,000.0 | 2.29× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,050.0 | 11,800.0 | 2.29× faster |
| arctan2 | 3 elements | 449.6 | 196.1 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.0 | 8,800.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,150.0 | 500.0 | 2.30× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,600.0 | 4,600.0 | 2.30× faster |
| cumprod | 1,024 elements | 5,009.1 | 2,171.1 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 1,950.0 | 2.31× faster |
| integer less equal | 1,024 elements, int64 | 800.6 | 346.5 | 2.31× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,850.0 | 800.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 31,330.0 | 13,520.0 | 2.32× faster |
| isinf | 3 elements | 444.5 | 191.5 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,500.0 | 2.32× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,370.0 | 590.0 | 2.32× faster |
| Output reuse: abs | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,700.0 | 4,600.0 | 2.33× faster |
| isnan | 3 elements | 445.5 | 191.5 | 2.33× faster |
| integer greater | 1,024 elements, int64 | 805.2 | 345.3 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| operator.xor | 1,024 elements | 1,221.7 | 522.8 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,100.0 | 8,600.0 | 2.34× faster |
| integer less | 1,024 elements, int64 | 801.2 | 342.6 | 2.34× faster |
| integer greater equal | 1,024 elements, int64 | 805.4 | 344.3 | 2.34× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 890.0 | 380.0 | 2.34× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 890.0 | 380.0 | 2.34× faster |
| integer power | 3 elements, int64 | 419.9 | 179.1 | 2.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,200.0 | 11,600.0 | 2.34× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,000.0 | 2.35× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,700.0 | 2.35× faster |
| Output reuse: sign | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 895.0 | 380.0 | 2.36× faster |
| 3D vector component-wise division | pre-existing rows | 466.5 | 198.0 | 2.36× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,650.0 | 700.0 | 2.36× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,150.0 | 2,600.0 | 2.37× faster |
| Output reuse: less equal | 512 × 3, float64 | 900.0 | 380.0 | 2.37× faster |
| Output reuse: greater equal | 512 × 3, float64 | 900.0 | 380.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: rint | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| signbit | 3 elements | 450.5 | 188.5 | 2.39× faster |
| Output reuse: amax | 512 × 3, float64 | 15,120.0 | 6,325.0 | 2.39× faster |
| floor divide | 1,024 elements | 14,109.0 | 5,900.0 | 2.39× faster |
| Output reuse: greater | 512 × 3, float64 | 910.0 | 380.0 | 2.39× faster |
| bitwise and | 3 elements | 409.0 | 170.7 | 2.40× faster |
| integer less | 3 elements, int64 | 424.9 | 177.3 | 2.40× faster |
| bincount | 3 elements | 497.5 | 207.5 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,850.0 | 1,600.0 | 2.41× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| integer remainder | 3 elements, int64 | 438.7 | 182.3 | 2.41× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,300.0 | 2,200.0 | 2.41× faster |
| reshape | 1,024 elements | 713.5 | 296.0 | 2.41× faster |
| integer less equal | 3 elements, int64 | 428.0 | 177.2 | 2.42× faster |
| 2D vector component-wise division | pre-existing rows | 467.1 | 193.3 | 2.42× faster |
| integer negative | 1,024 elements, int64 | 691.6 | 285.7 | 2.42× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.0 | 450.0 | 2.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,300.0 | 2,600.0 | 2.42× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 630.0 | 260.0 | 2.42× faster |
| Arguments: bincount weights | 8 elements | 630.0 | 260.0 | 2.42× faster |
| dot | 1,024 elements | 908.1 | 374.5 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,650.0 | 1,500.0 | 2.43× faster |
| Array method: astype | 1,024 elements | 1,080.0 | 443.3 | 2.44× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,950.0 | 800.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Output reuse: positive | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: floor | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: ceil | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| integer mod | 3 elements, int64 | 444.9 | 182.4 | 2.44× faster |
| integer equal | 3 elements, int64 | 424.0 | 173.8 | 2.44× faster |
| less | 3 elements | 427.2 | 175.1 | 2.44× faster |
| equal | 3 elements | 426.3 | 174.7 | 2.44× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,710.0 | 700.0 | 2.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 450.0 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| integer greater equal | 3 elements, int64 | 431.2 | 176.2 | 2.45× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,550.0 | 2.45× faster |
| squeeze | 1 × 16 × 64 | 379.0 | 154.5 | 2.45× faster |
| integer greater | 3 elements, int64 | 430.3 | 174.7 | 2.46× faster |
| bitwise or | 3 elements | 423.5 | 171.9 | 2.46× faster |
| matmul | 1,024 elements | 1,188.1 | 481.7 | 2.47× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,700.0 | 2.47× faster |
| around.decimals | 3 elements | 2,655.0 | 1,073.0 | 2.47× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,375.0 | 2,170.0 | 2.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 440.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,200.0 | 2,500.0 | 2.48× faster |
| less equal | 3 elements | 424.3 | 170.9 | 2.48× faster |
| integer not equal | 3 elements, int64 | 429.6 | 172.9 | 2.48× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 165.0 | 2.48× faster |
| copy | 3 elements | 533.0 | 214.5 | 2.48× faster |
| hypot | 3 elements | 419.8 | 168.4 | 2.49× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 28,850.0 | 11,550.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: negative | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: isnan | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| maximum | 3 elements | 428.0 | 171.0 | 2.50× faster |
| minimum | 3 elements | 429.9 | 171.5 | 2.51× faster |
| Array method: astype | 3 elements | 386.1 | 154.0 | 2.51× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,800.0 | 4,700.0 | 2.51× faster |
| ceil | 3 elements | 390.2 | 155.4 | 2.51× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.0 | 155.0 | 2.52× faster |
| not equal | 3 elements | 457.2 | 181.5 | 2.52× faster |
| integer equal | 1,024 elements, int64 | 753.8 | 299.2 | 2.52× faster |
| bitwise xor | 3 elements | 437.8 | 173.6 | 2.52× faster |
| column stack | 1,024 elements | 3,659.0 | 1,450.0 | 2.52× faster |
| logical and | 3 elements | 421.6 | 166.6 | 2.53× faster |
| floor | 3 elements | 393.6 | 155.4 | 2.53× faster |
| greater equal | 3 elements | 431.1 | 169.3 | 2.55× faster |
| operator.divmod | 3 elements | 1,125.8 | 441.4 | 2.55× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 945.0 | 370.0 | 2.55× faster |
| integer operator.add | 3 elements, int64 | 459.9 | 179.6 | 2.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,560.0 | 1,390.0 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 590.0 | 230.0 | 2.57× faster |
| Output reuse: amin | 512 × 3, float64 | 15,310.0 | 5,965.0 | 2.57× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 370.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: less | 512 × 3, float64 | 900.0 | 350.0 | 2.57× faster |
| operator.matmul | 1,024 elements | 1,077.5 | 419.0 | 2.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,550.0 | 600.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,600.0 | 2.59× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| Output reuse: signbit | 8 × 3, float64 | 390.0 | 150.0 | 2.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,600.0 | 8,300.0 | 2.60× faster |
| integer not equal | 1,024 elements, int64 | 776.9 | 298.3 | 2.60× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,100.0 | 7,300.0 | 2.62× faster |
| Output reuse: sign | 512 × 3, float64 | 1,440.0 | 550.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,400.0 | 7,400.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,550.0 | 10,500.0 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,050.0 | 400.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,600.0 | 1,750.0 | 2.63× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 437.0 | 166.0 | 2.63× faster |
| shape | 1,024 elements | 232.5 | 88.0 | 2.64× faster |
| operator.left shift | 3 elements | 467.0 | 176.7 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| integer operator.greater equal | 1,024 elements, int64 | 856.5 | 323.4 | 2.65× faster |
| arccos | 3 elements | 392.1 | 148.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 29,550.0 | 11,150.0 | 2.65× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,289.2 | 486.0 | 2.65× faster |
| integer operator.multiply | 3 elements, int64 | 476.1 | 178.9 | 2.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| in-place bitwise and | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 600.0 | 2.67× faster |
| Arguments: tobytes order | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Array method: copy | 1,024 elements | 530.4 | 198.5 | 2.67× faster |
| integer operator.less | 1,024 elements, int64 | 840.0 | 314.3 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,350.0 | 2,000.0 | 2.68× faster |
| Output reuse: fabs | 8 × 3, float64 | 415.0 | 155.0 | 2.68× faster |
| operator.right shift | 3 elements | 471.6 | 176.1 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 1,900.0 | 2.68× faster |
| greater | 3 elements | 458.7 | 170.8 | 2.69× faster |
| round.decimals | 3 elements | 2,817.5 | 1,048.5 | 2.69× faster |
| integer operator.greater | 1,024 elements, int64 | 865.9 | 322.1 | 2.69× faster |
| concatenate | 3 elements | 798.5 | 297.0 | 2.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 866.7 | 322.3 | 2.69× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,050.0 | 1,500.0 | 2.70× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| sin | 3 elements | 379.2 | 140.2 | 2.70× faster |
| Output reuse: equal | 512 × 3, float64 | 920.0 | 340.0 | 2.71× faster |
| result type | 3 elements | 222.2 | 82.1 | 2.71× faster |
| operator.floordiv | 3 elements | 488.0 | 180.3 | 2.71× faster |
| result type | 1,024 elements | 220.9 | 81.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| interp.unordered | 1,024 elements | 38,244.0 | 14,084.5 | 2.72× faster |
| unravel index | 3 elements | 914.5 | 336.5 | 2.72× faster |
| nonzero | 3 elements | 616.0 | 226.5 | 2.72× faster |
| Array method: flatten | 1,024 elements | 531.1 | 194.9 | 2.72× faster |
| reshape | 3 elements | 732.5 | 268.5 | 2.73× faster |
| tan | 3 elements | 385.4 | 141.2 | 2.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 2,600.0 | 2.73× faster |
| transpose | 1 × 3 | 426.0 | 156.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,750.0 | 10,150.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,700.0 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,200.0 | 7,750.0 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 22,300.0 | 8,150.0 | 2.74× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,100.0 | 9,900.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,100.0 | 9,900.0 | 2.74× faster |
| cos | 3 elements | 408.2 | 149.1 | 2.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,100.0 | 7,700.0 | 2.74× faster |
| inner | 1,024 elements | 1,161.0 | 423.5 | 2.74× faster |
| integer operator.subtract | 3 elements, int64 | 500.7 | 182.4 | 2.75× faster |
| squared length | 1,024 elements | 991.6 | 360.7 | 2.75× faster |
| invert | 3 elements | 378.3 | 137.6 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,100.0 | 4,400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 200.0 | 2.75× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 200.0 | 2.75× faster |
| in-place floor divide | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| integer divmod | 3 elements, int64 | 1,130.4 | 411.0 | 2.75× faster |
| nanmax | 1,024 elements, finite/NaN | 3,453.0 | 1,255.0 | 2.75× faster |
| Arguments: searchsorted right | 512 elements | 1,130.0 | 410.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 27,050.0 | 9,800.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,050.0 | 9,800.0 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 1,900.0 | 2.76× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,250.0 | 1,900.0 | 2.76× faster |
| integer positive | 3 elements, int64 | 391.6 | 141.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| bitwise not | 3 elements | 383.6 | 137.9 | 2.78× faster |
| integer negative | 3 elements, int64 | 396.4 | 142.5 | 2.78× faster |
| Arguments: interp period | 512 elements | 20,725.0 | 7,440.0 | 2.79× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,300.0 | 6,900.0 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,500.0 | 1,600.0 | 2.81× faster |
| count nonzero | 3 elements | 315.0 | 112.0 | 2.81× faster |
| logical not | 3 elements | 389.2 | 138.2 | 2.82× faster |
| nanmin | 1,024 elements, finite/NaN | 3,529.5 | 1,253.0 | 2.82× faster |
| sign | 3 elements | 388.5 | 137.8 | 2.82× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| positive | 3 elements | 384.6 | 136.2 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.remainder | 3 elements, int64 | 464.8 | 163.6 | 2.84× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,400.0 | 2,600.0 | 2.85× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,650.0 | 2.85× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,410.0 | 495.0 | 2.85× faster |
| integer operator.negative | 1,024 elements, int64 | 723.1 | 253.4 | 2.85× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 1,400.0 | 2.86× faster |
| operator.xor | 3 elements | 469.0 | 164.0 | 2.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,300.0 | 4,300.0 | 2.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,356.6 | 473.8 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| integer abs | 3 elements, int64 | 388.6 | 135.1 | 2.88× faster |
| frombuffer.offset | 3 elements | 609.5 | 211.5 | 2.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,710.0 | 940.0 | 2.88× faster |
| integer absolute | 3 elements, int64 | 388.9 | 134.8 | 2.89× faster |
| abs | 3 elements | 395.8 | 137.1 | 2.89× faster |
| integer operator.bitwise and | 3 elements, int64 | 493.3 | 170.8 | 2.89× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| integer operator.bitwise or | 3 elements, int64 | 455.0 | 157.2 | 2.89× faster |
| bitwise invert | 3 elements | 400.0 | 138.1 | 2.90× faster |
| integer maximum | 3 elements, int64 | 429.9 | 148.2 | 2.90× faster |
| shape | 3 elements | 251.0 | 86.5 | 2.90× faster |
| bitwise invert | 1,024 elements | 1,013.5 | 349.2 | 2.90× faster |
| integer operator.greater | 3 elements, int64 | 458.8 | 157.9 | 2.91× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 550.0 | 2.91× faster |
| bitwise not | 1,024 elements | 1,010.7 | 346.3 | 2.92× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,900.0 | 6,800.0 | 2.93× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,400.0 | 2.93× faster |
| invert | 1,024 elements | 1,016.8 | 346.8 | 2.93× faster |
| Arguments: index range | 512 × 3, float64 | 28,835.0 | 9,810.0 | 2.94× faster |
| integer operator.not equal | 3 elements, int64 | 459.4 | 156.1 | 2.94× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| integer operator.not equal | 1,024 elements, int64 | 808.6 | 274.6 | 2.94× faster |
| integer minimum | 3 elements, int64 | 438.3 | 148.0 | 2.96× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,290.0 | 435.0 | 2.97× faster |
| integer operator.less | 3 elements, int64 | 461.8 | 155.2 | 2.98× faster |
| integer operator.equal | 3 elements, int64 | 467.0 | 156.5 | 2.98× faster |
| random.rand | 1,024 elements | 6,884.5 | 2,306.5 | 2.98× faster |
| integer operator.greater equal | 3 elements, int64 | 460.1 | 153.6 | 3.00× faster |
| argmin | 1,024 elements | 1,310.0 | 437.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 500.0 | 3.00× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| Output reuse: invert | 8 × 3, int64 | 450.0 | 150.0 | 3.00× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,140.0 | 380.0 | 3.00× faster |
| concatenate | 1,024 elements | 1,487.0 | 493.0 | 3.02× faster |
| Array protocol: contains | 1,024 int64 elements | 2,265.1 | 750.3 | 3.02× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,090.0 | 360.0 | 3.03× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,750.0 | 3.03× faster |
| integer operator.equal | 1,024 elements, int64 | 828.8 | 273.6 | 3.03× faster |
| where | 1,024 elements | 2,152.3 | 710.5 | 3.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,700.0 | 3.03× faster |
| integer operator.less equal | 3 elements, int64 | 469.4 | 154.8 | 3.03× faster |
| integer subtract | 1,024 elements, int64 | 1,138.7 | 374.0 | 3.04× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| transpose | 16 × 64 | 466.5 | 152.5 | 3.06× faster |
| sqrt | 3 elements | 378.1 | 122.7 | 3.08× faster |
| squared distance | 1,024 elements | 2,164.2 | 701.8 | 3.08× faster |
| 2D vector absolute value | pre-existing rows | 400.1 | 129.7 | 3.08× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,750.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 6,800.0 | 2,200.0 | 3.09× faster |
| Output reuse: fmax | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,500.0 | 5,000.0 | 3.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,650.0 | 1,500.0 | 3.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,550.0 | 500.0 | 3.10× faster |
| copy | 1,024 elements | 893.0 | 288.0 | 3.10× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,210.0 | 390.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,900.0 | 3.11× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| bincount | 1,024 elements | 1,554.0 | 499.5 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,850.0 | 5,400.0 | 3.12× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,500.0 | 480.0 | 3.12× faster |
| Output reuse: copysign | 8 × 3, float64 | 705.0 | 225.0 | 3.13× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,330.0 | 2,020.0 | 3.13× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| 3D vector absolute value | pre-existing rows | 408.7 | 130.3 | 3.14× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 7,090.0 | 2,250.0 | 3.15× faster |
| integer operator.invert | 1,024 elements, int64 | 1,052.6 | 333.9 | 3.15× faster |
| Output reuse: invert | 512 × 3, int64 | 1,230.0 | 390.0 | 3.15× faster |
| variable-count repeat | 512 elements, float64, reversed | 17,100.0 | 5,400.0 | 3.17× faster |
| integer operator.power | 3 elements, int64 | 504.7 | 159.0 | 3.17× faster |
| variable-count repeat | 512 elements, int64, contiguous | 16,200.0 | 5,100.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,700.0 | 3.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,050.0 | 960.0 | 3.18× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,700.0 | 4,600.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,700.0 | 4,600.0 | 3.20× faster |
| integer operator.positive | 3 elements, int64 | 402.4 | 125.9 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,600.0 | 500.0 | 3.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 705.0 | 220.0 | 3.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 705.0 | 220.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,750.0 | 4,600.0 | 3.21× faster |
| take | 1,024 elements | 4,532.0 | 1,412.5 | 3.21× faster |
| indices | 32 × 32 | 4,244.0 | 1,322.0 | 3.21× faster |
| negative | 3 elements | 404.5 | 125.8 | 3.22× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 205.0 | 3.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,550.0 | 1,100.0 | 3.23× faster |
| eye | 32 × 32 | 1,707.0 | 528.5 | 3.23× faster |
| Array method: prod | 3 elements | 756.5 | 234.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| Arguments: fromiter count | 512 Python integers | 8,625.0 | 2,665.0 | 3.24× faster |
| integer operator.invert | 3 elements, int64 | 406.0 | 125.2 | 3.24× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,600.0 | 4,500.0 | 3.24× faster |
| bool | scalar 3 | 284.0 | 87.5 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,300.0 | 400.0 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 8,893.9 | 2,734.8 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,350.0 | 4,100.0 | 3.26× faster |
| 3D vector unary plus | pre-existing rows | 419.2 | 128.7 | 3.26× faster |
| integer operator.negative | 3 elements, int64 | 412.9 | 126.5 | 3.26× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,550.0 | 1,700.0 | 3.26× faster |
| 2D vector unary plus | pre-existing rows | 417.7 | 127.9 | 3.27× faster |
| operator.divmod | 1,024 elements | 9,015.8 | 2,760.4 | 3.27× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,455.0 | 4,420.0 | 3.27× faster |
| divmod | 1,024 elements | 13,651.0 | 4,170.8 | 3.27× faster |
| Output reuse: round | 8 × 3, float64 | 1,180.0 | 360.0 | 3.28× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,430.0 | 740.0 | 3.28× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 700.0 | 3.29× faster |
| bool | scalar 1,024 | 283.0 | 86.0 | 3.29× faster |
| array equiv | 1,024 elements | 2,790.5 | 846.0 | 3.30× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,650.0 | 500.0 | 3.30× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 500.0 | 3.30× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 200.0 | 3.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,150.0 | 3.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,475.0 | 1,050.0 | 3.31× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| Output reuse: sum | 512 × 3, float64 | 6,795.0 | 2,050.0 | 3.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| Array method: all | 1,024 elements | 2,535.8 | 763.3 | 3.32× faster |
| array equiv | 3 elements | 2,102.0 | 632.0 | 3.33× faster |
| array equal | 3 elements | 1,645.0 | 494.5 | 3.33× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,730.0 | 520.0 | 3.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| sort | 3 elements, non-monotonic | 982.5 | 294.5 | 3.34× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,350.0 | 1,900.0 | 3.34× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,340.0 | 700.0 | 3.34× faster |
| moveaxis | 1 × 3 | 2,488.0 | 744.0 | 3.34× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,210.0 | 660.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| Output reuse: multiply | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| unique: return counts | 512 elements | 14,480.0 | 4,320.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,800.0 | 4,700.0 | 3.36× faster |
| squeeze | 1 × 3 | 377.0 | 112.0 | 3.37× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,150.0 | 3,900.0 | 3.37× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,450.0 | 430.0 | 3.37× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,800.0 | 830.0 | 3.37× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 400.0 | 3.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 400.0 | 3.38× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,318.9 | 389.8 | 3.38× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,600.0 | 4,600.0 | 3.39× faster |
| frombuffer.offset | 1,024 elements | 606.0 | 178.5 | 3.39× faster |
| array equal | 1,024 elements | 2,273.0 | 669.5 | 3.40× faster |
| fromiter | 1,024 elements | 17,316.5 | 5,096.5 | 3.40× faster |
| absolute | 3 elements | 425.2 | 125.1 | 3.40× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| vecdot | 1,024 elements | 1,018.5 | 298.5 | 3.41× faster |
| integer operator.absolute | 3 elements, int64 | 410.2 | 120.2 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 1,200.0 | 3.42× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,180.0 | 345.0 | 3.42× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,560.0 | 2,795.0 | 3.42× faster |
| arange | 3 elements | 481.8 | 140.8 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,900.0 | 4,050.0 | 3.43× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,610.0 | 760.0 | 3.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,440.0 | 710.0 | 3.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D vector addition | indexed row, tuple as right operand | 996.7 | 289.3 | 3.45× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 3,800.0 | 3.45× faster |
| count nonzero | 1,024 elements | 1,054.0 | 303.5 | 3.47× faster |
| Array method: prod | 1,024 elements | 1,915.0 | 551.0 | 3.48× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 7,835.6 | 2,231.2 | 3.51× faster |
| random.rand | 3 elements | 627.0 | 178.5 | 3.51× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,025.5 | 291.9 | 3.51× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 190.0 | 3.53× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 996.5 | 282.2 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,450.0 | 410.0 | 3.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| operator.floordiv | 1,024 elements | 7,970.6 | 2,248.1 | 3.55× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,660.0 | 750.0 | 3.55× faster |
| isclose | 1,024 elements | 20,130.5 | 5,663.0 | 3.55× faster |
| fliplr | 3 elements | 446.5 | 125.5 | 3.56× faster |
| Array method: min | 3 elements | 693.8 | 195.0 | 3.56× faster |
| random.uniform | 1,024 elements | 9,041.5 | 2,538.0 | 3.56× faster |
| Array method: sum | 1,024 elements | 961.6 | 269.9 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,500.0 | 4,350.0 | 3.56× faster |
| flatnonzero | 3 elements | 1,133.0 | 317.0 | 3.57× faster |
| Array protocol: reversed | 1,024 int64 elements | 30,805.0 | 8,603.3 | 3.58× faster |
| Array method: max | 3 elements | 699.5 | 195.1 | 3.59× faster |
| fliplr | 1,024 elements | 446.5 | 124.5 | 3.59× faster |
| integer add | 1,024 elements, int64 | 1,076.7 | 299.1 | 3.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,500.0 | 3.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 17,100.0 | 4,750.0 | 3.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,250.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,080.0 | 300.0 | 3.60× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,990.0 | 830.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,031.8 | 286.4 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 997.2 | 276.4 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 998.5 | 276.7 | 3.61× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,480.0 | 410.0 | 3.61× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,038.0 | 287.2 | 3.61× faster |
| moveaxis | 16 × 64 | 2,640.5 | 730.5 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,700.0 | 4,050.0 | 3.63× faster |
| vstack | 1,024 elements | 3,521.5 | 970.0 | 3.63× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 1,500.0 | 3.63× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,090.0 | 300.0 | 3.63× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,750.0 | 3,500.0 | 3.64× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,025.7 | 281.4 | 3.64× faster |
| column stack | 3 elements | 2,301.0 | 629.5 | 3.66× faster |
| cumsum | 1,024 elements | 4,325.5 | 1,183.0 | 3.66× faster |
| 2D vector addition | indexed row, tuple as left operand | 993.4 | 271.6 | 3.66× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,400.0 | 2,020.0 | 3.66× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,036.8 | 282.9 | 3.66× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 989.8 | 269.8 | 3.67× faster |
| ptp | 1,024 elements | 2,995.5 | 815.0 | 3.68× faster |
| Arguments: index range | 8 × 3, float64 | 2,300.0 | 625.0 | 3.68× faster |
| divmod | 3 elements | 1,108.3 | 300.8 | 3.68× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,900.0 | 1,600.0 | 3.69× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,140.0 | 580.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,013.8 | 274.7 | 3.69× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 3,600.0 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 998.1 | 269.5 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 8,825.0 | 2,380.0 | 3.71× faster |
| 3D vector negation | pre-existing rows | 428.3 | 115.5 | 3.71× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 14,100.0 | 3,800.0 | 3.71× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,850.0 | 4,000.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| ix  | 1,024 elements | 2,222.7 | 597.4 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,026.0 | 275.4 | 3.73× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,950.0 | 1,060.0 | 3.73× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 376.5 | 101.0 | 3.73× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,790.0 | 480.0 | 3.73× faster |
| linspace: dtype=bool | 512 samples | 7,760.0 | 2,080.0 | 3.73× faster |
| Array protocol: iter | 3 int64 elements | 578.0 | 154.9 | 3.73× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,002.9 | 268.6 | 3.73× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 3,800.0 | 3.74× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,780.0 | 1,010.0 | 3.74× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| linspace: endpoint=False | 512 samples | 5,525.0 | 1,470.0 | 3.76× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,295.0 | 610.0 | 3.76× faster |
| diff | 3 elements | 2,156.0 | 572.5 | 3.77× faster |
| amin | 1,024 elements | 1,562.6 | 414.8 | 3.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,350.0 | 3,800.0 | 3.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 450.0 | 3.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| Output reuse: equal | 8 × 3, float64 | 680.0 | 180.0 | 3.78× faster |
| Output reuse: not equal | 8 × 3, float64 | 680.0 | 180.0 | 3.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,855.0 | 1,020.0 | 3.78× faster |
| diag | 3 elements | 1,348.0 | 356.5 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,250.0 | 3,500.0 | 3.79× faster |
| Array protocol: iter | 1,024 int64 elements | 31,033.0 | 8,190.4 | 3.79× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,905.0 | 3,380.0 | 3.82× faster |
| diag | 32 elements | 1,744.0 | 456.0 | 3.82× faster |
| linspace: retstep=True | 512 samples | 6,585.0 | 1,720.0 | 3.83× faster |
| ix  | 3 elements | 2,209.2 | 576.3 | 3.83× faster |
| trace | 32 × 32 | 1,315.0 | 343.0 | 3.83× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,190.0 | 310.0 | 3.84× faster |
| clip | 1,024 elements | 2,902.5 | 756.0 | 3.84× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,690.0 | 440.0 | 3.84× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,645.0 | 1,730.0 | 3.84× faster |
| vstack | 3 elements | 2,558.5 | 666.0 | 3.84× faster |
| identity | 2 × 2 | 1,720.0 | 446.5 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,500.0 | 3,500.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| 2D vector negation | pre-existing rows | 445.0 | 115.0 | 3.87× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,550.0 | 400.0 | 3.88× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,755.0 | 710.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,550.0 | 4,000.0 | 3.89× faster |
| intp | scalar 3 | 338.5 | 87.0 | 3.89× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,035.0 | 265.5 | 3.90× faster |
| eye | 2 × 2 | 1,447.5 | 369.0 | 3.92× faster |
| Output reuse: positive | 512 × 3, float64 | 1,060.0 | 270.0 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,750.0 | 3,500.0 | 3.93× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,750.0 | 4,000.0 | 3.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,520.0 | 640.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 1,750.0 | 3.94× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,425.0 | 1,120.0 | 3.95× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,620.0 | 410.0 | 3.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,310.0 | 1,090.0 | 3.95× faster |
| int64 | scalar 3 | 338.5 | 85.5 | 3.96× faster |
| int64 | scalar 1,024 | 338.5 | 85.5 | 3.96× faster |
| amax | 1,024 elements | 1,507.4 | 380.7 | 3.96× faster |
| Output reuse: clip | 8 × 3, float64 | 2,340.0 | 590.0 | 3.97× faster |
| searchsorted | 1,024 elements | 15,426.0 | 3,877.5 | 3.98× faster |
| 2D vector addition | existing row, tuple as right operand | 781.2 | 195.7 | 3.99× faster |
| intp | scalar 1,024 | 341.5 | 85.5 | 3.99× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,355.0 | 1,090.0 | 4.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 2,000.0 | 500.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 400.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| allclose | 1,024 elements | 22,385.0 | 5,596.0 | 4.00× faster |
| unique: return index | 512 elements | 16,985.0 | 4,230.0 | 4.02× faster |
| arange | 1,024 elements | 828.8 | 206.1 | 4.02× faster |
| 2D vector subtraction | existing row, tuple as right operand | 780.2 | 193.8 | 4.03× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 771.6 | 191.5 | 4.03× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,750.0 | 3,900.0 | 4.04× faster |
| distance | 1,024 elements | 3,067.7 | 758.4 | 4.04× faster |
| take | 3 elements | 1,081.5 | 267.0 | 4.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 5,200.0 | 4.06× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 5,200.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 886.0 | 218.1 | 4.06× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,220.0 | 300.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| Arguments: searchsorted right | 8 elements | 1,100.0 | 270.0 | 4.07× faster |
| Array method: any | 3 elements | 1,455.0 | 357.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,300.0 | 4.08× faster |
| identity | 32 × 32 | 2,267.0 | 556.0 | 4.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 5,100.0 | 4.08× faster |
| Arguments: take clip | 8 × 3, float64 | 1,225.0 | 300.0 | 4.08× faster |
| 3D vector addition | existing row, tuple as right operand | 817.3 | 200.1 | 4.08× faster |
| stack | 1,024 elements | 3,406.7 | 832.8 | 4.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 5,100.0 | 4.10× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,725.0 | 2,370.0 | 4.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,600.0 | 3,800.0 | 4.11× faster |
| ravel multi index | 3 elements | 1,124.5 | 273.0 | 4.12× faster |
| trace | 1 × 3 | 1,264.0 | 306.5 | 4.12× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 400.0 | 4.12× faster |
| positive | 1,024 elements | 832.0 | 201.3 | 4.13× faster |
| 2D vector subtraction | existing row, tuple as left operand | 779.3 | 188.5 | 4.13× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,500.0 | 5,200.0 | 4.13× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 5,100.0 | 4.14× faster |
| around | 1,024 elements | 1,759.0 | 425.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 2,500.0 | 4.16× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 767.3 | 184.3 | 4.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,250.0 | 300.0 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 823.9 | 197.6 | 4.17× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| 2D vector addition | existing row, tuple as left operand | 781.9 | 186.5 | 4.19× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 821.4 | 195.3 | 4.21× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 786.6 | 186.6 | 4.22× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,475.0 | 1,060.0 | 4.22× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,800.0 | 900.0 | 4.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 760.0 | 180.0 | 4.22× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,270.0 | 300.0 | 4.23× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,200.0 | 1,700.0 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as left operand | 816.7 | 192.7 | 4.24× faster |
| isneginf | 1,024 elements | 2,721.0 | 641.0 | 4.24× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,200.0 | 3,100.0 | 4.26× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 767.6 | 179.9 | 4.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 815.1 | 190.6 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,300.0 | 1,700.0 | 4.29× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 811.9 | 188.6 | 4.30× faster |
| broadcast arrays | 3 elements | 1,504.0 | 349.0 | 4.31× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 1,600.0 | 4.31× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,380.0 | 320.0 | 4.31× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,200.0 | 1,200.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| rollaxis | 16 × 64 | 795.5 | 183.5 | 4.34× faster |
| 3D vector addition | existing row, tuple as left operand | 825.7 | 190.0 | 4.35× faster |
| meshgrid | two 32-element vectors | 14,290.5 | 3,286.5 | 4.35× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,785.0 | 1,560.0 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| cross | 1,024 × 3 | 27,678.0 | 6,333.2 | 4.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 1,600.0 | 4.38× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 800.0 | 4.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,200.0 | 2,100.0 | 4.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,315.0 | 300.0 | 4.38× faster |
| rollaxis | 1 × 3 | 825.0 | 188.0 | 4.39× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 3,950.0 | 900.0 | 4.39× faster |
| Output reuse: less | 8 × 3, float64 | 790.0 | 180.0 | 4.39× faster |
| broadcast arrays | 1,024 elements | 1,536.0 | 349.0 | 4.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,500.0 | 5,100.0 | 4.41× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,250.0 | 3,000.0 | 4.42× faster |
| integer operator.add | 1,024 elements, int64 | 1,242.7 | 280.8 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 8,950.0 | 2,015.0 | 4.44× faster |
| integer positive | 1,024 elements, int64 | 913.8 | 205.7 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 450.0 | 4.44× faster |
| Output reuse: greater | 8 × 3, float64 | 800.0 | 180.0 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 818.5 | 183.7 | 4.46× faster |
| diff | 1,024 elements | 3,057.0 | 685.5 | 4.46× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 650.0 | 4.46× faster |
| rad2deg | 1,024 elements | 1,956.0 | 438.0 | 4.47× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,585.0 | 2,370.0 | 4.47× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,150.0 | 1,600.0 | 4.47× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 850.0 | 190.0 | 4.47× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,120.0 | 1,590.0 | 4.48× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,500.0 | 4,800.0 | 4.48× faster |
| vecdot | 3 elements | 855.5 | 190.5 | 4.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,600.0 | 5,700.0 | 4.49× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,500.0 | 4.53× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 1,600.0 | 4.56× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| degrees | 1,024 elements | 1,977.1 | 432.3 | 4.57× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,830.0 | 400.0 | 4.58× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,430.0 | 530.0 | 4.58× faster |
| Output reuse: less equal | 8 × 3, float64 | 780.0 | 170.0 | 4.59× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,100.0 | 2,200.0 | 4.59× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,500.0 | 4.60× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,765.0 | 600.0 | 4.61× faster |
| determinant | 32 × 32 | 10,525.0 | 2,277.6 | 4.62× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,750.0 | 4,700.0 | 4.63× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,950.0 | 1,500.0 | 4.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| all | 1,024 elements | 3,056.2 | 658.4 | 4.64× faster |
| full like | 3 elements | 1,202.5 | 259.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 1,550.0 | 4.65× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 1,500.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 600.0 | 4.67× faster |
| full | 3 elements | 917.0 | 196.5 | 4.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 48,100.0 | 10,300.0 | 4.67× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,825.0 | 1,665.0 | 4.70× faster |
| expand dims | 1,024 elements | 1,589.0 | 338.0 | 4.70× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,790.0 | 380.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,200.0 | 1,100.0 | 4.73× faster |
| expand dims | 3 elements | 1,596.0 | 337.5 | 4.73× faster |
| Output reuse: greater equal | 8 × 3, float64 | 805.0 | 170.0 | 4.74× faster |
| round | 1,024 elements | 1,521.1 | 320.5 | 4.75× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| linalg.det | 32 × 32 | 10,811.0 | 2,275.6 | 4.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,250.0 | 1,100.0 | 4.77× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,580.0 | 750.0 | 4.77× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 1,400.0 | 4.79× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,490.0 | 310.0 | 4.81× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 10,100.0 | 2,100.0 | 4.81× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,700.0 | 350.0 | 4.86× faster |
| prod | 1,024 elements | 2,602.0 | 535.0 | 4.86× faster |
| integer true divide | 3 elements, int64 | 1,013.3 | 207.8 | 4.88× faster |
| interp | 3 elements | 1,051.5 | 215.0 | 4.89× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,470.0 | 300.0 | 4.90× faster |
| interp.unordered | 3 elements | 981.0 | 200.0 | 4.91× faster |
| integer divide | 3 elements, int64 | 1,017.6 | 207.4 | 4.91× faster |
| integer operator.positive | 1,024 elements, int64 | 927.9 | 188.4 | 4.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,450.0 | 700.0 | 4.93× faster |
| stack | 3 elements | 2,548.5 | 516.0 | 4.94× faster |
| Output reuse: right shift | 8 × 3, int64 | 890.0 | 180.0 | 4.94× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,800.0 | 4,400.0 | 4.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,800.0 | 4,600.0 | 4.96× faster |
| outer | 1,024 elements | 16,554.5 | 3,330.0 | 4.97× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,990.0 | 400.0 | 4.97× faster |
| flatnonzero | 1,024 elements | 5,177.0 | 1,039.5 | 4.98× faster |
| broadcast shapes | 3 elements | 1,373.0 | 275.5 | 4.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,100.0 | 5.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| nonzero | 1,024 elements | 4,660.0 | 929.5 | 5.01× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,370.0 | 670.0 | 5.03× faster |
| broadcast shapes | 1,024 elements | 1,426.5 | 283.5 | 5.03× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,230.0 | 640.0 | 5.05× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,550.0 | 900.0 | 5.06× faster |
| broadcast to | 3 elements | 2,356.0 | 466.0 | 5.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,600.0 | 1,700.0 | 5.06× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,050.0 | 800.0 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,550.0 | 700.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| isposinf | 1,024 elements | 3,401.5 | 670.0 | 5.08× faster |
| full | 1,024 elements | 1,227.0 | 241.5 | 5.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| Output reuse: std | 512 × 3, float64 | 29,210.0 | 5,730.0 | 5.10× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| full like | 1,024 elements | 1,544.5 | 302.0 | 5.11× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 2,300.0 | 5.13× faster |
| right shift | 1,024 elements | 1,977.7 | 385.1 | 5.14× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,400.0 | 5.14× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,400.0 | 5.14× faster |
| Output reuse: radians | 512 × 3, float64 | 2,520.0 | 490.0 | 5.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 13,900.0 | 2,700.0 | 5.15× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| Output reuse: left shift | 8 × 3, int64 | 880.0 | 170.0 | 5.18× faster |
| matmul | 3 elements | 994.4 | 191.7 | 5.19× faster |
| broadcast to | 1,024 elements | 2,475.5 | 476.5 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,660.0 | 510.0 | 5.22× faster |
| Arguments: var correction | 512 × 3, float64 | 28,190.0 | 5,395.0 | 5.23× faster |
| Output reuse: stack | 8 × 3, float64 | 3,190.0 | 610.0 | 5.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,050.0 | 200.0 | 5.25× faster |
| where | 3 elements | 946.7 | 179.8 | 5.27× faster |
| argmax | 3 elements | 1,056.0 | 200.5 | 5.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 9,000.0 | 1,700.0 | 5.29× faster |
| Output reuse: var | 512 × 3, float64 | 28,100.0 | 5,300.0 | 5.30× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,500.0 | 1,600.0 | 5.31× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,800.0 | 5.32× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 2,800.0 | 5.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,725.0 | 700.0 | 5.32× faster |
| Array protocol: repr | 1,024 int64 elements | 31,380.0 | 5,884.9 | 5.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 300.0 | 5.33× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,275.0 | 5,480.0 | 5.34× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,535.0 | 660.0 | 5.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,810.0 | 710.0 | 5.37× faster |
| Arguments: std correction | 512 × 3, float64 | 28,700.0 | 5,340.0 | 5.37× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,580.0 | 480.0 | 5.38× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,300.0 | 5.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,000.0 | 3,900.0 | 5.38× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 8,100.0 | 1,500.0 | 5.40× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,600.0 | 4,000.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,800.0 | 3,100.0 | 5.42× faster |
| fabs | 1,024 elements | 2,726.5 | 501.5 | 5.44× faster |
| integer operator.true divide | 3 elements, int64 | 988.5 | 181.5 | 5.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,800.0 | 4,000.0 | 5.45× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,260.0 | 5,180.0 | 5.46× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,320.0 | 5,370.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 1,300.0 | 5.46× faster |
| Arguments: take clip | 512 × 3, float64 | 6,070.0 | 1,110.0 | 5.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,450.0 | 4,100.0 | 5.48× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,525.0 | 13,605.0 | 5.48× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,165.0 | 1,670.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,750.0 | 500.0 | 5.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 1,300.0 | 5.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise or | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| in-place right shift | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| Output reuse: stack | 512 × 3, float64 | 7,440.0 | 1,350.0 | 5.51× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,050.0 | 4,000.0 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 22,100.0 | 4,000.0 | 5.53× faster |
| hypot | 1,024 elements | 5,131.0 | 927.7 | 5.53× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,590.0 | 5,145.0 | 5.56× faster |
| integer operator.matmul | 3 elements, int64 | 873.4 | 157.0 | 5.56× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,910.0 | 520.0 | 5.60× faster |
| Output reuse: mean | 512 × 3, float64 | 10,525.0 | 1,880.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,205.0 | 750.0 | 5.61× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,220.0 | 1,105.0 | 5.63× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,140.0 | 3,040.0 | 5.64× faster |
| Array method: mean | 1,024 elements | 2,927.5 | 519.0 | 5.64× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,120.0 | 730.0 | 5.64× faster |
| hstack | 1,024 elements | 2,551.0 | 451.4 | 5.65× faster |
| argsort | 3 elements, non-monotonic | 1,248.0 | 220.5 | 5.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 600.0 | 5.67× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,900.0 | 2,800.0 | 5.68× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,325.0 | 12,030.0 | 5.68× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,100.0 | 2,300.0 | 5.70× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,850.0 | 500.0 | 5.70× faster |
| repeat | 3 elements | 1,151.5 | 202.0 | 5.70× faster |
| operator.right shift | 1,024 elements | 2,054.4 | 360.1 | 5.71× faster |
| repeat | 1,024 elements | 7,047.5 | 1,234.0 | 5.71× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,520.0 | 13,205.0 | 5.72× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,345.0 | 410.0 | 5.72× faster |
| interp | 1,024 elements | 8,065.0 | 1,406.5 | 5.73× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,550.0 | 12,120.0 | 5.74× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,355.0 | 410.0 | 5.74× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,800.0 | 5.75× faster |
| argmin | 3 elements | 1,099.0 | 191.0 | 5.75× faster |
| searchsorted | 3 elements | 1,177.5 | 204.0 | 5.77× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,700.0 | 5.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,150.0 | 2,090.0 | 5.81× faster |
| left shift | 1,024 elements | 1,546.4 | 264.4 | 5.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 2,800.0 | 5.86× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,100.0 | 700.0 | 5.86× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,680.0 | 3,185.0 | 5.86× faster |
| sum | 1,024 elements | 1,731.9 | 294.8 | 5.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 10,000.0 | 1,700.0 | 5.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 900.0 | 5.89× faster |
| std | 1,024 elements | 12,876.5 | 2,183.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,900.0 | 1,000.0 | 5.90× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,000.0 | 5.90× faster |
| Arguments: unique equal nan | 512 elements | 14,205.0 | 2,400.0 | 5.92× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,170.0 | 3,575.0 | 5.92× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,550.0 | 1,600.0 | 5.97× faster |
| random.randint | 1,024 elements | 12,161.5 | 2,029.0 | 5.99× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 300.0 | 6.00× faster |
| 2D vector cross product | pre-existing rows | 478.2 | 79.4 | 6.02× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,250.0 | 1,200.0 | 6.04× faster |
| Array method: sum | 3 elements | 681.4 | 112.7 | 6.05× faster |
| array | 1,024 elements | 36,665.5 | 6,056.5 | 6.05× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,300.0 | 1,700.0 | 6.06× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,050.0 | 1,650.0 | 6.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 3,300.0 | 6.09× faster |
| meshgrid | two 3-element vectors | 12,536.5 | 2,056.0 | 6.10× faster |
| around | 3 elements | 1,201.5 | 197.0 | 6.10× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,910.0 | 1,130.0 | 6.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,800.0 | 1,600.0 | 6.13× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 26,050.0 | 4,250.0 | 6.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,800.0 | 2,900.0 | 6.14× faster |
| array split | 1,024 elements | 7,434.5 | 1,208.5 | 6.15× faster |
| zeros like: dtype=bool | 8 elements | 1,200.0 | 195.0 | 6.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,170.0 | 190.0 | 6.16× faster |
| split | 1,024 elements | 8,106.5 | 1,315.0 | 6.16× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,800.0 | 6.18× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,270.0 | 690.0 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 900.0 | 6.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,312.0 | 3,424.5 | 6.22× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,650.0 | 900.0 | 6.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 10,050.0 | 1,600.0 | 6.28× faster |
| array split | 3 elements | 6,493.5 | 1,033.5 | 6.28× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,000.0 | 2,700.0 | 6.30× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,900.0 | 3,000.0 | 6.30× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,100.0 | 1,600.0 | 6.31× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 900.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| split | 3 elements | 7,198.5 | 1,133.5 | 6.35× faster |
| Output reuse: floor divide | 512 × 3, float64 | 22,875.0 | 3,600.0 | 6.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 900.0 | 6.44× faster |
| zeros like: dtype=bool | 512 elements | 1,290.0 | 200.0 | 6.45× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,350.0 | 1,600.0 | 6.47× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,700.0 | 3,200.0 | 6.47× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,186.5 | 4,043.5 | 6.48× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,930.0 | 1,070.0 | 6.48× faster |
| operator.left shift | 1,024 elements | 1,674.7 | 258.5 | 6.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,560.0 | 240.0 | 6.50× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,555.0 | 2,840.0 | 6.53× faster |
| radians | 1,024 elements | 1,935.9 | 295.5 | 6.55× faster |
| zeros like: dtype=int | 8 elements | 1,180.0 | 180.0 | 6.56× faster |
| operator.matmul | 3 elements | 926.0 | 141.0 | 6.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,700.0 | 4,200.0 | 6.60× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,800.0 | 6.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,300.0 | 800.0 | 6.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 1,900.0 | 6.63× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,300.0 | 2,600.0 | 6.65× faster |
| argwhere | 1,024 elements | 7,634.1 | 1,139.4 | 6.70× faster |
| Output reuse: prod | 512 × 3, float64 | 6,170.0 | 920.0 | 6.71× faster |
| ravel multi index | 1,024 elements | 6,267.5 | 932.5 | 6.72× faster |
| zeros like: dtype=float | 8 elements | 1,210.0 | 180.0 | 6.72× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,325.0 | 940.0 | 6.73× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,060.0 | 900.0 | 6.73× faster |
| deg2rad | 1,024 elements | 1,956.3 | 290.3 | 6.74× faster |
| Array method: mean | 3 elements | 2,457.0 | 364.0 | 6.75× faster |
| nansum | 1,024 elements, finite/NaN | 10,185.0 | 1,506.5 | 6.76× faster |
| zeros like: dtype=int | 512 elements | 1,420.0 | 210.0 | 6.76× faster |
| Array method: all | 3 elements | 1,333.1 | 196.8 | 6.77× faster |
| zeros like: dtype=float | 512 elements | 1,380.0 | 200.0 | 6.90× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,470.0 | 500.0 | 6.94× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,060.0 | 440.0 | 6.95× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,060.0 | 440.0 | 6.95× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,800.0 | 2,700.0 | 6.96× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| Output reuse: vecdot | 512 × 3, float64 | 5,995.0 | 840.0 | 7.14× faster |
| ones | 1,024 elements | 1,333.2 | 186.8 | 7.14× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,740.0 | 800.0 | 7.18× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,495.0 | 4,800.0 | 7.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,805.0 | 660.0 | 7.28× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,945.0 | 540.0 | 7.31× faster |
| Arguments: unique options | 512 elements | 32,920.0 | 4,505.0 | 7.31× faster |
| Array method: any | 1,024 elements | 2,673.5 | 364.5 | 7.33× faster |
| cos | 1,024 elements | 4,329.2 | 589.0 | 7.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 23,900.0 | 3,250.0 | 7.35× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 9,600.0 | 1,300.0 | 7.38× faster |
| ones like | 1,024 elements | 1,781.0 | 238.0 | 7.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,500.0 | 600.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| sin | 1,024 elements | 4,052.9 | 540.2 | 7.50× faster |
| Output reuse: amin | 8 × 3, float64 | 2,410.0 | 320.0 | 7.53× faster |
| inner | 3 elements | 1,008.0 | 133.5 | 7.55× faster |
| Output reuse: argmax | 512 × 3, float64 | 5,985.0 | 790.0 | 7.58× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,400.0 | 1,900.0 | 7.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,580.0 | 340.0 | 7.59× faster |
| Output reuse: amax | 8 × 3, float64 | 2,430.0 | 320.0 | 7.59× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,245.0 | 820.0 | 7.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 400.0 | 7.62× faster |
| prod | 3 elements | 1,418.5 | 186.0 | 7.63× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,200.0 | 3,300.0 | 7.64× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,600.0 | 600.0 | 7.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 350.0 | 7.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,100.0 | 400.0 | 7.75× faster |
| round | 3 elements | 1,061.3 | 136.4 | 7.78× faster |
| zeros like | 1,024 elements | 1,402.9 | 178.9 | 7.84× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,180.0 | 400.0 | 7.95× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,110.0 | 265.0 | 7.96× faster |
| cumsum | 3 elements | 1,612.5 | 202.5 | 7.96× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,270.0 | 410.0 | 7.98× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,995.0 | 250.0 | 7.98× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,400.0 | 3,300.0 | 8.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,210.0 | 650.0 | 8.02× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,700.0 | 3,200.0 | 8.03× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,720.0 | 960.0 | 8.04× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,610.0 | 570.0 | 8.09× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,170.0 | 390.0 | 8.13× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,700.0 | 1,800.0 | 8.17× faster |
| isneginf | 3 elements | 1,528.0 | 185.0 | 8.26× faster |
| random.uniform | 3 elements | 1,898.5 | 229.0 | 8.29× faster |
| ones | 3 elements | 1,007.9 | 121.4 | 8.30× faster |
| indices | 2 × 2 | 2,908.0 | 350.0 | 8.31× faster |
| Output reuse: prod | 8 × 3, float64 | 2,080.0 | 250.0 | 8.32× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 350.0 | 8.43× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,150.0 | 610.0 | 8.44× faster |
| Output reuse: sum | 8 × 3, float64 | 2,210.0 | 260.0 | 8.50× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,905.0 | 570.0 | 8.61× faster |
| outer | 3 elements | 2,181.0 | 252.0 | 8.65× faster |
| Arguments: interp period | 8 elements | 11,000.0 | 1,270.0 | 8.66× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 450.0 | 8.67× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 335,510.0 | 38,035.0 | 8.82× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,130.0 | 240.0 | 8.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,870.0 | 210.0 | 8.90× faster |
| mean | 1,024 elements | 3,485.5 | 390.0 | 8.94× faster |
| linspace | 1,024 elements | 6,819.5 | 761.6 | 8.95× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 300.0 | 9.00× faster |
| any | 3 elements | 2,170.0 | 240.5 | 9.02× faster |
| zeros like | 3 elements | 1,113.0 | 122.3 | 9.10× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,640.0 | 180.0 | 9.11× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 500.0 | 9.20× faster |
| hstack | 3 elements | 1,825.4 | 197.1 | 9.26× faster |
| clip | 3 elements | 2,276.4 | 245.7 | 9.26× faster |
| diagflat | 32 elements | 5,165.5 | 552.0 | 9.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,715.0 | 610.0 | 9.37× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 500.0 | 9.40× faster |
| ptp | 3 elements | 2,436.5 | 258.5 | 9.43× faster |
| amax | 3 elements | 1,247.5 | 131.3 | 9.50× faster |
| dot | 3 elements | 799.6 | 83.7 | 9.55× faster |
| 3D vector dot product | pre-existing rows | 768.0 | 79.8 | 9.62× faster |
| amin | 3 elements | 1,262.4 | 130.6 | 9.67× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,850.0 | 500.0 | 9.70× faster |
| 2D vector dot product | pre-existing rows | 767.1 | 78.9 | 9.72× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,900.0 | 400.0 | 9.75× faster |
| tile | 1,024 elements | 3,546.5 | 363.5 | 9.76× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,760.0 | 590.0 | 9.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 2,150.0 | 220.0 | 9.77× faster |
| Output reuse: all | 512 × 3, float64 | 9,205.0 | 940.0 | 9.79× faster |
| interp.periodic | 3 elements | 12,004.5 | 1,212.0 | 9.90× faster |
| Output reuse: logical and | 8 × 3, float64 | 2,180.0 | 220.0 | 9.91× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,000.0 | 400.0 | 10.00× faster |
| unique: return index | 8 elements | 6,210.0 | 620.0 | 10.02× faster |
| tan | 1,024 elements | 5,917.3 | 586.3 | 10.09× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,300.0 | 2,400.0 | 10.12× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,465.0 | 440.0 | 10.15× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,400.0 | 2,400.0 | 10.17× faster |
| Output reuse: take | 512 × 3, float64 | 5,920.0 | 580.0 | 10.21× faster |
| Output reuse: all | 8 × 3, float64 | 2,455.0 | 240.0 | 10.23× faster |
| ones like | 3 elements | 1,919.5 | 186.0 | 10.32× faster |
| cumprod | 3 elements | 1,476.7 | 141.1 | 10.47× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,700.0 | 5,410.0 | 10.48× faster |
| diagflat | 3 elements | 4,613.5 | 439.5 | 10.50× faster |
| sum | 3 elements | 1,405.6 | 133.7 | 10.51× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,810.0 | 550.0 | 10.56× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,590.0 | 150.0 | 10.60× faster |
| isposinf | 3 elements | 1,994.5 | 188.0 | 10.61× faster |
| linspace: dtype=int64 | 8 samples | 7,225.0 | 680.0 | 10.62× faster |
| Output reuse: take | 8 × 3, float64 | 2,130.0 | 200.0 | 10.65× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,145.0 | 5,355.0 | 10.67× faster |
| arccos | 1,024 elements | 6,292.0 | 587.3 | 10.71× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,115.0 | 1,870.0 | 10.76× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,815.0 | 540.0 | 10.77× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,370.0 | 220.0 | 10.77× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,100.0 | 2,400.0 | 10.88× faster |
| Output reuse: logical or | 8 × 3, float64 | 2,180.0 | 200.0 | 10.90× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,345.0 | 1,860.0 | 10.94× faster |
| Output reuse: any | 8 × 3, float64 | 2,520.0 | 230.0 | 10.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 24,580.0 | 2,230.0 | 11.02× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,765.0 | 5,420.0 | 11.03× faster |
| unique with inverse indices | 512 elements, float64, reversed | 28,750.0 | 2,600.0 | 11.06× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,365.0 | 5,505.0 | 11.15× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,660.0 | 595.0 | 11.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,300.0 | 4,700.0 | 11.34× faster |
| linspace: dtype=float64 | 8 samples | 6,240.0 | 550.0 | 11.35× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,670.0 | 5,190.0 | 11.50× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 61,485.0 | 5,295.0 | 11.61× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 56,800.0 | 4,850.0 | 11.71× faster |
| unique: axis=0, return counts | 512 × 2 | 262,215.0 | 22,110.0 | 11.86× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,995.0 | 420.0 | 11.89× faster |
| squared length | 3 elements | 869.2 | 72.2 | 12.04× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,940.0 | 410.0 | 12.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,000.0 | 1,400.0 | 12.14× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 62,425.0 | 5,110.0 | 12.22× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,950.0 | 240.0 | 12.29× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,400.0 | 1,400.0 | 12.43× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,250.0 | 1,465.0 | 12.46× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 62,115.0 | 4,950.0 | 12.55× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,520.0 | 200.0 | 12.60× faster |
| 2D vector squared length | pre-existing rows | 859.1 | 68.1 | 12.62× faster |
| 3D vector squared length | pre-existing rows | 867.1 | 68.7 | 12.62× faster |
| linspace: dtype=bool | 8 samples | 7,325.0 | 580.0 | 12.63× faster |
| nansum | 3 elements, finite/NaN | 4,552.0 | 357.0 | 12.75× faster |
| unique: axis=0, return index | 512 × 2 | 282,670.0 | 22,100.0 | 12.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 15,600.0 | 1,200.0 | 13.00× faster |
| linspace: endpoint=False | 8 samples | 5,100.0 | 390.0 | 13.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 15,700.0 | 1,200.0 | 13.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 11,800.0 | 900.0 | 13.11× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,300.0 | 1,700.0 | 13.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,810.0 | 290.0 | 13.14× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 11,900.0 | 900.0 | 13.22× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,320.0 | 550.0 | 13.31× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,730.0 | 280.0 | 13.32× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 300,605.0 | 22,450.0 | 13.39× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 23,000.0 | 1,700.0 | 13.53× faster |
| mean | 3 elements | 2,968.5 | 218.5 | 13.59× faster |
| Output reuse: isposinf | 8 × 3, float64 | 2,040.0 | 150.0 | 13.60× faster |
| unravel index | 1,024 elements | 15,412.0 | 1,130.0 | 13.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,350.0 | 1,050.0 | 13.67× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 16,800.0 | 1,200.0 | 14.00× faster |
| linspace: retstep=True | 8 samples | 5,800.0 | 410.0 | 14.15× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,700.0 | 400.0 | 14.25× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,200.0 | 14.42× faster |
| any | 1,024 elements | 3,498.5 | 241.5 | 14.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,800.0 | 400.0 | 14.50× faster |
| tile | 3 elements | 3,028.0 | 206.5 | 14.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 1,000.0 | 14.70× faster |
| all | 3 elements | 2,154.2 | 146.3 | 14.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 17,000.0 | 1,150.0 | 14.78× faster |
| random.seed | seed value | 1,443.5 | 97.0 | 14.88× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,900.0 | 1,000.0 | 14.90× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 1,200.0 | 14.92× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,770.0 | 250.0 | 15.08× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,340.0 | 3,980.0 | 15.16× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,825.0 | 4,000.0 | 15.21× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,845.0 | 3,910.0 | 15.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,600.0 | 1,000.0 | 15.60× faster |
| distance | 3 elements | 2,224.3 | 142.0 | 15.66× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,415.0 | 3,900.0 | 15.75× faster |
| 3D vector distance | pre-existing rows | 2,152.5 | 135.6 | 15.87× faster |
| linalg.norm | 3 elements | 1,496.2 | 93.9 | 15.93× faster |
| determinant | 3 × 3 | 2,866.6 | 175.7 | 16.32× faster |
| 2D vector distance | pre-existing rows | 2,174.7 | 132.8 | 16.38× faster |
| 3D vector length (norm) | pre-existing rows | 1,471.2 | 89.2 | 16.49× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,315.0 | 200.0 | 16.57× faster |
| 2D vector length (norm) | pre-existing rows | 1,478.8 | 88.0 | 16.80× faster |
| linalg.det | 3 × 3 | 2,922.4 | 173.1 | 16.88× faster |
| roll | 1,024 elements | 9,690.5 | 573.0 | 16.91× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,425.0 | 970.0 | 16.93× faster |
| argwhere | 3 elements | 2,634.3 | 154.5 | 17.05× faster |
| squared distance | 3 elements | 1,506.5 | 87.6 | 17.20× faster |
| random.randint | 3 elements | 4,851.0 | 282.0 | 17.20× faster |
| unique | 1,024 elements | 13,601.0 | 779.7 | 17.44× faster |
| 3D vector squared distance | pre-existing rows | 1,466.4 | 83.4 | 17.58× faster |
| 2D vector squared distance | pre-existing rows | 1,452.5 | 81.6 | 17.80× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,550.0 | 800.0 | 18.19× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 4,220.0 | 230.0 | 18.35× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,700.0 | 800.0 | 18.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| Output reuse: mean | 8 × 3, float64 | 5,200.0 | 280.0 | 18.57× faster |
| Output reuse: any | 512 × 3, float64 | 8,805.0 | 470.0 | 18.73× faster |
| roll | 3 elements | 8,514.0 | 451.0 | 18.88× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,200.0 | 800.0 | 19.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 800.0 | 19.25× faster |
| normalize | 3 elements | 2,500.2 | 129.5 | 19.31× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,550.0 | 800.0 | 19.44× faster |
| nanmax | 3 elements, finite/NaN | 3,020.5 | 154.5 | 19.55× faster |
| nanmin | 3 elements, finite/NaN | 3,092.0 | 155.5 | 19.88× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,325.0 | 2,850.0 | 20.11× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,685.0 | 3,700.0 | 20.19× faster |
| unique: return counts | 8 elements | 11,190.0 | 550.0 | 20.35× faster |
| 3D vector normalization | pre-existing rows | 2,500.0 | 122.5 | 20.41× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,750.0 | 750.0 | 21.00× faster |
| 2D vector normalization | pre-existing rows | 2,542.3 | 118.3 | 21.49× faster |
| linspace | 3 elements | 5,502.2 | 250.5 | 21.96× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,200.0 | 600.0 | 22.00× faster |
| Output reuse: var | 8 × 3, float64 | 12,565.0 | 570.0 | 22.04× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,420.0 | 200.0 | 22.10× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,670.0 | 2,550.0 | 22.22× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,540.0 | 920.0 | 22.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,235.0 | 2,510.0 | 22.40× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,030.0 | 3,650.0 | 22.47× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,550.0 | 600.0 | 22.58× faster |
| Output reuse: std | 8 × 3, float64 | 13,020.0 | 570.0 | 22.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 13,800.0 | 600.0 | 23.00× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 57,930.0 | 2,500.0 | 23.17× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,835.0 | 3,570.0 | 23.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 14,050.0 | 600.0 | 23.42× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,880.0 | 3,250.0 | 23.66× faster |
| Arguments: unique equal nan | 8 elements | 10,245.0 | 425.0 | 24.11× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,265.0 | 460.0 | 24.49× faster |
| Arguments: var correction | 8 × 3, float64 | 10,840.0 | 440.0 | 24.64× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,470.0 | 260.0 | 24.88× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,950.0 | 600.0 | 24.92× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,950.0 | 600.0 | 24.92× faster |
| Arguments: unique options | 8 elements | 19,375.0 | 760.0 | 25.49× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,565.0 | 450.0 | 25.70× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,900.0 | 500.0 | 25.80× faster |
| Array protocol: contains | 3 int64 elements | 1,758.4 | 65.1 | 27.01× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,175.0 | 410.0 | 27.26× faster |
| Arguments: std correction | 8 × 3, float64 | 11,405.0 | 400.0 | 28.51× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,540.0 | 395.0 | 29.22× faster |
| unique | 3 elements | 8,300.0 | 258.5 | 32.11× faster |
| std | 3 elements | 10,494.5 | 298.0 | 35.22× faster |
| isclose | 3 elements | 15,639.5 | 427.0 | 36.63× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,095.0 | 930.0 | 47.41× faster |
| unique: axis=0, return index | 8 × 2 | 36,375.0 | 650.0 | 55.96× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,735.0 | 920.0 | 58.41× faster |
| unique: axis=0, return counts | 8 × 2 | 42,075.0 | 660.0 | 63.75× faster |
| allclose | 3 elements | 17,560.0 | 267.5 | 65.64× faster |
| cross | 3 elements | 18,055.0 | 136.9 | 131.88× faster |
| 3D vector cross product | pre-existing rows | 17,767.0 | 131.4 | 135.21× faster |
| Array protocol: repr | 3 int64 elements | 20,875.0 | 98.3 | 212.36× faster |
| coplanar | 4 points | 23,381.5 | 66.5 | 351.60× faster |
| coplanar | 1,024 points | 1,497,314.0 | 2,053.5 | 729.15× faster |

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
