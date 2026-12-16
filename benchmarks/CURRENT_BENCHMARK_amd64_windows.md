# nvarray full benchmark (amd64, windows)

**2026-12-16 04:59 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1989/1997**
Median nvarray vs NumPy: **3.34× faster** · Average nvarray vs NumPy: **5.43× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 10,295.0 | 12,725.0 | 1.24× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 96.5 | 1.05× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 27,840.0 | 28,880.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 94.0 | 96.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 53.9 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.1 | 53.2 | 1.00× slower |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| ascontiguousarray | 1,024 elements | 94.5 | 94.5 | same speed |
| asarray | 1,024 elements | 95.0 | 94.0 | 1.01× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,915.0 | 9,720.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 240.4 | 235.3 | 1.02× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,265.0 | 7,975.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 97.6 | 93.6 | 1.04× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 2,000.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,330.0 | 19,330.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 27,530.0 | 25,980.0 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,620.0 | 12,790.0 | 1.06× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,510.0 | 11,530.0 | 1.08× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,560.0 | 8,765.0 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 7,770.0 | 7,080.0 | 1.10× faster |
| arcsinh | 1,024 elements | 18,810.0 | 17,115.5 | 1.10× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| log2 | 1,024 elements | 9,218.0 | 8,310.5 | 1.11× faster |
| log10 | 1,024 elements | 5,956.0 | 5,364.5 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,480.0 | 8,520.0 | 1.11× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,624.5 | 80,237.0 | 1.12× faster |
| sin out | 512 elements | 2,890.0 | 2,580.0 | 1.12× faster |
| Array method: tolist | 3 elements | 133.7 | 118.4 | 1.13× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,224.0 | 68,275.0 | 1.13× faster |
| expm1 | 1,024 elements | 6,463.0 | 5,696.0 | 1.13× faster |
| log1p | 1,024 elements | 7,929.0 | 6,978.5 | 1.14× faster |
| sinh | 1,024 elements | 9,008.0 | 7,893.0 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 336.9 | 293.7 | 1.15× faster |
| Output reuse: tan | 512 × 3, float64 | 6,710.0 | 5,820.0 | 1.15× faster |
| log | 1,024 elements | 5,810.0 | 5,027.5 | 1.16× faster |
| Output reuse: log | 512 × 3, float64 | 8,550.0 | 7,360.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 16,548.0 | 14,142.0 | 1.17× faster |
| arcsin | 1,024 elements | 7,115.5 | 6,073.0 | 1.17× faster |
| Output reuse: trunc | 512 × 3, float64 | 880.0 | 750.0 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,378.5 | 60,596.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 56,367.0 | 47,839.5 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 213.5 | 179.0 | 1.19× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,754.4 | 2,306.6 | 1.19× faster |
| Array method: transpose | 1,024 elements | 248.0 | 207.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 4,715.0 | 3,880.0 | 1.22× faster |
| exp | 1,024 elements | 5,917.5 | 4,855.5 | 1.22× faster |
| Array method: reshape | 1,024 elements | 212.6 | 174.0 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 3 elements | 252.0 | 202.5 | 1.24× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| arctan | 1,024 elements | 6,168.5 | 4,930.5 | 1.25× faster |
| Arguments: array copy | 8 × 3, float64 | 170.0 | 135.0 | 1.26× faster |
| Output reuse: log10 | 512 × 3, float64 | 9,670.0 | 7,660.0 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 830.0 | 650.0 | 1.28× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,215.0 | 11,070.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,650.0 | 1,275.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| fmin | 1,024 elements | 893.0 | 684.0 | 1.31× faster |
| Arguments: asarray copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,475.0 | 11,060.0 | 1.31× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 174.0 | 131.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| Output reuse: sin | 512 × 3, float64 | 5,105.0 | 3,825.0 | 1.33× faster |
| fmin.different | 1,024 elements | 851.5 | 629.0 | 1.35× faster |
| fmax | 1,024 elements | 957.5 | 706.0 | 1.36× faster |
| Array method: reshape | 3 elements | 211.3 | 155.7 | 1.36× faster |
| trunc | 1,024 elements | 791.5 | 583.0 | 1.36× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| Arguments: astype copy | 8 × 3, float64 | 180.0 | 130.0 | 1.38× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,260.0 | 3,050.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| Output reuse: log1p | 8 × 3, float64 | 570.0 | 400.0 | 1.43× faster |
| minimum | 1,024 elements | 801.2 | 562.2 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| float64 | scalar 3 | 135.0 | 94.5 | 1.43× faster |
| ceil | 1,024 elements | 752.6 | 526.2 | 1.43× faster |
| Output reuse: ceil | 512 × 3, float64 | 830.0 | 580.0 | 1.43× faster |
| maximum | 1,024 elements | 794.0 | 554.7 | 1.43× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,330.0 | 1,620.0 | 1.44× faster |
| iterable | 1,024 elements | 129.5 | 89.5 | 1.45× faster |
| Output reuse: floor | 512 × 3, float64 | 870.0 | 600.0 | 1.45× faster |
| true divide | 1,024 elements | 1,031.2 | 711.1 | 1.45× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,430.8 | 2,362.9 | 1.45× faster |
| floor | 1,024 elements | 764.3 | 524.9 | 1.46× faster |
| divide | 1,024 elements | 1,041.1 | 714.0 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,500.0 | 1.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,500.0 | 1.47× faster |
| float64 | scalar 1,024 | 134.5 | 91.5 | 1.47× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 340.0 | 1.47× faster |
| logical not | 1,024 elements | 1,233.4 | 837.0 | 1.47× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 4,000.0 | 2,700.0 | 1.48× faster |
| power | 3 elements | 464.9 | 313.4 | 1.48× faster |
| pow | 3 elements | 466.3 | 313.8 | 1.49× faster |
| isnan | 1,024 elements | 735.0 | 494.5 | 1.49× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,270.0 | 850.0 | 1.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,495.0 | 18,355.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| iterable | 3 elements | 129.5 | 86.0 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,550.0 | 4,320.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,400.0 | 2,900.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,450.0 | 2,900.0 | 1.53× faster |
| sqrt | 1,024 elements | 1,185.1 | 771.6 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 600.0 | 390.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,900.0 | 1.55× faster |
| Output reuse: sinh | 8 × 3, float64 | 590.0 | 380.0 | 1.55× faster |
| integer maximum | 1,024 elements, int64 | 811.6 | 522.5 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| integer minimum | 1,024 elements, int64 | 799.4 | 513.5 | 1.56× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,500.0 | 1.56× faster |
| multiply | 3 elements | 415.4 | 266.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,910.0 | 1,860.0 | 1.56× faster |
| subtract | 3 elements | 421.9 | 269.5 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,300.0 | 1.58× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,450.0 | 920.0 | 1.58× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,740.0 | 19,495.0 | 1.58× faster |
| sqrt out | 512 elements | 820.0 | 520.0 | 1.58× faster |
| Array method: ravel | 1,024 elements | 144.9 | 91.8 | 1.58× faster |
| mod | 3 elements | 447.5 | 283.3 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,900.0 | 1.59× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 2,900.0 | 1.59× faster |
| Array method: ravel | 3 elements | 145.2 | 91.3 | 1.59× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| Output reuse: arcsin | 8 × 3, float64 | 560.0 | 350.0 | 1.60× faster |
| Output reuse: signbit | 512 × 3, float64 | 710.0 | 440.0 | 1.61× faster |
| Output reuse: expm1 | 8 × 3, float64 | 550.0 | 340.0 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 1,330.0 | 820.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,200.0 | 1.62× faster |
| atleast 1d | 1,024 elements | 302.0 | 185.5 | 1.63× faster |
| atleast 1d | 3 elements | 302.5 | 185.0 | 1.64× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,950.0 | 2,400.0 | 1.65× faster |
| negative | 1,024 elements | 702.1 | 426.4 | 1.65× faster |
| frombuffer.writable | 3 elements | 263.5 | 160.0 | 1.65× faster |
| remainder | 3 elements | 452.3 | 274.2 | 1.65× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,700.0 | 1,030.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 1,520.0 | 920.0 | 1.65× faster |
| frombuffer.writable | 1,024 elements | 259.5 | 157.0 | 1.65× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 900.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,100.0 | 1.67× faster |
| Output reuse: arctan | 8 × 3, float64 | 550.0 | 330.0 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,875.0 | 1,720.0 | 1.67× faster |
| Output reuse: exp | 8 × 3, float64 | 520.0 | 310.0 | 1.68× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,200.0 | 1.68× faster |
| sign | 1,024 elements | 1,583.4 | 941.1 | 1.68× faster |
| Output reuse: log10 | 8 × 3, float64 | 540.0 | 320.0 | 1.69× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,550.0 | 13,300.0 | 1.70× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,125.0 | 7,710.0 | 1.70× faster |
| around.decimals | 1,024 elements | 4,128.0 | 2,418.5 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,100.0 | 1.71× faster |
| Output reuse: log | 8 × 3, float64 | 530.0 | 310.0 | 1.71× faster |
| floor divide | 3 elements | 467.9 | 273.3 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| nvarray | 3 elements | 191.6 | 111.7 | 1.72× faster |
| isfinite | 1,024 elements | 765.0 | 445.0 | 1.72× faster |
| empty | 3 elements | 188.5 | 109.5 | 1.72× faster |
| Arguments: transpose axes | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| integer abs | 1,024 elements, int64 | 1,091.5 | 631.6 | 1.73× faster |
| abs | 1,024 elements | 744.6 | 430.5 | 1.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,900.0 | 1.74× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,298.3 | 2,468.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,200.0 | 13,300.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,600.0 | 13,500.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| absolute | 1,024 elements | 751.1 | 428.6 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,700.0 | 13,500.0 | 1.76× faster |
| zeros | 3 elements | 184.7 | 105.2 | 1.76× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,300.0 | 740.0 | 1.76× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,745.0 | 15,750.0 | 1.76× faster |
| zeros | 1,024 elements | 318.9 | 180.4 | 1.77× faster |
| in-place floor divide | 1,024 elements | 2,300.0 | 1,300.0 | 1.77× faster |
| round.decimals | 1,024 elements | 4,182.5 | 2,361.5 | 1.77× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,850.0 | 15,695.0 | 1.77× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,200.0 | 1.78× faster |
| integer absolute | 1,024 elements, int64 | 1,030.1 | 577.4 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,221.6 | 4,044.4 | 1.79× faster |
| Output reuse: square | 512 × 3, float64 | 840.0 | 470.0 | 1.79× faster |
| trunc | 3 elements | 414.5 | 231.5 | 1.79× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,350.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,750.0 | 3,200.0 | 1.80× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 23,000.0 | 12,800.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,150.0 | 3,400.0 | 1.81× faster |
| flip | 1,024 elements | 488.5 | 269.5 | 1.81× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 3,000.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,580.6 | 1,420.4 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 6,000.0 | 3,300.0 | 1.82× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,795.0 | 7,580.0 | 1.82× faster |
| signbit | 1,024 elements | 731.0 | 401.5 | 1.82× faster |
| divide | 3 elements | 419.2 | 230.2 | 1.82× faster |
| true divide | 3 elements | 418.6 | 229.8 | 1.82× faster |
| where(condition): 1d | 8 elements | 420.0 | 230.0 | 1.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,755.0 | 15,740.0 | 1.83× faster |
| flip | 3 elements | 542.5 | 296.5 | 1.83× faster |
| Output reuse: degrees | 8 × 3, float64 | 430.0 | 235.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| Output reuse: arccos | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| linalg.norm | 1,024 elements | 1,598.0 | 870.8 | 1.84× faster |
| var | 1,024 elements | 11,982.0 | 6,526.0 | 1.84× faster |
| logical and | 1,024 elements | 1,452.3 | 790.8 | 1.84× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 3,100.0 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 3D vector component-wise multiplication | pre-existing rows | 456.8 | 247.8 | 1.84× faster |
| fmax | 3 elements | 471.5 | 255.5 | 1.85× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,650.0 | 12,800.0 | 1.85× faster |
| integer true divide | 1,024 elements, int64 | 2,608.1 | 1,411.5 | 1.85× faster |
| fabs | 3 elements | 394.5 | 213.5 | 1.85× faster |
| size | 1,024 elements | 235.5 | 127.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| fmin | 3 elements | 466.5 | 251.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,400.0 | 12,550.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 453.3 | 243.1 | 1.86× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 750.0 | 1.87× faster |
| 3D vector addition | pre-existing rows | 459.4 | 246.1 | 1.87× faster |
| ndim | 3 elements | 205.5 | 110.0 | 1.87× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,221.4 | 653.5 | 1.87× faster |
| greater equal | 1,024 elements | 752.3 | 402.1 | 1.87× faster |
| ndim | 1,024 elements | 196.5 | 105.0 | 1.87× faster |
| empty like | 3 elements | 333.5 | 178.0 | 1.87× faster |
| 2D vector component-wise multiplication | pre-existing rows | 458.2 | 244.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,750.0 | 2,000.0 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| arcsinh | 3 elements | 463.5 | 247.0 | 1.88× faster |
| Output reuse: power | 8 × 3, float64 | 1,130.0 | 600.0 | 1.88× faster |
| size | 3 elements | 236.0 | 125.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| greater | 1,024 elements | 751.2 | 396.9 | 1.89× faster |
| Output reuse: isnan | 512 × 3, float64 | 710.0 | 375.0 | 1.89× faster |
| 3D vector subtraction | pre-existing rows | 457.4 | 241.5 | 1.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,050.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,100.0 | 1.90× faster |
| interp.periodic | 1,024 elements | 51,455.0 | 26,951.5 | 1.91× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,631.8 | 1,374.2 | 1.92× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,450.0 | 1,800.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 380.0 | 1.92× faster |
| square | 3 elements | 420.0 | 217.5 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,800.0 | 12,300.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Array method: min | 1,024 elements | 908.5 | 468.7 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| add | 1,024 elements | 806.0 | 414.6 | 1.94× faster |
| 2D vector subtraction | pre-existing rows | 461.8 | 237.5 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 3,800.0 | 1.95× faster |
| isscalar | 3 elements | 660.5 | 338.5 | 1.95× faster |
| Output reuse: negative | 512 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,620.0 | 12,085.0 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 3,921.4 | 2,005.0 | 1.96× faster |
| Array method: max | 1,024 elements | 899.0 | 459.2 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 5,000.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 5,000.0 | 1.96× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 2,000.0 | 1,020.0 | 1.96× faster |
| Output reuse: tan | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,060.0 | 540.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,550.0 | 11,950.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,750.0 | 1.97× faster |
| empty | 1,024 elements | 237.1 | 120.0 | 1.98× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 5,000.0 | 1.98× faster |
| isscalar | 1,024 elements | 656.0 | 331.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,200.0 | 11,700.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,400.0 | 11,800.0 | 1.98× faster |
| less | 1,024 elements | 747.5 | 375.7 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,100.0 | 11,600.0 | 1.99× faster |
| logical xor | 3 elements | 432.2 | 216.7 | 1.99× faster |
| integer add | 3 elements, int64 | 409.0 | 205.0 | 2.00× faster |
| nvarray | 1,024 elements | 337.6 | 169.2 | 2.00× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 30,185.0 | 15,125.0 | 2.00× faster |
| remainder | 1,024 elements | 14,625.0 | 7,323.4 | 2.00× faster |
| equal | 1,024 elements | 749.9 | 375.3 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 850.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 400.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,700.0 | 2.00× faster |
| sinh | 3 elements | 436.0 | 217.5 | 2.00× faster |
| logical or | 3 elements | 423.6 | 210.8 | 2.01× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.0 | 5,000.0 | 2.02× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 420.0 | 2.02× faster |
| mod | 1,024 elements | 14,216.0 | 7,023.3 | 2.02× faster |
| rint | 3 elements | 416.0 | 205.5 | 2.02× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,830.0 | 900.0 | 2.03× faster |
| fmin.different | 3 elements | 440.5 | 216.5 | 2.03× faster |
| expm1 | 3 elements | 439.5 | 216.0 | 2.03× faster |
| array | 3 elements | 406.1 | 199.5 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| integer mod | 1,024 elements, int64 | 7,817.1 | 3,837.3 | 2.04× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 980.0 | 480.0 | 2.04× faster |
| arcsin | 3 elements | 440.0 | 215.5 | 2.04× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,300.0 | 2.04× faster |
| pow | 1,024 elements | 17,134.5 | 8,376.0 | 2.05× faster |
| multiply | 1,024 elements | 807.4 | 394.6 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| Output reuse: isinf | 512 × 3, float64 | 780.0 | 380.0 | 2.05× faster |
| arctan | 3 elements | 407.5 | 198.5 | 2.05× faster |
| integer remainder | 1,024 elements, int64 | 7,816.4 | 3,807.2 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 23,000.0 | 11,200.0 | 2.05× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,180.0 | 2,520.0 | 2.06× faster |
| normalize | 1,024 elements | 3,440.4 | 1,671.2 | 2.06× faster |
| log1p | 3 elements | 413.5 | 200.5 | 2.06× faster |
| Output reuse: cos | 8 × 3, float64 | 475.0 | 230.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Array method: flatten | 3 elements | 272.0 | 131.6 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,900.0 | 2.07× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,836.3 | 3,787.3 | 2.07× faster |
| subtract | 1,024 elements | 837.6 | 404.6 | 2.07× faster |
| Output reuse: abs | 512 × 3, float64 | 870.0 | 420.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,400.0 | 10,800.0 | 2.07× faster |
| power | 1,024 elements | 17,207.0 | 8,288.2 | 2.08× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 2,600.0 | 2.08× faster |
| fromiter | 3 elements | 706.5 | 340.0 | 2.08× faster |
| degrees | 3 elements | 387.2 | 186.2 | 2.08× faster |
| reshape | 1,024 elements | 725.0 | 348.5 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,500.0 | 2.09× faster |
| right shift | 3 elements | 422.2 | 202.4 | 2.09× faster |
| rad2deg | 3 elements | 388.9 | 186.4 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,800.0 | 2,300.0 | 2.09× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,800.0 | 2,300.0 | 2.09× faster |
| deg2rad | 3 elements | 386.7 | 185.2 | 2.09× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,790.0 | 2,770.0 | 2.09× faster |
| integer multiply | 3 elements, int64 | 411.2 | 196.4 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,700.0 | 3,200.0 | 2.09× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 2,100.0 | 2.10× faster |
| sin out | 8 elements | 440.0 | 210.0 | 2.10× faster |
| Output reuse: radians | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 3,000.0 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| Output reuse: square | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| log2 | 3 elements | 436.0 | 207.0 | 2.11× faster |
| exp | 3 elements | 433.5 | 205.5 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| Array method: copy | 3 elements | 271.3 | 128.3 | 2.11× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,625.0 | 2,660.0 | 2.11× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,600.0 | 2.12× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 850.0 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| arctan2 | 1,024 elements | 13,913.0 | 6,559.0 | 2.12× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,550.0 | 730.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 510.0 | 240.0 | 2.12× faster |
| arctan2 | 3 elements | 465.2 | 218.9 | 2.13× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 3,100.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,550.0 | 2.13× faster |
| log | 3 elements | 428.5 | 201.0 | 2.13× faster |
| left shift | 3 elements | 428.1 | 200.8 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 454.3 | 212.7 | 2.14× faster |
| log10 | 3 elements | 426.5 | 199.5 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| radians | 3 elements | 388.5 | 180.7 | 2.15× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 3,100.0 | 2.16× faster |
| frombuffer | 3 elements | 278.0 | 128.5 | 2.16× faster |
| less equal | 1,024 elements | 744.5 | 343.7 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,500.0 | 3,000.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,750.0 | 2.17× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,300.0 | 2,900.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 3,070.0 | 1,410.0 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,100.0 | 2,800.0 | 2.18× faster |
| not equal | 1,024 elements | 713.5 | 327.0 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| argmax | 1,024 elements | 1,294.0 | 591.5 | 2.19× faster |
| isinf | 1,024 elements | 764.0 | 349.0 | 2.19× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,300.0 | 8,800.0 | 2.19× faster |
| Arguments: fromiter count | 8 Python integers | 900.0 | 410.0 | 2.20× faster |
| var | 3 elements | 10,857.0 | 4,943.5 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 1,000.0 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 437.5 | 198.7 | 2.20× faster |
| Array protocol: pickle | 3 int64 elements | 6,279.3 | 2,848.5 | 2.20× faster |
| integer subtract | 3 elements, int64 | 440.7 | 199.7 | 2.21× faster |
| Output reuse: ceil | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,300.0 | 8,700.0 | 2.22× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,550.0 | 1,600.0 | 2.22× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,510.0 | 680.0 | 2.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,700.0 | 2.22× faster |
| Output reuse: equal | 512 × 3, float64 | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: sin | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| atleast 2d | 1,024 elements | 612.5 | 274.5 | 2.23× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,875.0 | 14,265.0 | 2.23× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,750.0 | 1,230.0 | 2.24× faster |
| rint | 1,024 elements | 789.5 | 352.5 | 2.24× faster |
| Array method: astype | 1,024 elements | 989.7 | 441.4 | 2.24× faster |
| cumprod | 1,024 elements | 5,621.1 | 2,504.4 | 2.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,200.0 | 12,100.0 | 2.25× faster |
| square | 1,024 elements | 779.5 | 346.5 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,350.0 | 600.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 20,100.0 | 8,900.0 | 2.26× faster |
| isnan | 3 elements | 440.5 | 195.0 | 2.26× faster |
| integer greater | 1,024 elements, int64 | 786.9 | 348.2 | 2.26× faster |
| Output reuse: logical not | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| atleast 2d | 3 elements | 622.5 | 275.0 | 2.26× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,850.0 | 1,700.0 | 2.26× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| integer less equal | 1,024 elements, int64 | 793.1 | 349.6 | 2.27× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,200.0 | 8,900.0 | 2.27× faster |
| integer power | 3 elements, int64 | 414.8 | 182.4 | 2.27× faster |
| frombuffer | 1,024 elements | 282.0 | 124.0 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| sqrt out | 8 elements | 410.0 | 180.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,100.0 | 1,800.0 | 2.28× faster |
| integer operator.less equal | 3 elements, int64 | 477.3 | 209.5 | 2.28× faster |
| integer less | 1,024 elements, int64 | 785.0 | 344.3 | 2.28× faster |
| bitwise xor | 3 elements | 428.3 | 187.8 | 2.28× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,150.0 | 11,900.0 | 2.28× faster |
| isfinite | 3 elements | 437.0 | 191.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 9,850.0 | 4,300.0 | 2.29× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 550.0 | 240.0 | 2.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,710.0 | 745.0 | 2.30× faster |
| matmul | 1,024 elements | 1,113.1 | 484.2 | 2.30× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,155.0 | 1,370.0 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,300.0 | 2,300.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,500.0 | 11,500.0 | 2.30× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,900.0 | 8,200.0 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 455.5 | 197.1 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| integer greater equal | 1,024 elements, int64 | 799.3 | 345.6 | 2.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,550.0 | 11,900.0 | 2.32× faster |
| integer pow | 3 elements, int64 | 414.8 | 178.5 | 2.32× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,490.0 | 640.0 | 2.33× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 850.0 | 2.33× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,500.0 | 11,800.0 | 2.33× faster |
| floor divide | 1,024 elements | 15,071.0 | 6,462.3 | 2.33× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,800.0 | 4,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 2,100.0 | 2.33× faster |
| in-place power | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,565.0 | 670.0 | 2.34× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,700.0 | 8,000.0 | 2.34× faster |
| isinf | 3 elements | 437.5 | 187.0 | 2.34× faster |
| integer pow | 1,024 elements, int64 | 2,107.4 | 900.2 | 2.34× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,450.0 | 1,900.0 | 2.34× faster |
| in-place mod | 1,024 elements | 8,900.0 | 3,800.0 | 2.34× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,850.0 | 4,200.0 | 2.35× faster |
| Output reuse: greater equal | 512 × 3, float64 | 985.0 | 420.0 | 2.35× faster |
| bitwise and | 3 elements | 439.4 | 187.3 | 2.35× faster |
| 2D vector component-wise division | pre-existing rows | 453.8 | 193.4 | 2.35× faster |
| around.decimals | 3 elements | 2,673.5 | 1,138.5 | 2.35× faster |
| integer equal | 3 elements, int64 | 407.1 | 173.3 | 2.35× faster |
| Output reuse: add | 512 × 3, float64 | 1,140.0 | 485.0 | 2.35× faster |
| signbit | 3 elements | 443.5 | 188.5 | 2.35× faster |
| Output reuse: greater | 512 × 3, float64 | 990.0 | 420.0 | 2.36× faster |
| ceil | 3 elements | 399.6 | 169.3 | 2.36× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,150.0 | 4,300.0 | 2.36× faster |
| integer not equal | 3 elements, int64 | 408.6 | 172.9 | 2.36× faster |
| Output reuse: amax | 512 × 3, float64 | 15,990.0 | 6,760.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,500.0 | 11,200.0 | 2.37× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 1,900.0 | 2.37× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,800.0 | 760.0 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,650.0 | 11,250.0 | 2.37× faster |
| floor | 3 elements | 397.0 | 167.4 | 2.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,600.0 | 11,200.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| Array method: astype | 3 elements | 364.6 | 153.5 | 2.38× faster |
| integer remainder | 3 elements, int64 | 440.0 | 185.2 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 5,000.0 | 2,100.0 | 2.38× faster |
| dot | 1,024 elements | 885.4 | 371.0 | 2.39× faster |
| integer mod | 3 elements, int64 | 440.8 | 184.7 | 2.39× faster |
| Output reuse: negative | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: sign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 2,300.0 | 2.39× faster |
| not equal | 3 elements | 423.3 | 176.7 | 2.40× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,150.0 | 480.0 | 2.40× faster |
| bincount | 3 elements | 503.5 | 210.0 | 2.40× faster |
| integer power | 1,024 elements, int64 | 2,116.8 | 882.7 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: floor | 8 × 3, float64 | 420.0 | 175.0 | 2.40× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,700.0 | 8,200.0 | 2.40× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,850.0 | 1,600.0 | 2.41× faster |
| less | 3 elements | 445.5 | 184.8 | 2.41× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: rint | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| operator.matmul | 1,024 elements | 1,021.5 | 423.0 | 2.41× faster |
| integer less equal | 3 elements, int64 | 419.3 | 173.6 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,800.0 | 2.42× faster |
| integer greater | 3 elements, int64 | 420.1 | 173.7 | 2.42× faster |
| copysign | 3 elements | 452.5 | 187.0 | 2.42× faster |
| hypot | 3 elements | 432.2 | 178.3 | 2.42× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,140.0 | 470.0 | 2.43× faster |
| column stack | 1,024 elements | 3,587.5 | 1,478.5 | 2.43× faster |
| bitwise or | 3 elements | 449.8 | 185.3 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,800.0 | 2,800.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| less equal | 3 elements | 440.9 | 181.4 | 2.43× faster |
| integer less | 3 elements, int64 | 422.8 | 173.6 | 2.44× faster |
| equal | 3 elements | 445.4 | 182.8 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| integer greater equal | 3 elements, int64 | 425.8 | 174.2 | 2.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 2,700.0 | 2.44× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 660.0 | 270.0 | 2.44× faster |
| Output reuse: abs | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| logical and | 3 elements | 435.0 | 177.5 | 2.45× faster |
| Output reuse: amin | 512 × 3, float64 | 15,930.0 | 6,490.0 | 2.45× faster |
| arccos | 3 elements | 407.5 | 165.7 | 2.46× faster |
| interp.unordered | 1,024 elements | 38,369.0 | 15,536.0 | 2.47× faster |
| Output reuse: positive | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| Output reuse: sqrt | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,150.0 | 8,150.0 | 2.47× faster |
| integer divmod | 3 elements, int64 | 1,031.6 | 417.1 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,700.0 | 1,900.0 | 2.47× faster |
| integer negative | 1,024 elements, int64 | 697.3 | 281.2 | 2.48× faster |
| greater | 3 elements | 451.1 | 181.6 | 2.48× faster |
| copy | 3 elements | 523.5 | 210.5 | 2.49× faster |
| integer operator.greater | 1,024 elements, int64 | 962.8 | 387.1 | 2.49× faster |
| greater equal | 3 elements | 451.8 | 181.5 | 2.49× faster |
| round.decimals | 3 elements | 2,687.5 | 1,077.5 | 2.49× faster |
| squeeze | 1 × 16 × 64 | 398.0 | 159.5 | 2.50× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,820.0 | 1,530.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,000.0 | 400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 700.0 | 280.0 | 2.50× faster |
| logical or | 1,024 elements | 1,628.0 | 650.6 | 2.50× faster |
| integer equal | 1,024 elements, int64 | 739.0 | 294.4 | 2.51× faster |
| integer operator.add | 3 elements, int64 | 449.5 | 179.0 | 2.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,350.0 | 2.52× faster |
| Array method: flatten | 1,024 elements | 514.8 | 204.1 | 2.52× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,900.0 | 1,940.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,800.0 | 1,900.0 | 2.53× faster |
| cos | 3 elements | 394.8 | 156.1 | 2.53× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| integer operator.multiply | 3 elements, int64 | 455.6 | 180.1 | 2.53× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 750.0 | 2.53× faster |
| integer operator.power | 1,024 elements, int64 | 2,234.4 | 880.2 | 2.54× faster |
| integer operator.greater equal | 1,024 elements, int64 | 952.9 | 375.1 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,250.0 | 8,350.0 | 2.54× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 550.0 | 2.55× faster |
| tan | 3 elements | 399.1 | 156.7 | 2.55× faster |
| Output reuse: not equal | 512 × 3, float64 | 970.0 | 380.0 | 2.55× faster |
| integer not equal | 1,024 elements, int64 | 767.1 | 300.5 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| add | 3 elements | 751.1 | 293.5 | 2.56× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,100.0 | 1,600.0 | 2.56× faster |
| operator.divmod | 3 elements | 1,127.5 | 439.5 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,300.0 | 10,200.0 | 2.58× faster |
| Output reuse: less | 512 × 3, float64 | 980.0 | 380.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 27,350.0 | 10,600.0 | 2.58× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,550.0 | 600.0 | 2.58× faster |
| Array method: copy | 1,024 elements | 516.4 | 199.6 | 2.59× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,700.0 | 2.59× faster |
| Output reuse: fabs | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: invert | 8 × 3, int64 | 440.0 | 170.0 | 2.59× faster |
| nanmax | 1,024 elements, finite/NaN | 3,342.5 | 1,290.5 | 2.59× faster |
| transpose | 1 × 3 | 409.5 | 158.0 | 2.59× faster |
| Output reuse: less equal | 512 × 3, float64 | 985.0 | 380.0 | 2.59× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 590.0 | 2.59× faster |
| integer operator.less | 1,024 elements, int64 | 853.8 | 329.2 | 2.59× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| operator.right shift | 3 elements | 456.9 | 175.6 | 2.60× faster |
| sin | 3 elements | 393.3 | 151.0 | 2.60× faster |
| operator.left shift | 3 elements | 457.9 | 175.6 | 2.61× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,800.0 | 2.61× faster |
| nonzero | 3 elements | 587.5 | 225.0 | 2.61× faster |
| concatenate | 3 elements | 774.5 | 296.5 | 2.61× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 650.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 6,535.0 | 2,495.0 | 2.62× faster |
| minimum | 3 elements | 423.4 | 161.4 | 2.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,050.0 | 400.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,600.0 | 2.62× faster |
| transpose | 16 × 64 | 408.5 | 155.5 | 2.63× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,900.0 | 2.63× faster |
| logical not | 3 elements | 399.6 | 151.6 | 2.64× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,900.0 | 10,200.0 | 2.64× faster |
| squared length | 1,024 elements | 939.4 | 356.2 | 2.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,600.0 | 2,500.0 | 2.64× faster |
| nanmin | 1,024 elements, finite/NaN | 3,387.0 | 1,281.5 | 2.64× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,850.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,300.0 | 10,300.0 | 2.65× faster |
| shape | 3 elements | 228.5 | 86.0 | 2.66× faster |
| logical xor | 1,024 elements | 2,218.9 | 832.2 | 2.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| reshape | 3 elements | 793.5 | 297.0 | 2.67× faster |
| positive | 3 elements | 397.1 | 148.3 | 2.68× faster |
| result type | 1,024 elements | 219.5 | 81.9 | 2.68× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 11,800.0 | 4,400.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,550.0 | 9,900.0 | 2.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: isinf | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| Output reuse: isfinite | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,150.0 | 9,700.0 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,300.0 | 7,900.0 | 2.70× faster |
| integer maximum | 3 elements, int64 | 415.4 | 153.9 | 2.70× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,900.0 | 7,000.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,000.0 | 2.70× faster |
| integer positive | 3 elements, int64 | 380.0 | 140.5 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| integer operator.negative | 1,024 elements, int64 | 805.6 | 297.7 | 2.71× faster |
| indices | 32 × 32 | 4,263.5 | 1,574.5 | 2.71× faster |
| integer minimum | 3 elements, int64 | 415.6 | 153.4 | 2.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,150.0 | 1,900.0 | 2.71× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,300.0 | 9,700.0 | 2.71× faster |
| bitwise invert | 3 elements | 396.6 | 146.2 | 2.71× faster |
| invert | 3 elements | 397.0 | 146.3 | 2.71× faster |
| bitwise not | 3 elements | 397.6 | 146.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,140.0 | 420.0 | 2.71× faster |
| sign | 3 elements | 405.0 | 149.2 | 2.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,350.0 | 2,700.0 | 2.72× faster |
| Arguments: bincount weights | 8 elements | 790.0 | 290.0 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 2,000.0 | 2.72× faster |
| Arguments: interp period | 512 elements | 22,000.0 | 8,070.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,650.0 | 2.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,230.0 | 450.0 | 2.73× faster |
| count nonzero | 3 elements | 314.5 | 115.0 | 2.73× faster |
| integer operator.subtract | 3 elements, int64 | 467.8 | 171.0 | 2.74× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,550.0 | 9,700.0 | 2.74× faster |
| Arguments: searchsorted right | 512 elements | 1,205.0 | 440.0 | 2.74× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,900.0 | 6,900.0 | 2.74× faster |
| result type | 3 elements | 224.5 | 81.7 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,650.0 | 600.0 | 2.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| in-place mod | 3 elements | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: isnan | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,250.0 | 1,900.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| Arguments: astype dtype | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| inner | 1,024 elements | 1,136.5 | 411.0 | 2.77× faster |
| integer negative | 3 elements, int64 | 390.1 | 140.8 | 2.77× faster |
| operator.xor | 3 elements | 458.0 | 164.9 | 2.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,500.0 | 2,700.0 | 2.78× faster |
| diagonal | 32 × 32 | 715.5 | 257.5 | 2.78× faster |
| unravel index | 3 elements | 899.5 | 323.5 | 2.78× faster |
| bitwise invert | 1,024 elements | 1,073.7 | 386.1 | 2.78× faster |
| shape | 1,024 elements | 237.0 | 85.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,060.0 | 380.0 | 2.79× faster |
| diagonal | 1 × 3 | 714.5 | 256.0 | 2.79× faster |
| bitwise not | 1,024 elements | 1,072.2 | 383.4 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,985.0 | 1,065.0 | 2.80× faster |
| invert | 1,024 elements | 1,079.5 | 384.8 | 2.81× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,850.0 | 2.81× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,040.0 | 370.0 | 2.81× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,350.0 | 1,900.0 | 2.82× faster |
| integer operator.remainder | 3 elements, int64 | 475.2 | 168.7 | 2.82× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,550.0 | 550.0 | 2.82× faster |
| maximum | 3 elements | 443.8 | 157.2 | 2.82× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,900.0 | 7,400.0 | 2.82× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,549.4 | 547.3 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| operator.floordiv | 3 elements | 512.3 | 180.6 | 2.84× faster |
| integer absolute | 3 elements, int64 | 373.6 | 131.5 | 2.84× faster |
| integer abs | 3 elements, int64 | 402.0 | 141.2 | 2.85× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,700.0 | 2,000.0 | 2.85× faster |
| integer operator.power | 3 elements, int64 | 471.1 | 165.1 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,500.0 | 2.87× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 1,120.0 | 390.0 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| integer operator.not equal | 3 elements, int64 | 502.9 | 174.9 | 2.88× faster |
| integer operator.bitwise and | 3 elements, int64 | 471.6 | 164.0 | 2.88× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,700.0 | 6,500.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.bitwise or | 3 elements, int64 | 477.4 | 165.4 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 450.0 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 450.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 484.5 | 167.5 | 2.89× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,450.0 | 7,050.0 | 2.90× faster |
| integer operator.not equal | 1,024 elements, int64 | 873.0 | 300.8 | 2.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 11,900.0 | 4,100.0 | 2.90× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,240.0 | 1,460.0 | 2.90× faster |
| integer operator.equal | 3 elements, int64 | 511.7 | 176.1 | 2.91× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| integer operator.greater | 3 elements, int64 | 488.1 | 167.2 | 2.92× faster |
| empty like | 1,024 elements | 496.5 | 170.0 | 2.92× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,550.0 | 1,900.0 | 2.92× faster |
| random.rand | 1,024 elements | 7,186.0 | 2,452.5 | 2.93× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,800.0 | 6,400.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| Output reuse: invert | 512 × 3, int64 | 1,240.0 | 420.0 | 2.95× faster |
| abs | 3 elements | 405.4 | 137.3 | 2.95× faster |
| sqrt | 3 elements | 388.5 | 131.4 | 2.96× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,810.0 | 2,300.0 | 2.96× faster |
| integer operator.less equal | 1,024 elements, int64 | 1,113.1 | 375.7 | 2.96× faster |
| integer operator.invert | 1,024 elements, int64 | 1,081.9 | 364.7 | 2.97× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,050.0 | 1,700.0 | 2.97× faster |
| absolute | 3 elements | 406.0 | 136.6 | 2.97× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,350.0 | 1,800.0 | 2.97× faster |
| 3D vector absolute value | pre-existing rows | 392.1 | 131.6 | 2.98× faster |
| integer operator.less | 3 elements, int64 | 472.2 | 158.4 | 2.98× faster |
| variable-count repeat | 512 elements, float64, reversed | 15,900.0 | 5,300.0 | 3.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,200.0 | 400.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place floor divide | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place right shift | 1,024 elements | 2,400.0 | 800.0 | 3.00× faster |
| negative | 3 elements | 407.7 | 135.4 | 3.01× faster |
| 2D vector absolute value | pre-existing rows | 393.0 | 130.5 | 3.01× faster |
| integer operator.greater equal | 3 elements, int64 | 535.0 | 177.6 | 3.01× faster |
| integer subtract | 1,024 elements, int64 | 1,211.7 | 401.9 | 3.01× faster |
| where | 1,024 elements | 2,136.6 | 707.8 | 3.02× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,750.0 | 1,900.0 | 3.03× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,850.0 | 1,600.0 | 3.03× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 5,000.0 | 3.04× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 5,000.0 | 3.04× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,650.0 | 1,200.0 | 3.04× faster |
| Output reuse: fmax | 8 × 3, float64 | 730.0 | 240.0 | 3.04× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,435.0 | 800.0 | 3.04× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,150.0 | 2,340.0 | 3.06× faster |
| concatenate | 1,024 elements | 1,494.5 | 489.0 | 3.06× faster |
| variable-count repeat | 512 elements, int64, reversed | 15,900.0 | 5,200.0 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,115.9 | 363.5 | 3.07× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,400.0 | 3.07× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,600.0 | 1,170.0 | 3.08× faster |
| Output reuse: fmin | 8 × 3, float64 | 740.0 | 240.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 550.0 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| integer operator.equal | 1,024 elements, int64 | 953.6 | 307.8 | 3.10× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| frombuffer.offset | 3 elements | 573.5 | 185.0 | 3.10× faster |
| argmin | 1,024 elements | 1,376.0 | 442.0 | 3.11× faster |
| array equiv | 3 elements | 1,930.5 | 619.5 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| Output reuse: argmin | 8 × 3, float64 | 1,030.0 | 330.0 | 3.12× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 330.0 | 3.12× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,190.0 | 700.0 | 3.13× faster |
| Output reuse: divide | 8 × 3, float64 | 690.0 | 220.0 | 3.14× faster |
| Output reuse: clip | 8 × 3, float64 | 2,170.0 | 690.0 | 3.14× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,350.0 | 1,700.0 | 3.15× faster |
| 2D vector unary plus | pre-existing rows | 406.8 | 128.6 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Output reuse: sum | 512 × 3, float64 | 7,410.0 | 2,340.0 | 3.17× faster |
| integer divmod | 1,024 elements, int64 | 8,525.4 | 2,683.3 | 3.18× faster |
| copy | 1,024 elements | 861.5 | 271.0 | 3.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,150.0 | 990.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 1,600.0 | 3.19× faster |
| squared distance | 1,024 elements | 2,236.2 | 699.7 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| vecdot | 1,024 elements | 964.0 | 301.0 | 3.20× faster |
| Array method: prod | 3 elements | 738.5 | 230.5 | 3.20× faster |
| 3D vector unary plus | pre-existing rows | 411.8 | 128.5 | 3.20× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 770.0 | 240.0 | 3.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,900.0 | 3.21× faster |
| bool | scalar 3 | 286.5 | 89.0 | 3.22× faster |
| Output reuse: add | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: multiply | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,300.0 | 3.23× faster |
| array equal | 3 elements | 1,472.5 | 455.5 | 3.23× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,850.0 | 1,500.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,765.0 | 3,010.0 | 3.24× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,590.0 | 490.0 | 3.24× faster |
| operator.divmod | 1,024 elements | 8,942.4 | 2,752.5 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Array method: all | 1,024 elements | 2,450.1 | 752.3 | 3.26× faster |
| Arguments: index range | 512 × 3, float64 | 30,160.0 | 9,255.0 | 3.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| frombuffer.offset | 1,024 elements | 577.0 | 176.5 | 3.27× faster |
| bincount | 1,024 elements | 1,636.5 | 500.5 | 3.27× faster |
| sort | 3 elements, non-monotonic | 993.0 | 303.5 | 3.27× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| take | 1,024 elements | 4,615.0 | 1,406.0 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,125.0 | 4,595.0 | 3.29× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 2,000.0 | 3.30× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,700.0 | 515.0 | 3.30× faster |
| linspace: dtype=float64 | 512 samples | 7,105.0 | 2,150.0 | 3.30× faster |
| array equiv | 1,024 elements | 2,592.5 | 784.5 | 3.30× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| integer operator.negative | 3 elements, int64 | 474.5 | 143.0 | 3.32× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,650.0 | 1,100.0 | 3.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,690.0 | 810.0 | 3.32× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,360.0 | 710.0 | 3.32× faster |
| Array method: prod | 1,024 elements | 1,865.0 | 561.0 | 3.32× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,950.0 | 2,090.0 | 3.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| bitwise xor | 1,024 elements | 1,144.2 | 343.0 | 3.34× faster |
| divmod | 1,024 elements | 14,599.0 | 4,364.2 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| bool | scalar 1,024 | 291.5 | 87.0 | 3.35× faster |
| random.rand | 3 elements | 689.0 | 205.5 | 3.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,700.0 | 1,700.0 | 3.35× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| integer operator.absolute | 3 elements, int64 | 451.6 | 134.5 | 3.36× faster |
| Array method: min | 3 elements | 660.8 | 196.8 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| bitwise and | 1,024 elements | 1,155.9 | 343.2 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| unique: return counts | 512 elements | 14,650.0 | 4,335.0 | 3.38× faster |
| moveaxis | 16 × 64 | 2,481.5 | 732.5 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,170.0 | 640.0 | 3.39× faster |
| squeeze | 1 × 3 | 392.0 | 115.5 | 3.39× faster |
| column stack | 3 elements | 2,278.0 | 671.0 | 3.39× faster |
| array equal | 1,024 elements | 2,135.0 | 628.5 | 3.40× faster |
| Arguments: fromiter count | 512 Python integers | 9,240.0 | 2,720.0 | 3.40× faster |
| Arguments: index range | 8 × 3, float64 | 2,345.0 | 690.0 | 3.40× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 500.0 | 3.40× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,585.0 | 760.0 | 3.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,750.0 | 1,100.0 | 3.41× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,938.0 | 9,658.2 | 3.41× faster |
| Output reuse: positive | 512 × 3, float64 | 990.0 | 290.0 | 3.41× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 820.0 | 240.0 | 3.42× faster |
| eye | 32 × 32 | 1,671.5 | 489.0 | 3.42× faster |
| arange | 3 elements | 476.3 | 139.3 | 3.42× faster |
| Output reuse: maximum | 8 × 3, float64 | 720.0 | 210.0 | 3.43× faster |
| integer operator.invert | 3 elements, int64 | 449.3 | 130.8 | 3.44× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 3,060.0 | 890.0 | 3.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,850.0 | 1,700.0 | 3.44× faster |
| operator.floordiv | 1,024 elements | 7,768.9 | 2,256.9 | 3.44× faster |
| integer operator.positive | 3 elements, int64 | 494.5 | 143.5 | 3.45× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,520.0 | 440.0 | 3.45× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.5 | 105.5 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 967.1 | 279.5 | 3.46× faster |
| isclose | 1,024 elements | 20,395.5 | 5,887.5 | 3.46× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,490.0 | 430.0 | 3.47× faster |
| count nonzero | 1,024 elements | 1,057.0 | 304.5 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,000.0 | 3.48× faster |
| Output reuse: minimum | 8 × 3, float64 | 730.0 | 210.0 | 3.48× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 961.5 | 275.7 | 3.49× faster |
| divmod | 3 elements | 1,146.1 | 328.6 | 3.49× faster |
| fromiter | 1,024 elements | 18,047.5 | 5,161.5 | 3.50× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,650.0 | 1,900.0 | 3.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,800.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| random.uniform | 1,024 elements | 9,334.0 | 2,666.5 | 3.50× faster |
| Array protocol: iter | 1,024 int64 elements | 32,828.0 | 9,374.1 | 3.50× faster |
| bitwise or | 1,024 elements | 1,201.6 | 342.7 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 973.7 | 277.5 | 3.51× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,545.0 | 440.0 | 3.51× faster |
| integer multiply | 1,024 elements, int64 | 1,118.9 | 317.9 | 3.52× faster |
| integer floor divide | 1,024 elements, int64 | 7,843.7 | 2,228.1 | 3.52× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,620.0 | 460.0 | 3.52× faster |
| vstack | 3 elements | 2,524.0 | 716.5 | 3.52× faster |
| Output reuse: copysign | 8 × 3, float64 | 740.0 | 210.0 | 3.52× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,050.0 | 2,000.0 | 3.52× faster |
| moveaxis | 1 × 3 | 2,516.5 | 713.0 | 3.53× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,950.0 | 1,400.0 | 3.54× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,014.6 | 285.5 | 3.55× faster |
| 2D vector addition | indexed row, tuple as left operand | 972.5 | 273.2 | 3.56× faster |
| fliplr | 3 elements | 429.0 | 120.5 | 3.56× faster |
| Array method: max | 3 elements | 704.0 | 197.3 | 3.57× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,005.3 | 281.6 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,400.0 | 3.57× faster |
| Array method: sum | 1,024 elements | 958.3 | 267.2 | 3.59× faster |
| fliplr | 1,024 elements | 431.5 | 120.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| vstack | 1,024 elements | 3,530.0 | 979.0 | 3.61× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,010.9 | 279.7 | 3.61× faster |
| linspace: dtype=int64 | 512 samples | 8,860.0 | 2,450.0 | 3.62× faster |
| integer add | 1,024 elements, int64 | 1,116.9 | 308.7 | 3.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 992.4 | 273.5 | 3.63× faster |
| diag | 32 elements | 1,683.0 | 462.0 | 3.64× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 3D vector negation | pre-existing rows | 420.9 | 115.4 | 3.65× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 971.9 | 266.3 | 3.65× faster |
| Output reuse: equal | 8 × 3, float64 | 730.0 | 200.0 | 3.65× faster |
| diff | 3 elements | 2,207.5 | 603.5 | 3.66× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,100.0 | 300.0 | 3.67× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,430.0 | 390.0 | 3.67× faster |
| 2D vector negation | pre-existing rows | 421.6 | 114.9 | 3.67× faster |
| linspace: dtype=bool | 512 samples | 8,190.0 | 2,230.0 | 3.67× faster |
| ix  | 1,024 elements | 2,212.7 | 601.9 | 3.68× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,350.0 | 3,900.0 | 3.68× faster |
| ptp | 1,024 elements | 3,013.5 | 816.0 | 3.69× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,140.0 | 850.0 | 3.69× faster |
| Output reuse: round | 512 × 3, float64 | 1,590.0 | 430.0 | 3.70× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,950.0 | 3,500.0 | 3.70× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,500.0 | 3,900.0 | 3.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,200.0 | 3,550.0 | 3.72× faster |
| cumsum | 1,024 elements | 4,381.5 | 1,177.5 | 3.72× faster |
| integer operator.add | 1,024 elements, int64 | 1,100.2 | 295.1 | 3.73× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 750.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,027.6 | 274.6 | 3.74× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,100.0 | 3,500.0 | 3.74× faster |
| diag | 3 elements | 1,358.5 | 362.5 | 3.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,390.0 | 370.0 | 3.76× faster |
| Array method: any | 3 elements | 1,382.0 | 367.5 | 3.76× faster |
| linspace: retstep=True | 512 samples | 6,745.0 | 1,790.0 | 3.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,700.0 | 3,900.0 | 3.77× faster |
| operator.xor | 1,024 elements | 1,189.6 | 315.5 | 3.77× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,200.0 | 3,500.0 | 3.77× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 450.0 | 3.78× faster |
| identity | 2 × 2 | 1,727.0 | 456.5 | 3.78× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| allclose | 1,024 elements | 22,465.0 | 5,919.5 | 3.80× faster |
| trace | 32 × 32 | 1,270.5 | 334.5 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,450.0 | 3,800.0 | 3.80× faster |
| stack | 1,024 elements | 3,424.3 | 900.0 | 3.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 210.0 | 3.81× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,820.0 | 740.0 | 3.81× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,415.0 | 3,510.0 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,214.2 | 317.4 | 3.83× faster |
| Array protocol: iter | 3 int64 elements | 610.4 | 159.5 | 3.83× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,048.3 | 273.9 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,041.5 | 272.0 | 3.83× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,750.0 | 1,500.0 | 3.83× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| int64 | scalar 3 | 328.0 | 85.5 | 3.84× faster |
| ix  | 3 elements | 2,233.5 | 582.0 | 3.84× faster |
| Output reuse: not equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| Output reuse: less equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| Output reuse: greater | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| Output reuse: greater equal | 8 × 3, float64 | 730.0 | 190.0 | 3.84× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,580.0 | 930.0 | 3.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,550.0 | 1,700.0 | 3.85× faster |
| intp | scalar 3 | 327.5 | 85.0 | 3.85× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| eye | 2 × 2 | 1,455.5 | 377.0 | 3.86× faster |
| amin | 1,024 elements | 1,627.2 | 420.9 | 3.87× faster |
| int64 | scalar 1,024 | 333.5 | 86.0 | 3.88× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,227.7 | 315.6 | 3.89× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.0 | 1,190.0 | 3.89× faster |
| Output reuse: less | 8 × 3, float64 | 740.0 | 190.0 | 3.89× faster |
| determinant | 32 × 32 | 10,476.0 | 2,689.5 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,038.1 | 266.2 | 3.90× faster |
| unique: return index | 512 elements | 16,750.0 | 4,295.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,850.0 | 1,500.0 | 3.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,700.0 | 5,300.0 | 3.91× faster |
| isneginf | 1,024 elements | 2,259.5 | 578.0 | 3.91× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,650.0 | 1,700.0 | 3.91× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 700.0 | 3.93× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,680.0 | 1,190.0 | 3.93× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 1,500.0 | 3.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,350.0 | 3,900.0 | 3.94× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,094.1 | 277.9 | 3.94× faster |
| identity | 32 × 32 | 2,245.0 | 570.0 | 3.94× faster |
| flatnonzero | 3 elements | 1,205.5 | 306.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,685.0 | 935.0 | 3.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,760.0 | 700.0 | 3.94× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,950.0 | 5,300.0 | 3.95× faster |
| positive | 1,024 elements | 857.3 | 216.8 | 3.95× faster |
| amax | 1,024 elements | 1,619.5 | 408.3 | 3.97× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,066.6 | 268.5 | 3.97× faster |
| expand dims | 3 elements | 1,560.0 | 392.5 | 3.97× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,201.5 | 301.8 | 3.98× faster |
| intp | scalar 1,024 | 332.5 | 83.5 | 3.98× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,102.5 | 276.3 | 3.99× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 650.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,480.0 | 620.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Output reuse: hypot | 8 × 3, float64 | 800.0 | 200.0 | 4.00× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 876.7 | 218.9 | 4.01× faster |
| linspace: endpoint=False | 512 samples | 5,650.0 | 1,410.0 | 4.01× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,750.0 | 3,900.0 | 4.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 5,100.0 | 4.04× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,350.0 | 3,800.0 | 4.04× faster |
| linalg.det | 32 × 32 | 10,884.0 | 2,691.2 | 4.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 756.6 | 186.8 | 4.05× faster |
| degrees | 1,024 elements | 2,043.9 | 504.1 | 4.05× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,100.0 | 5,200.0 | 4.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,340.0 | 330.0 | 4.06× faster |
| clip | 1,024 elements | 2,850.2 | 701.4 | 4.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,720.0 | 1,160.0 | 4.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 5,200.0 | 4.08× faster |
| arange | 1,024 elements | 853.9 | 209.3 | 4.08× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,695.0 | 1,150.0 | 4.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 1,700.0 | 4.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,300.0 | 3,250.0 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 758.9 | 185.3 | 4.10× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,680.0 | 410.0 | 4.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,000.0 | 4.10× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 1,000.0 | 4.10× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,845.0 | 450.0 | 4.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,600.0 | 3,800.0 | 4.11× faster |
| 2D vector subtraction | existing row, tuple as right operand | 761.2 | 184.8 | 4.12× faster |
| diff | 1,024 elements | 3,106.5 | 753.5 | 4.12× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| Arguments: stack dtype | 8 × 3, float64 | 3,300.0 | 800.0 | 4.12× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,570.0 | 380.0 | 4.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,850.0 | 3,350.0 | 4.13× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,270.0 | 790.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,900.0 | 3,350.0 | 4.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,450.0 | 3,000.0 | 4.15× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,600.0 | 5,200.0 | 4.15× faster |
| copysign | 1,024 elements | 2,893.5 | 696.5 | 4.15× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,650.0 | 1,600.0 | 4.16× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,580.0 | 380.0 | 4.16× faster |
| take | 3 elements | 1,127.0 | 271.0 | 4.16× faster |
| 2D vector subtraction | existing row, tuple as left operand | 758.4 | 182.3 | 4.16× faster |
| distance | 1,024 elements | 3,224.7 | 774.7 | 4.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 790.9 | 189.8 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,420.0 | 340.0 | 4.18× faster |
| rad2deg | 1,024 elements | 2,088.4 | 500.0 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 750.5 | 179.5 | 4.18× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,300.0 | 4.18× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,800.0 | 430.0 | 4.19× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,470.0 | 590.0 | 4.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 13,400.0 | 3,200.0 | 4.19× faster |
| broadcast arrays | 1,024 elements | 1,468.0 | 350.5 | 4.19× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,770.0 | 900.0 | 4.19× faster |
| Arguments: stack axis | 8 × 3, float64 | 3,315.0 | 790.0 | 4.20× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 800.0 | 190.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,750.0 | 1,600.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as right operand | 793.4 | 187.7 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,700.0 | 3,000.0 | 4.23× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,000.0 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as right operand | 796.7 | 188.0 | 4.24× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,800.0 | 4,900.0 | 4.24× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,165.0 | 510.0 | 4.25× faster |
| broadcast arrays | 3 elements | 1,471.5 | 346.5 | 4.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,600.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| integer positive | 1,024 elements, int64 | 880.9 | 206.8 | 4.26× faster |
| 2D vector addition | existing row, tuple as left operand | 763.4 | 179.1 | 4.26× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 769.4 | 180.5 | 4.26× faster |
| cross | 1,024 × 3 | 27,980.0 | 6,551.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: take clip | 8 × 3, float64 | 1,410.0 | 330.0 | 4.27× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,250.0 | 3,100.0 | 4.27× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,420.0 | 330.0 | 4.30× faster |
| trace | 1 × 3 | 1,273.5 | 295.5 | 4.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 190.0 | 4.32× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,750.0 | 1,100.0 | 4.32× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,600.0 | 370.0 | 4.32× faster |
| 3D vector subtraction | existing row, tuple as left operand | 799.9 | 184.8 | 4.33× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 300.0 | 4.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| integer true divide | 3 elements, int64 | 967.1 | 223.1 | 4.33× faster |
| rollaxis | 1 × 3 | 822.0 | 189.5 | 4.34× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,900.0 | 5,500.0 | 4.35× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,500.0 | 5,400.0 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,400.0 | 1,700.0 | 4.35× faster |
| expand dims | 1,024 elements | 1,663.5 | 382.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 798.0 | 182.9 | 4.36× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,800.0 | 1,100.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,900.0 | 4.37× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 802.0 | 183.6 | 4.37× faster |
| isposinf | 1,024 elements | 2,804.5 | 642.0 | 4.37× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,660.0 | 380.0 | 4.37× faster |
| ravel multi index | 3 elements | 1,173.0 | 268.5 | 4.37× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 755.9 | 173.0 | 4.37× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 800.0 | 4.38× faster |
| integer divide | 3 elements, int64 | 975.1 | 222.7 | 4.38× faster |
| rollaxis | 16 × 64 | 825.5 | 188.5 | 4.38× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,270.0 | 1,660.0 | 4.38× faster |
| Array protocol: contains | 1,024 int64 elements | 2,408.1 | 549.3 | 4.38× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 180.0 | 4.39× faster |
| Output reuse: stack | 8 × 3, float64 | 3,035.0 | 690.0 | 4.40× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,100.0 | 250.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,850.0 | 1,100.0 | 4.41× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,940.0 | 1,795.0 | 4.42× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,200.0 | 1,400.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,130.0 | 480.0 | 4.44× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,980.0 | 670.0 | 4.45× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,000.0 | 4.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,700.0 | 3,300.0 | 4.45× faster |
| 3D vector addition | existing row, tuple as left operand | 812.7 | 182.2 | 4.46× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 650.0 | 4.46× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 850.0 | 4.47× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 850.0 | 190.0 | 4.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 1,050.0 | 4.48× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,880.0 | 420.0 | 4.48× faster |
| meshgrid | two 32-element vectors | 14,196.0 | 3,171.0 | 4.48× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 792.1 | 176.9 | 4.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,800.0 | 3,300.0 | 4.48× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 300.0 | 4.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,900.0 | 3,300.0 | 4.52× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 2,100.0 | 4.52× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 860.0 | 190.0 | 4.53× faster |
| broadcast shapes | 3 elements | 1,391.5 | 307.0 | 4.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 900.0 | 4.56× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,800.0 | 2,800.0 | 4.57× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,100.0 | 3,300.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,880.0 | 410.0 | 4.59× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,915.0 | 1,720.0 | 4.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,520.0 | 330.0 | 4.61× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,935.0 | 420.0 | 4.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,150.0 | 900.0 | 4.61× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,150.0 | 900.0 | 4.61× faster |
| searchsorted | 1,024 elements | 15,911.0 | 3,450.0 | 4.61× faster |
| full | 3 elements | 900.0 | 195.0 | 4.62× faster |
| full like | 3 elements | 1,190.0 | 257.0 | 4.63× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,200.0 | 2,200.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| interp.unordered | 3 elements | 953.5 | 205.0 | 4.65× faster |
| stack | 3 elements | 2,537.9 | 545.6 | 4.65× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,100.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,500.0 | 320.0 | 4.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| all | 1,024 elements | 3,395.4 | 720.8 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| Arguments: searchsorted right | 8 elements | 1,320.0 | 280.0 | 4.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| in-place left shift | 1,024 elements | 1,900.0 | 400.0 | 4.75× faster |
| Output reuse: var | 512 × 3, float64 | 29,520.0 | 6,210.0 | 4.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,945.0 | 2,090.0 | 4.76× faster |
| interp | 3 elements | 1,038.0 | 218.0 | 4.76× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,480.0 | 1,990.0 | 4.76× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,005.0 | 6,085.0 | 4.77× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,300.0 | 900.0 | 4.78× faster |
| Output reuse: std | 512 × 3, float64 | 30,005.0 | 6,265.0 | 4.79× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,000.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,250.0 | 1,300.0 | 4.81× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| matmul | 3 elements | 935.7 | 194.1 | 4.82× faster |
| Output reuse: mean | 512 × 3, float64 | 10,715.0 | 2,220.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,750.0 | 4,500.0 | 4.83× faster |
| round | 1,024 elements | 1,552.3 | 321.1 | 4.83× faster |
| Arguments: var correction | 512 × 3, float64 | 28,975.0 | 5,985.0 | 4.84× faster |
| broadcast shapes | 1,024 elements | 1,378.0 | 284.5 | 4.84× faster |
| prod | 1,024 elements | 2,594.0 | 535.5 | 4.84× faster |
| Arguments: var ddof | 512 × 3, float64 | 29,860.0 | 6,160.0 | 4.85× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,300.0 | 4,600.0 | 4.85× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 1,400.0 | 4.86× faster |
| vecdot | 3 elements | 877.5 | 180.5 | 4.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,500.0 | 4.89× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,320.0 | 6,135.0 | 4.94× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,900.0 | 2,600.0 | 4.96× faster |
| outer | 1,024 elements | 16,906.0 | 3,401.0 | 4.97× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,240.0 | 650.0 | 4.98× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| around | 1,024 elements | 1,691.0 | 335.5 | 5.04× faster |
| flatnonzero | 1,024 elements | 5,131.5 | 1,016.5 | 5.05× faster |
| broadcast to | 1,024 elements | 2,367.5 | 468.5 | 5.05× faster |
| nonzero | 1,024 elements | 4,704.5 | 927.5 | 5.07× faster |
| integer operator.positive | 1,024 elements, int64 | 1,084.8 | 213.6 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,100.0 | 1,200.0 | 5.08× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,565.0 | 700.0 | 5.09× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,550.0 | 500.0 | 5.10× faster |
| integer operator.true divide | 3 elements, int64 | 1,027.0 | 201.3 | 5.10× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,435.0 | 5,965.0 | 5.10× faster |
| full like | 1,024 elements | 1,552.5 | 303.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,150.0 | 1,200.0 | 5.12× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 800.0 | 5.12× faster |
| Arguments: std correction | 512 × 3, float64 | 30,665.0 | 5,980.0 | 5.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,700.0 | 1,500.0 | 5.13× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,440.0 | 670.0 | 5.13× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 350.0 | 5.14× faster |
| full | 1,024 elements | 1,229.5 | 239.0 | 5.14× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,960.0 | 2,130.0 | 5.15× faster |
| Output reuse: radians | 512 × 3, float64 | 2,630.0 | 510.0 | 5.16× faster |
| Output reuse: stack | 512 × 3, float64 | 7,950.0 | 1,540.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,200.0 | 1,200.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| where | 3 elements | 930.2 | 179.3 | 5.19× faster |
| broadcast to | 3 elements | 2,441.0 | 470.5 | 5.19× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,250.0 | 1,200.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,250.0 | 1,200.0 | 5.21× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 900.0 | 5.22× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,100.0 | 210.0 | 5.24× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,150.0 | 600.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,900.0 | 1,500.0 | 5.27× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 550.0 | 5.27× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,100.0 | 2,100.0 | 5.29× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,985.0 | 1,510.0 | 5.29× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 500.0 | 5.30× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,445.0 | 650.0 | 5.30× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,500.0 | 660.0 | 5.30× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,250.0 | 2,300.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,400.0 | 450.0 | 5.33× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,200.0 | 5.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| in-place bitwise or | 1,024 elements | 1,600.0 | 300.0 | 5.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,900.0 | 4,100.0 | 5.34× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,500.0 | 4,000.0 | 5.38× faster |
| Array protocol: repr | 1,024 int64 elements | 34,189.5 | 6,333.8 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| hypot | 1,024 elements | 5,360.9 | 992.1 | 5.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 64,845.0 | 12,000.0 | 5.40× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,600.0 | 2,700.0 | 5.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,250.0 | 4,100.0 | 5.43× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,785.0 | 1,800.0 | 5.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,100.0 | 5.45× faster |
| hstack | 1,024 elements | 2,498.2 | 457.7 | 5.46× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 74,670.0 | 13,635.0 | 5.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,000.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| in-place bitwise xor | 3 elements | 1,100.0 | 200.0 | 5.50× faster |
| searchsorted | 3 elements | 1,122.0 | 204.0 | 5.50× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,350.0 | 790.0 | 5.51× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,500.0 | 3,900.0 | 5.51× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,600.0 | 470.0 | 5.53× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,385.0 | 790.0 | 5.55× faster |
| argsort | 3 elements, non-monotonic | 1,235.5 | 222.5 | 5.55× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 1,650.0 | 5.58× faster |
| fabs | 1,024 elements | 2,618.5 | 469.5 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 950.0 | 5.58× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,500.0 | 1,700.0 | 5.59× faster |
| argmin | 3 elements | 1,105.5 | 197.5 | 5.60× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,765.0 | 2,280.0 | 5.60× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,445.0 | 1,150.0 | 5.60× faster |
| right shift | 1,024 elements | 1,920.5 | 342.3 | 5.61× faster |
| Arguments: unique equal nan | 512 elements | 15,950.0 | 2,840.0 | 5.62× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 13,200.0 | 2,350.0 | 5.62× faster |
| repeat | 3 elements | 1,130.0 | 201.0 | 5.62× faster |
| Array method: mean | 1,024 elements | 2,933.5 | 521.0 | 5.63× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 3,900.0 | 5.64× faster |
| Arguments: take clip | 512 × 3, float64 | 6,375.0 | 1,130.0 | 5.64× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,600.0 | 1,700.0 | 5.65× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,945.0 | 520.0 | 5.66× faster |
| argmax | 3 elements | 1,045.0 | 184.5 | 5.66× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 15,300.0 | 2,700.0 | 5.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,380.0 | 770.0 | 5.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 1,000.0 | 5.70× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,700.0 | 5.70× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 350.0 | 5.71× faster |
| repeat | 1,024 elements | 6,959.0 | 1,204.5 | 5.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,600.0 | 2,700.0 | 5.78× faster |
| radians | 1,024 elements | 2,033.2 | 351.9 | 5.78× faster |
| left shift | 1,024 elements | 1,643.6 | 284.0 | 5.79× faster |
| deg2rad | 1,024 elements | 2,068.3 | 357.1 | 5.79× faster |
| sum | 1,024 elements | 1,699.6 | 292.4 | 5.81× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,800.0 | 11,995.0 | 5.82× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,030.0 | 520.0 | 5.83× faster |
| std | 1,024 elements | 12,652.0 | 2,164.0 | 5.85× faster |
| 2D vector cross product | pre-existing rows | 469.0 | 80.0 | 5.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| zeros like: dtype=bool | 8 elements | 1,240.0 | 210.0 | 5.90× faster |
| meshgrid | two 3-element vectors | 12,681.5 | 2,132.5 | 5.95× faster |
| interp | 1,024 elements | 8,137.0 | 1,365.5 | 5.96× faster |
| random.randint | 1,024 elements | 12,737.0 | 2,131.5 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,600.0 | 1,600.0 | 6.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,000.0 | 1,000.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,800.0 | 2,800.0 | 6.00× faster |
| in-place bitwise and | 1,024 elements | 1,800.0 | 300.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,780.0 | 630.0 | 6.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 16,250.0 | 2,700.0 | 6.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,250.0 | 2,700.0 | 6.02× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,810.0 | 3,290.0 | 6.02× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 2,900.0 | 480.0 | 6.04× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,665.0 | 3,080.0 | 6.06× faster |
| around | 3 elements | 1,162.5 | 191.5 | 6.07× faster |
| operator.right shift | 1,024 elements | 1,954.3 | 321.0 | 6.09× faster |
| array split | 1,024 elements | 7,388.0 | 1,209.5 | 6.11× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| Output reuse: round | 8 × 3, float64 | 1,100.0 | 180.0 | 6.11× faster |
| Array method: sum | 3 elements | 672.4 | 109.7 | 6.13× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,475.0 | 730.0 | 6.13× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,595.0 | 1,230.0 | 6.17× faster |
| ravel multi index | 1,024 elements | 6,269.5 | 1,012.5 | 6.19× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,000.0 | 2,900.0 | 6.21× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 900.0 | 6.22× faster |
| Array method: any | 1,024 elements | 2,349.0 | 377.0 | 6.23× faster |
| array | 1,024 elements | 36,869.5 | 5,906.2 | 6.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,400.0 | 1,500.0 | 6.27× faster |
| array split | 3 elements | 6,493.5 | 1,035.5 | 6.27× faster |
| Output reuse: amax | 8 × 3, float64 | 2,195.0 | 350.0 | 6.27× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,600.0 | 2,800.0 | 6.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,533.5 | 3,410.5 | 6.31× faster |
| split | 1,024 elements | 8,240.5 | 1,305.0 | 6.31× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 26,322.0 | 4,164.0 | 6.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 300.0 | 6.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 900.0 | 6.33× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,765.0 | 3,105.0 | 6.37× faster |
| split | 3 elements | 7,169.5 | 1,124.5 | 6.38× faster |
| Output reuse: prod | 512 × 3, float64 | 6,510.0 | 1,020.0 | 6.38× faster |
| operator.left shift | 1,024 elements | 1,662.5 | 260.0 | 6.39× faster |
| zeros like: dtype=bool | 512 elements | 1,350.0 | 210.0 | 6.43× faster |
| Array method: all | 3 elements | 1,304.7 | 202.5 | 6.44× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,640.0 | 1,030.0 | 6.45× faster |
| Output reuse: amin | 8 × 3, float64 | 2,260.0 | 350.0 | 6.46× faster |
| zeros like: dtype=float | 8 elements | 1,230.0 | 190.0 | 6.47× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 400.0 | 6.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 800.0 | 6.50× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,200.0 | 2,800.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| in-place bitwise and | 3 elements | 1,300.0 | 200.0 | 6.50× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 19,200.0 | 2,950.0 | 6.51× faster |
| zeros like: dtype=int | 8 elements | 1,310.0 | 200.0 | 6.55× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,350.0 | 2,800.0 | 6.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,900.0 | 900.0 | 6.56× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 9,850.0 | 1,500.0 | 6.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,200.0 | 1,400.0 | 6.57× faster |
| operator.matmul | 3 elements | 940.0 | 142.0 | 6.62× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,910.0 | 590.0 | 6.63× faster |
| zeros like: dtype=float | 512 elements | 1,460.0 | 220.0 | 6.64× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,865.0 | 1,030.0 | 6.67× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,340.0 | 500.0 | 6.68× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,450.0 | 2,600.0 | 6.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,400.0 | 1,400.0 | 6.71× faster |
| integer operator.matmul | 3 elements, int64 | 1,289.5 | 191.5 | 6.73× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 800.0 | 6.75× faster |
| zeros like: dtype=int | 512 elements | 1,490.0 | 220.0 | 6.77× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,400.0 | 3,000.0 | 6.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,400.0 | 2,700.0 | 6.81× faster |
| nansum | 1,024 elements, finite/NaN | 10,240.5 | 1,501.0 | 6.82× faster |
| Array method: mean | 3 elements | 2,472.5 | 355.0 | 6.96× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,490.0 | 930.0 | 6.98× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,370.0 | 910.0 | 7.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,765.0 | 250.0 | 7.06× faster |
| ones | 1,024 elements | 1,299.6 | 184.0 | 7.06× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 108,545.0 | 15,340.0 | 7.08× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,130.0 | 440.0 | 7.11× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,200.0 | 3,400.0 | 7.12× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,495.0 | 4,840.0 | 7.13× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 21,400.0 | 3,000.0 | 7.13× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 350.0 | 7.14× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,300.0 | 600.0 | 7.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| argwhere | 1,024 elements | 7,722.9 | 1,073.3 | 7.20× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 10,800.0 | 1,500.0 | 7.20× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,145.0 | 850.0 | 7.23× faster |
| prod | 3 elements | 1,388.5 | 192.0 | 7.23× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| Arguments: unique options | 512 elements | 34,715.0 | 4,780.0 | 7.26× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,570.0 | 350.0 | 7.34× faster |
| ones like | 3 elements | 1,428.0 | 193.5 | 7.38× faster |
| Output reuse: sum | 8 × 3, float64 | 2,030.0 | 275.0 | 7.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 7,295.0 | 985.0 | 7.41× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,115.0 | 690.0 | 7.41× faster |
| cos | 1,024 elements | 4,361.6 | 588.3 | 7.41× faster |
| round | 3 elements | 1,109.8 | 149.5 | 7.42× faster |
| sin | 1,024 elements | 4,325.7 | 581.1 | 7.44× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,650.0 | 3,300.0 | 7.47× faster |
| Output reuse: prod | 8 × 3, float64 | 2,020.0 | 270.0 | 7.48× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,415.0 | 850.0 | 7.55× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,185.0 | 950.0 | 7.56× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,330.0 | 440.0 | 7.57× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,745.0 | 230.0 | 7.59× faster |
| zeros like | 1,024 elements | 1,381.3 | 181.5 | 7.61× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,165.0 | 670.0 | 7.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,150.0 | 400.0 | 7.88× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,200.0 | 3,200.0 | 7.88× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,400.0 | 3,200.0 | 7.94× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,085.0 | 640.0 | 7.95× faster |
| ones like | 1,024 elements | 1,909.5 | 240.0 | 7.96× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 327,845.0 | 41,165.0 | 7.96× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 350.0 | 8.00× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,850.0 | 3,350.0 | 8.01× faster |
| ones | 3 elements | 986.6 | 122.4 | 8.06× faster |
| inner | 3 elements | 1,049.0 | 130.0 | 8.07× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,270.0 | 650.0 | 8.11× faster |
| cumsum | 3 elements | 1,605.5 | 198.0 | 8.11× faster |
| isneginf | 3 elements | 1,504.5 | 185.5 | 8.11× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,950.0 | 240.0 | 8.12× faster |
| random.uniform | 3 elements | 2,087.5 | 255.0 | 8.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,800.0 | 1,800.0 | 8.22× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,910.0 | 230.0 | 8.30× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,405.0 | 410.0 | 8.30× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| Output reuse: floor divide | 512 × 3, float64 | 24,595.0 | 2,930.0 | 8.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,200.0 | 500.0 | 8.40× faster |
| Output reuse: all | 8 × 3, float64 | 2,130.0 | 250.0 | 8.52× faster |
| zeros like | 3 elements | 1,079.4 | 126.0 | 8.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,450.0 | 400.0 | 8.62× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,470.0 | 285.0 | 8.67× faster |
| clip | 3 elements | 2,146.1 | 247.1 | 8.69× faster |
| hstack | 3 elements | 1,727.4 | 198.4 | 8.71× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 27,000.0 | 3,100.0 | 8.71× faster |
| mean | 1,024 elements | 3,441.0 | 393.5 | 8.74× faster |
| indices | 2 × 2 | 3,017.5 | 344.0 | 8.77× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,670.0 | 190.0 | 8.79× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,660.0 | 640.0 | 8.84× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 15,150.0 | 1,700.0 | 8.91× faster |
| any | 3 elements | 2,174.0 | 242.5 | 8.96× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,600.0 | 400.0 | 9.00× faster |
| Output reuse: any | 8 × 3, float64 | 2,255.0 | 250.0 | 9.02× faster |
| outer | 3 elements | 2,275.0 | 251.5 | 9.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,450.0 | 160.0 | 9.06× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,360.0 | 260.0 | 9.08× faster |
| linspace | 1,024 elements | 6,770.3 | 740.8 | 9.14× faster |
| Output reuse: take | 8 × 3, float64 | 1,940.0 | 210.0 | 9.24× faster |
| amax | 3 elements | 1,320.7 | 142.7 | 9.26× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,505.0 | 590.0 | 9.33× faster |
| unique: return index | 8 elements | 5,910.0 | 630.0 | 9.38× faster |
| amin | 3 elements | 1,313.7 | 139.6 | 9.41× faster |
| Arguments: interp period | 8 elements | 12,950.0 | 1,370.0 | 9.45× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,595.0 | 590.0 | 9.48× faster |
| diagflat | 32 elements | 5,219.5 | 550.0 | 9.49× faster |
| dot | 3 elements | 773.7 | 81.2 | 9.53× faster |
| Output reuse: all | 512 × 3, float64 | 9,635.0 | 1,010.0 | 9.54× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,920.0 | 200.0 | 9.60× faster |
| ptp | 3 elements | 2,474.0 | 257.5 | 9.61× faster |
| tile | 1,024 elements | 3,542.0 | 367.5 | 9.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| interp.periodic | 3 elements | 11,981.0 | 1,235.0 | 9.70× faster |
| Output reuse: take | 512 × 3, float64 | 6,220.0 | 640.0 | 9.72× faster |
| linspace: dtype=int64 | 8 samples | 7,105.0 | 730.0 | 9.73× faster |
| 2D vector dot product | pre-existing rows | 755.3 | 77.1 | 9.80× faster |
| 3D vector dot product | pre-existing rows | 757.3 | 77.3 | 9.80× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,980.0 | 200.0 | 9.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 300.0 | 10.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,760.0 | 470.0 | 10.13× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 300.0 | 10.17× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,855.0 | 570.0 | 10.27× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,585.0 | 640.0 | 10.29× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,870.0 | 570.0 | 10.30× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,310.0 | 5,550.0 | 10.33× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,600.0 | 1,700.0 | 10.35× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,150.0 | 400.0 | 10.38× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,950.0 | 2,500.0 | 10.38× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,180.0 | 210.0 | 10.38× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 2,500.0 | 10.40× faster |
| tan | 1,024 elements | 6,483.4 | 622.3 | 10.42× faster |
| unique: axis=0, return counts | 512 × 2 | 230,110.0 | 22,085.0 | 10.42× faster |
| cumprod | 3 elements | 1,558.1 | 149.3 | 10.44× faster |
| diagflat | 3 elements | 4,606.0 | 440.5 | 10.46× faster |
| sum | 3 elements | 1,376.4 | 131.5 | 10.47× faster |
| isposinf | 3 elements | 1,750.0 | 165.5 | 10.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,300.0 | 400.0 | 10.75× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,300.0 | 1,600.0 | 10.81× faster |
| arccos | 1,024 elements | 6,853.2 | 633.7 | 10.81× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,305.0 | 5,575.0 | 10.82× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,295.0 | 210.0 | 10.93× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,900.0 | 2,000.0 | 10.95× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,570.0 | 5,385.0 | 11.06× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,685.0 | 2,050.0 | 11.07× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,685.0 | 1,950.0 | 11.12× faster |
| unique: axis=0, return index | 512 × 2 | 251,560.0 | 22,590.0 | 11.14× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,810.0 | 5,550.0 | 11.14× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,600.0 | 4,900.0 | 11.14× faster |
| linspace: dtype=float64 | 8 samples | 6,250.0 | 560.0 | 11.16× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 24,600.0 | 2,200.0 | 11.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,900.0 | 1,600.0 | 11.19× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,585.0 | 5,370.0 | 11.28× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,600.0 | 5,350.0 | 11.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,225.0 | 5,025.0 | 11.39× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,345.0 | 5,210.0 | 11.58× faster |
| unique with inverse indices | 512 elements, float64, reversed | 26,650.0 | 2,300.0 | 11.59× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,400.0 | 1,500.0 | 11.60× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,595.0 | 1,580.0 | 11.77× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 55,400.0 | 4,700.0 | 11.79× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,890.0 | 160.0 | 11.81× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,620.0 | 390.0 | 11.85× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,460.0 | 290.0 | 11.93× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 300.0 | 12.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 14,400.0 | 1,200.0 | 12.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,810.0 | 400.0 | 12.02× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,510.0 | 290.0 | 12.10× faster |
| 3D vector squared length | pre-existing rows | 810.0 | 66.7 | 12.14× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,695.0 | 220.0 | 12.25× faster |
| squared length | 3 elements | 864.5 | 70.1 | 12.33× faster |
| mean | 3 elements | 2,814.0 | 226.5 | 12.42× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 281,595.0 | 22,625.0 | 12.45× faster |
| linspace: dtype=bool | 8 samples | 6,875.0 | 550.0 | 12.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,800.0 | 1,900.0 | 12.53× faster |
| unravel index | 1,024 elements | 15,380.0 | 1,226.5 | 12.54× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,550.0 | 1,000.0 | 12.55× faster |
| 2D vector squared length | pre-existing rows | 832.2 | 66.3 | 12.55× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,410.0 | 590.0 | 12.56× faster |
| nansum | 3 elements, finite/NaN | 4,497.0 | 357.0 | 12.60× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,150.0 | 1,100.0 | 12.86× faster |
| linspace: endpoint=False | 8 samples | 5,160.0 | 400.0 | 12.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,250.0 | 1,100.0 | 12.95× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,500.0 | 1,100.0 | 13.18× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,550.0 | 1,100.0 | 13.23× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 25,200.0 | 1,900.0 | 13.26× faster |
| linspace: retstep=True | 8 samples | 5,730.0 | 420.0 | 13.64× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,450.0 | 1,100.0 | 14.05× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 56,130.0 | 3,975.0 | 14.12× faster |
| all | 3 elements | 2,078.5 | 147.0 | 14.14× faster |
| any | 1,024 elements | 3,605.0 | 254.0 | 14.19× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,000.0 | 900.0 | 14.44× faster |
| mean method: out | 512 × 4 × 3, float64 | 59,890.0 | 4,130.0 | 14.50× faster |
| random.seed | seed value | 1,492.5 | 101.0 | 14.78× faster |
| tile | 3 elements | 2,976.5 | 201.0 | 14.81× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 61,260.0 | 4,010.0 | 15.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,300.0 | 1,000.0 | 15.30× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 300.0 | 15.33× faster |
| mean function: out | 512 × 4 × 3, float64 | 60,765.0 | 3,930.0 | 15.46× faster |
| linalg.norm | 3 elements | 1,483.3 | 94.7 | 15.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 400.0 | 15.75× faster |
| 3D vector distance | pre-existing rows | 2,135.4 | 133.8 | 15.96× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,800.0 | 300.0 | 16.00× faster |
| roll | 1,024 elements | 9,583.0 | 592.0 | 16.19× faster |
| 3D vector length (norm) | pre-existing rows | 1,463.5 | 90.3 | 16.21× faster |
| determinant | 3 × 3 | 2,888.8 | 177.8 | 16.25× faster |
| 2D vector distance | pre-existing rows | 2,142.0 | 131.4 | 16.30× faster |
| linalg.det | 3 × 3 | 2,904.8 | 178.0 | 16.32× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 300.0 | 16.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 4,380.0 | 265.0 | 16.53× faster |
| 2D vector length (norm) | pre-existing rows | 1,476.0 | 88.9 | 16.60× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,380.0 | 1,040.0 | 16.71× faster |
| argwhere | 3 elements | 2,569.8 | 153.2 | 16.77× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,190.0 | 190.0 | 16.79× faster |
| distance | 3 elements | 2,352.9 | 140.1 | 16.79× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,450.0 | 800.0 | 16.81× faster |
| random.randint | 3 elements | 5,004.5 | 295.0 | 16.96× faster |
| 3D vector squared distance | pre-existing rows | 1,428.1 | 83.7 | 17.06× faster |
| Output reuse: mean | 8 × 3, float64 | 4,795.0 | 280.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,750.0 | 800.0 | 17.19× faster |
| unique | 1,024 elements | 13,555.0 | 787.1 | 17.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,850.0 | 800.0 | 17.31× faster |
| 2D vector squared distance | pre-existing rows | 1,420.7 | 81.9 | 17.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,400.0 | 300.0 | 18.00× faster |
| squared distance | 3 elements | 1,574.6 | 87.3 | 18.04× faster |
| Output reuse: var | 8 × 3, float64 | 11,560.0 | 640.0 | 18.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,820.0 | 210.0 | 18.19× faster |
| Output reuse: std | 8 × 3, float64 | 11,660.0 | 640.0 | 18.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,650.0 | 800.0 | 18.31× faster |
| Output reuse: any | 512 × 3, float64 | 9,435.0 | 510.0 | 18.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,850.0 | 800.0 | 18.56× faster |
| roll | 3 elements | 8,476.0 | 444.5 | 19.07× faster |
| nanmax | 3 elements, finite/NaN | 2,968.5 | 153.5 | 19.34× faster |
| normalize | 3 elements | 2,511.3 | 129.5 | 19.39× faster |
| nanmin | 3 elements, finite/NaN | 3,134.5 | 158.5 | 19.78× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 76,180.0 | 3,830.0 | 19.89× faster |
| 3D vector normalization | pre-existing rows | 2,476.0 | 123.6 | 20.03× faster |
| unique: return counts | 8 elements | 10,885.0 | 540.0 | 20.16× faster |
| 2D vector normalization | pre-existing rows | 2,475.0 | 119.9 | 20.64× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,785.0 | 2,775.0 | 20.82× faster |
| linspace | 3 elements | 5,363.6 | 255.9 | 20.96× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,750.0 | 700.0 | 21.07× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,800.0 | 700.0 | 21.14× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,700.0 | 600.0 | 21.17× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,690.0 | 2,670.0 | 21.23× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,800.0 | 600.0 | 21.33× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,700.0 | 220.0 | 21.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,900.0 | 600.0 | 21.50× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 57,275.0 | 2,660.0 | 21.53× faster |
| Output reuse: nansum | 8 × 3, float64 | 6,060.0 | 280.0 | 21.64× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,480.0 | 3,680.0 | 22.14× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,300.0 | 600.0 | 22.17× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,810.0 | 3,410.0 | 22.52× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,610.0 | 3,560.0 | 23.21× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,100.0 | 600.0 | 23.50× faster |
| Arguments: var correction | 8 × 3, float64 | 10,925.0 | 460.0 | 23.75× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,300.0 | 600.0 | 23.83× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,780.0 | 2,460.0 | 23.89× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,785.0 | 850.0 | 24.45× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,400.0 | 500.0 | 24.80× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,740.0 | 430.0 | 24.98× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,140.0 | 440.0 | 25.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,800.0 | 500.0 | 25.60× faster |
| Array protocol: contains | 3 int64 elements | 1,838.1 | 70.8 | 25.96× faster |
| Arguments: var ddof | 8 × 3, float64 | 13,030.0 | 500.0 | 26.06× faster |
| Arguments: unique equal nan | 8 elements | 12,165.0 | 460.0 | 26.45× faster |
| Arguments: std correction | 8 × 3, float64 | 11,645.0 | 440.0 | 26.47× faster |
| Arguments: unique options | 8 elements | 22,725.0 | 790.0 | 28.77× faster |
| unique | 3 elements | 7,700.0 | 267.2 | 28.82× faster |
| Arguments: std ddof | 8 × 3, float64 | 13,595.0 | 470.0 | 28.93× faster |
| isclose | 3 elements | 15,588.5 | 440.0 | 35.43× faster |
| std | 3 elements | 10,721.0 | 294.0 | 36.47× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 52,020.0 | 970.0 | 53.63× faster |
| unique: axis=0, return index | 8 × 2 | 35,600.0 | 650.0 | 54.77× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,065.0 | 950.0 | 55.86× faster |
| unique: axis=0, return counts | 8 × 2 | 41,555.0 | 650.0 | 63.93× faster |
| allclose | 3 elements | 17,461.0 | 268.0 | 65.15× faster |
| cross | 3 elements | 17,733.0 | 140.5 | 126.21× faster |
| 3D vector cross product | pre-existing rows | 17,936.0 | 133.7 | 134.15× faster |
| Array protocol: repr | 3 int64 elements | 22,687.0 | 104.3 | 217.52× faster |
| coplanar | 4 points | 24,963.0 | 72.0 | 346.71× faster |
| coplanar | 1,024 points | 1,580,723.5 | 2,114.0 | 747.74× faster |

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
