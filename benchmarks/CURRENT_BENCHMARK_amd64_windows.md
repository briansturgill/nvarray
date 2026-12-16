# nvarray full benchmark (amd64, windows)

**2026-12-16 04:04 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.20× faster** · Average nvarray vs NumPy: **5.32× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tobytes **NumPy wins** | 1,024 elements | 235.1 | 259.2 | 1.10× slower |
| asarray **NumPy wins** | 3 elements | 92.5 | 97.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 91.5 | 94.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.5 | 94.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.0 | 53.8 | 1.02× slower |
| Array protocol: len | 1,024 int64 elements | 54.7 | 54.7 | same speed |
| copysign | 3 elements | 465.0 | 459.5 | 1.01× faster |
| asarray | 1,024 elements | 98.0 | 96.5 | 1.02× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 20,340.0 | 19,320.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 27,420.0 | 25,980.0 | 1.06× faster |
| fmin | 1,024 elements | 914.5 | 857.5 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,350.0 | 12,490.0 | 1.07× faster |
| Array method: tobytes | 3 elements | 101.6 | 94.4 | 1.08× faster |
| Array method: tolist | 3 elements | 135.7 | 125.7 | 1.08× faster |
| Output reuse: exp | 512 × 3, float64 | 7,890.0 | 7,285.0 | 1.08× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 28,080.0 | 25,880.0 | 1.09× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,490.0 | 11,500.0 | 1.09× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,475.0 | 82,204.5 | 1.09× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,580.0 | 7,870.0 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 8,060.0 | 7,365.0 | 1.09× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,480.0 | 8,540.0 | 1.11× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,932.5 | 69,278.5 | 1.11× faster |
| expm1 | 1,024 elements | 6,468.5 | 5,811.0 | 1.11× faster |
| log10 | 1,024 elements | 6,020.5 | 5,364.5 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 211.5 | 188.0 | 1.12× faster |
| Output reuse: expm1 | 512 × 3, float64 | 9,860.0 | 8,760.0 | 1.13× faster |
| log2 | 1,024 elements | 9,249.0 | 8,212.0 | 1.13× faster |
| log1p | 1,024 elements | 7,842.5 | 6,951.5 | 1.13× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,970.0 | 8,820.0 | 1.13× faster |
| copysign | 1,024 elements | 2,649.5 | 2,342.0 | 1.13× faster |
| arcsinh | 1,024 elements | 19,114.5 | 16,841.5 | 1.13× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,216.0 | 63,430.5 | 1.14× faster |
| Array protocol: reversed | 3 int64 elements | 336.9 | 295.4 | 1.14× faster |
| sinh | 1,024 elements | 8,870.0 | 7,742.0 | 1.15× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,962.5 | 50,585.0 | 1.15× faster |
| Output reuse: log1p | 512 × 3, float64 | 11,220.0 | 9,780.0 | 1.15× faster |
| arcsin | 1,024 elements | 6,860.0 | 5,974.0 | 1.15× faster |
| log10 | 3 elements | 429.0 | 373.5 | 1.15× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,671.9 | 2,323.6 | 1.15× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,300.0 | 2,000.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,169.5 | 14,777.0 | 1.16× faster |
| Output reuse: trunc | 512 × 3, float64 | 860.0 | 740.0 | 1.16× faster |
| log | 1,024 elements | 5,858.0 | 5,031.0 | 1.16× faster |
| sin out | 512 elements | 3,100.0 | 2,650.0 | 1.17× faster |
| Output reuse: arctan | 512 × 3, float64 | 8,165.0 | 6,975.0 | 1.17× faster |
| Output reuse: tan | 512 × 3, float64 | 6,760.0 | 5,730.0 | 1.18× faster |
| Output reuse: cos | 512 × 3, float64 | 4,645.0 | 3,880.0 | 1.20× faster |
| Output reuse: floor | 512 × 3, float64 | 850.0 | 710.0 | 1.20× faster |
| Array method: transpose | 3 elements | 251.5 | 209.0 | 1.20× faster |
| fmin.different | 1,024 elements | 957.0 | 795.0 | 1.20× faster |
| Output reuse: ceil | 512 × 3, float64 | 850.0 | 700.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 176.5 | 143.5 | 1.23× faster |
| Array method: reshape | 1,024 elements | 211.4 | 170.8 | 1.24× faster |
| Array method: transpose | 1,024 elements | 256.0 | 205.5 | 1.25× faster |
| arctan | 1,024 elements | 6,089.5 | 4,881.5 | 1.25× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,150.0 | 11,290.0 | 1.25× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,280.0 | 1.27× faster |
| exp | 1,024 elements | 6,181.0 | 4,849.5 | 1.27× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,445.0 | 11,290.0 | 1.28× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 770.0 | 600.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| fmax | 1,024 elements | 879.5 | 659.5 | 1.33× faster |
| Array protocol: pickle | 3 int64 elements | 6,309.5 | 4,699.0 | 1.34× faster |
| Output reuse: sin | 512 × 3, float64 | 5,040.0 | 3,750.0 | 1.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Array method: reshape | 3 elements | 211.2 | 153.1 | 1.38× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,500.0 | 4,700.0 | 1.38× faster |
| maximum | 1,024 elements | 794.4 | 574.2 | 1.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,220.0 | 880.0 | 1.39× faster |
| trunc | 1,024 elements | 809.5 | 583.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,319.9 | 2,385.1 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,150.0 | 2,910.0 | 1.43× faster |
| logical not | 1,024 elements | 1,221.8 | 855.5 | 1.43× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 6,000.0 | 4,200.0 | 1.43× faster |
| true divide | 1,024 elements | 968.1 | 677.4 | 1.43× faster |
| minimum | 1,024 elements | 816.9 | 571.2 | 1.43× faster |
| divide | 1,024 elements | 1,023.7 | 713.6 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,500.0 | 1.44× faster |
| float64 | scalar 3 | 129.0 | 89.5 | 1.44× faster |
| float64 | scalar 1,024 | 129.0 | 89.5 | 1.44× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,380.0 | 1,630.0 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,800.0 | 2,600.0 | 1.46× faster |
| isnan | 1,024 elements | 742.0 | 506.5 | 1.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 3,000.0 | 1.47× faster |
| iterable | 1,024 elements | 128.5 | 87.5 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,650.0 | 1.47× faster |
| Output reuse: log1p | 8 × 3, float64 | 530.0 | 360.0 | 1.47× faster |
| Output reuse: log2 | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| Output reuse: sinh | 8 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| iterable | 3 elements | 128.5 | 87.0 | 1.48× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,430.0 | 18,350.0 | 1.49× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,750.0 | 2,500.0 | 1.50× faster |
| add | 3 elements | 427.1 | 283.6 | 1.51× faster |
| sign | 1,024 elements | 1,578.7 | 1,034.4 | 1.53× faster |
| Output reuse: arcsin | 8 × 3, float64 | 520.0 | 340.0 | 1.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 3,000.0 | 1.53× faster |
| Array method: max | 1,024 elements | 918.5 | 595.5 | 1.54× faster |
| Arguments: bincount weights | 512 elements | 1,190.0 | 770.0 | 1.55× faster |
| Output reuse: expm1 | 8 × 3, float64 | 510.0 | 330.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 3,100.0 | 1.55× faster |
| pow | 3 elements | 473.8 | 305.3 | 1.55× faster |
| power | 3 elements | 476.6 | 305.4 | 1.56× faster |
| multiply | 3 elements | 406.7 | 260.6 | 1.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,765.0 | 2,410.0 | 1.56× faster |
| sqrt | 1,024 elements | 1,179.9 | 755.1 | 1.56× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,930.0 | 1,870.0 | 1.57× faster |
| integer maximum | 1,024 elements, int64 | 835.0 | 528.8 | 1.58× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,390.0 | 880.0 | 1.58× faster |
| Output reuse: signbit | 512 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| subtract | 3 elements | 413.2 | 259.7 | 1.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,700.0 | 1.59× faster |
| integer minimum | 1,024 elements, int64 | 849.1 | 533.1 | 1.59× faster |
| Output reuse: arctan | 8 × 3, float64 | 495.0 | 310.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| Output reuse: exp | 8 × 3, float64 | 480.0 | 300.0 | 1.60× faster |
| Array method: ravel | 3 elements | 159.3 | 99.3 | 1.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 3,300.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| sqrt out | 512 elements | 820.0 | 510.0 | 1.61× faster |
| logical xor | 1,024 elements | 2,059.4 | 1,277.6 | 1.61× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 310.0 | 1.61× faster |
| atleast 1d | 1,024 elements | 301.0 | 186.5 | 1.61× faster |
| frombuffer.writable | 3 elements | 245.0 | 151.5 | 1.62× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,675.0 | 18,940.0 | 1.62× faster |
| atleast 1d | 3 elements | 300.5 | 185.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| isfinite | 1,024 elements | 769.5 | 473.0 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 1,500.0 | 920.0 | 1.63× faster |
| Output reuse: log | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 3,200.0 | 1.64× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,790.0 | 1,090.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| Output reuse: isnan | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,650.0 | 1,000.0 | 1.65× faster |
| Arguments: transpose axes | 8 × 3, float64 | 480.0 | 290.0 | 1.66× faster |
| bitwise and | 1,024 elements | 1,122.4 | 676.9 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 2,050.0 | 1.66× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,150.0 | 2,500.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,700.0 | 1.67× faster |
| ceil | 1,024 elements | 745.6 | 446.1 | 1.67× faster |
| floor | 1,024 elements | 753.3 | 450.2 | 1.67× faster |
| Output reuse: clip | 512 × 3, float64 | 2,890.0 | 1,710.0 | 1.69× faster |
| mod | 3 elements | 450.7 | 266.5 | 1.69× faster |
| nvarray | 3 elements | 183.1 | 108.1 | 1.69× faster |
| integer absolute | 1,024 elements, int64 | 1,041.3 | 614.3 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 21,700.0 | 12,800.0 | 1.70× faster |
| around.decimals | 1,024 elements | 4,185.0 | 2,466.5 | 1.70× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,300.0 | 1.70× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,500.0 | 7,330.0 | 1.71× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| frombuffer | 3 elements | 280.5 | 164.0 | 1.71× faster |
| bitwise xor | 1,024 elements | 1,154.9 | 672.7 | 1.72× faster |
| Output reuse: power | 8 × 3, float64 | 1,100.0 | 640.0 | 1.72× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,685.0 | 980.0 | 1.72× faster |
| frombuffer.writable | 1,024 elements | 246.0 | 143.0 | 1.72× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,200.0 | 12,900.0 | 1.72× faster |
| remainder | 3 elements | 456.6 | 265.3 | 1.72× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,900.0 | 1,100.0 | 1.73× faster |
| 3D vector component-wise multiplication | pre-existing rows | 451.9 | 261.6 | 1.73× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,300.0 | 750.0 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,384.9 | 2,527.8 | 1.73× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,675.0 | 965.0 | 1.74× faster |
| zeros | 3 elements | 192.4 | 110.8 | 1.74× faster |
| Arguments: sort descending | 512 × 3, float64 | 12,955.0 | 7,460.0 | 1.74× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,950.0 | 12,600.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,300.0 | 12,800.0 | 1.74× faster |
| empty | 3 elements | 181.7 | 104.0 | 1.75× faster |
| integer abs | 1,024 elements, int64 | 1,074.9 | 614.8 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 21,300.0 | 12,150.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,700.0 | 2,100.0 | 1.76× faster |
| Array method: min | 1,024 elements | 910.1 | 516.3 | 1.76× faster |
| 3D vector addition | pre-existing rows | 454.3 | 256.8 | 1.77× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,720.0 | 970.0 | 1.77× faster |
| 2D vector addition | pre-existing rows | 460.1 | 259.4 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 450.0 | 1.78× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,785.0 | 15,595.0 | 1.78× faster |
| logical or | 1,024 elements | 1,541.1 | 864.8 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,150.0 | 12,400.0 | 1.79× faster |
| round.decimals | 1,024 elements | 4,291.5 | 2,401.5 | 1.79× faster |
| Output reuse: arccos | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| true divide | 3 elements | 402.9 | 223.9 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 450.0 | 250.0 | 1.80× faster |
| negative | 1,024 elements | 725.3 | 401.6 | 1.81× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,515.0 | 3,605.0 | 1.81× faster |
| trunc | 3 elements | 417.0 | 230.0 | 1.81× faster |
| Array method: ravel | 1,024 elements | 160.3 | 88.2 | 1.82× faster |
| divide | 3 elements | 417.8 | 229.8 | 1.82× faster |
| flip | 3 elements | 521.5 | 286.5 | 1.82× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,695.0 | 930.0 | 1.82× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,200.0 | 3,400.0 | 1.82× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 28,360.0 | 15,550.0 | 1.82× faster |
| integer divide | 1,024 elements, int64 | 2,578.7 | 1,413.9 | 1.82× faster |
| integer true divide | 1,024 elements, int64 | 2,587.4 | 1,414.8 | 1.83× faster |
| zeros | 1,024 elements | 341.7 | 186.6 | 1.83× faster |
| in-place floor divide | 1,024 elements | 2,200.0 | 1,200.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,045.0 | 570.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 2,500.0 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 452.3 | 245.6 | 1.84× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,750.0 | 950.0 | 1.84× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,529.6 | 1,372.2 | 1.84× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,057.2 | 573.4 | 1.84× faster |
| Output reuse: square | 512 × 3, float64 | 830.0 | 450.0 | 1.84× faster |
| linalg.norm | 1,024 elements | 1,547.5 | 838.3 | 1.85× faster |
| flip | 1,024 elements | 512.5 | 277.5 | 1.85× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,870.0 | 15,605.0 | 1.85× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 2,700.0 | 1.85× faster |
| floor divide | 3 elements | 469.5 | 253.2 | 1.85× faster |
| fabs | 3 elements | 428.0 | 230.5 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| operator.xor | 1,024 elements | 1,227.6 | 660.4 | 1.86× faster |
| logical and | 1,024 elements | 1,535.5 | 825.9 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 465.0 | 250.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,650.0 | 2,500.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 1,800.0 | 1.86× faster |
| fmin | 3 elements | 464.0 | 249.0 | 1.86× faster |
| abs | 1,024 elements | 745.5 | 400.0 | 1.86× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,800.0 | 1,500.0 | 1.87× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 380.0 | 1.87× faster |
| signbit | 1,024 elements | 731.0 | 391.0 | 1.87× faster |
| size | 3 elements | 246.0 | 131.5 | 1.87× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,600.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 5,250.0 | 1.89× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: rint | 512 × 3, float64 | 850.0 | 450.0 | 1.89× faster |
| absolute | 1,024 elements | 747.6 | 395.6 | 1.89× faster |
| diagonal | 32 × 32 | 717.5 | 379.5 | 1.89× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,600.0 | 1,900.0 | 1.89× faster |
| ndim | 3 elements | 209.5 | 110.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,950.0 | 1.90× faster |
| arcsinh | 3 elements | 461.5 | 243.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| size | 1,024 elements | 249.0 | 131.0 | 1.90× faster |
| frombuffer | 1,024 elements | 279.5 | 147.0 | 1.90× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,900.0 | 3,100.0 | 1.90× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,100.0 | 1.90× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,219.8 | 640.9 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 5,200.0 | 1.90× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,950.0 | 2,600.0 | 1.90× faster |
| ndim | 1,024 elements | 209.5 | 110.0 | 1.90× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 800.0 | 420.0 | 1.90× faster |
| empty like | 3 elements | 332.5 | 174.5 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 6,100.0 | 3,200.0 | 1.91× faster |
| Output reuse: round | 512 × 3, float64 | 1,660.0 | 870.0 | 1.91× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,400.0 | 11,700.0 | 1.91× faster |
| 2D vector subtraction | pre-existing rows | 465.3 | 242.9 | 1.92× faster |
| Output reuse: tan | 8 × 3, float64 | 480.0 | 250.0 | 1.92× faster |
| diagonal | 1 × 3 | 713.5 | 371.5 | 1.92× faster |
| var | 1,024 elements | 11,926.0 | 6,196.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,650.0 | 11,750.0 | 1.93× faster |
| interp.periodic | 1,024 elements | 52,118.0 | 26,961.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 3,000.0 | 1.93× faster |
| square | 3 elements | 433.0 | 223.5 | 1.94× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,550.0 | 800.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 10,100.0 | 5,200.0 | 1.94× faster |
| greater | 1,024 elements | 722.1 | 371.6 | 1.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| Output reuse: isfinite | 512 × 3, float64 | 730.0 | 375.0 | 1.95× faster |
| equal | 1,024 elements | 720.9 | 370.2 | 1.95× faster |
| Output reuse: trunc | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| Array protocol: unpickle | 3 int64 elements | 3,916.7 | 2,008.1 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,850.0 | 11,200.0 | 1.95× faster |
| Output reuse: radians | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| in-place mod | 1,024 elements | 8,600.0 | 4,400.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,500.0 | 1.96× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,335.0 | 1,190.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,400.0 | 5,300.0 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 5,700.0 | 2,900.0 | 1.97× faster |
| arcsin | 3 elements | 427.5 | 217.5 | 1.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,000.0 | 1.97× faster |
| Arguments: stack dtype | 512 × 3, float64 | 4,980.0 | 2,530.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,300.0 | 3,200.0 | 1.97× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,350.0 | 1,700.0 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| empty | 1,024 elements | 226.8 | 114.7 | 1.98× faster |
| Output reuse: cos | 8 × 3, float64 | 455.0 | 230.0 | 1.98× faster |
| add | 1,024 elements | 804.9 | 406.2 | 1.98× faster |
| fmax | 3 elements | 491.5 | 248.0 | 1.98× faster |
| integer remainder | 1,024 elements, int64 | 7,825.7 | 3,936.2 | 1.99× faster |
| greater equal | 1,024 elements | 739.8 | 371.3 | 1.99× faster |
| isscalar | 3 elements | 676.0 | 339.0 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,450.0 | 11,250.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 850.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 800.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,800.0 | 900.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,700.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 300.0 | 2.00× faster |
| Arguments: fromiter count | 8 Python integers | 750.0 | 375.0 | 2.00× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 520.0 | 260.0 | 2.00× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 820.0 | 410.0 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 760.0 | 380.0 | 2.00× faster |
| less | 1,024 elements | 705.1 | 352.3 | 2.00× faster |
| remainder | 1,024 elements | 14,271.0 | 7,115.5 | 2.01× faster |
| sinh | 3 elements | 438.5 | 218.5 | 2.01× faster |
| nvarray | 1,024 elements | 322.2 | 160.5 | 2.01× faster |
| integer mod | 1,024 elements, int64 | 7,778.1 | 3,872.0 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,500.0 | 11,200.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 21,600.0 | 10,700.0 | 2.02× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,040.0 | 14,345.0 | 2.02× faster |
| Output reuse: negative | 512 × 3, float64 | 810.0 | 400.0 | 2.02× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,100.0 | 10,400.0 | 2.03× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,100.0 | 2.03× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,500.0 | 2,700.0 | 2.04× faster |
| normalize | 1,024 elements | 3,224.8 | 1,579.7 | 2.04× faster |
| Array method: copy | 3 elements | 267.8 | 131.0 | 2.04× faster |
| Output reuse: sin | 8 × 3, float64 | 460.0 | 225.0 | 2.04× faster |
| rint | 3 elements | 421.5 | 206.0 | 2.05× faster |
| integer operator.remainder | 1,024 elements, int64 | 7,835.0 | 3,824.5 | 2.05× faster |
| Output reuse: abs | 512 × 3, float64 | 840.0 | 410.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,150.0 | 10,800.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,600.0 | 3,700.0 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 1,800.0 | 2.06× faster |
| mod | 1,024 elements | 14,526.0 | 7,064.3 | 2.06× faster |
| Array method: flatten | 3 elements | 271.0 | 131.7 | 2.06× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,700.0 | 2.06× faster |
| bitwise or | 1,024 elements | 1,156.8 | 560.9 | 2.06× faster |
| rint | 1,024 elements | 817.5 | 396.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,400.0 | 3,100.0 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| multiply | 1,024 elements | 789.7 | 382.1 | 2.07× faster |
| arctan | 3 elements | 411.0 | 198.5 | 2.07× faster |
| log2 | 3 elements | 438.0 | 211.5 | 2.07× faster |
| sin out | 8 elements | 435.0 | 210.0 | 2.07× faster |
| less equal | 1,024 elements | 685.1 | 330.1 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,850.0 | 3,300.0 | 2.08× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,750.0 | 3,250.0 | 2.08× faster |
| fmin.different | 3 elements | 428.5 | 205.5 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 230.0 | 2.09× faster |
| pow | 1,024 elements | 17,485.0 | 8,376.0 | 2.09× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,000.0 | 3,350.0 | 2.09× faster |
| expm1 | 3 elements | 429.5 | 205.5 | 2.09× faster |
| power | 1,024 elements | 17,424.0 | 8,326.0 | 2.09× faster |
| exp | 3 elements | 430.5 | 205.5 | 2.09× faster |
| Output reuse: remainder | 512 × 3, float64 | 23,735.0 | 11,325.0 | 2.10× faster |
| rad2deg | 3 elements | 385.3 | 183.7 | 2.10× faster |
| isscalar | 1,024 elements | 693.5 | 330.5 | 2.10× faster |
| subtract | 1,024 elements | 791.3 | 377.0 | 2.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,150.0 | 1,500.0 | 2.10× faster |
| integer add | 3 elements, int64 | 427.0 | 203.2 | 2.10× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,900.0 | 2,800.0 | 2.11× faster |
| left shift | 3 elements | 390.7 | 185.3 | 2.11× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 970.0 | 460.0 | 2.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| in-place right shift | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| Array protocol: pickle | 1,024 int64 elements | 8,093.0 | 3,830.2 | 2.11× faster |
| log1p | 3 elements | 417.5 | 197.5 | 2.11× faster |
| degrees | 3 elements | 390.5 | 184.6 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,550.0 | 1,200.0 | 2.12× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 441.2 | 206.7 | 2.13× faster |
| integer multiply | 1,024 elements, int64 | 1,127.3 | 527.8 | 2.14× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,560.0 | 730.0 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,950.0 | 3,250.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,700.0 | 3,600.0 | 2.14× faster |
| radians | 3 elements | 385.3 | 180.1 | 2.14× faster |
| right shift | 3 elements | 411.8 | 192.2 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| logical xor | 3 elements | 425.7 | 198.3 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,150.0 | 8,450.0 | 2.15× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 580.0 | 270.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 3,300.0 | 2.15× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 18,300.0 | 8,500.0 | 2.15× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,470.0 | 680.0 | 2.16× faster |
| array | 3 elements | 400.2 | 184.8 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,250.0 | 1,500.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,200.0 | 2,400.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 600.0 | 2.17× faster |
| arctan2 | 1,024 elements | 14,181.0 | 6,539.5 | 2.17× faster |
| log | 3 elements | 441.5 | 203.5 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| not equal | 1,024 elements | 709.8 | 325.8 | 2.18× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,310.0 | 600.0 | 2.18× faster |
| logical or | 3 elements | 429.9 | 196.8 | 2.18× faster |
| isinf | 1,024 elements | 768.0 | 351.5 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| fromiter | 3 elements | 718.5 | 328.5 | 2.19× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,750.0 | 800.0 | 2.19× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| integer subtract | 3 elements, int64 | 411.4 | 187.9 | 2.19× faster |
| deg2rad | 3 elements | 392.7 | 179.3 | 2.19× faster |
| integer multiply | 3 elements, int64 | 414.4 | 189.0 | 2.19× faster |
| var | 3 elements | 10,157.5 | 4,624.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 500.0 | 2.20× faster |
| integer floor divide | 3 elements, int64 | 440.0 | 199.5 | 2.21× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,900.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,000.0 | 8,600.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,700.0 | 8,000.0 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 17,800.0 | 8,000.0 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,250.0 | 2,800.0 | 2.23× faster |
| arctan2 | 3 elements | 463.7 | 207.5 | 2.23× faster |
| Output reuse: rint | 8 × 3, float64 | 380.0 | 170.0 | 2.24× faster |
| atleast 2d | 1,024 elements | 613.5 | 274.0 | 2.24× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,680.0 | 750.0 | 2.24× faster |
| integer greater | 1,024 elements, int64 | 844.2 | 376.2 | 2.24× faster |
| matmul | 1,024 elements | 1,031.8 | 459.4 | 2.25× faster |
| isnan | 3 elements | 441.5 | 196.5 | 2.25× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,400.0 | 2,400.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,600.0 | 1,600.0 | 2.25× faster |
| bitwise xor | 3 elements | 424.5 | 188.5 | 2.25× faster |
| integer power | 3 elements, int64 | 413.8 | 183.7 | 2.25× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,800.0 | 11,450.0 | 2.25× faster |
| atleast 2d | 3 elements | 614.5 | 272.5 | 2.26× faster |
| integer less | 1,024 elements, int64 | 812.6 | 359.3 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,000.0 | 8,400.0 | 2.26× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,450.0 | 640.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,850.0 | 11,400.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,750.0 | 11,350.0 | 2.27× faster |
| 3D vector component-wise division | pre-existing rows | 455.8 | 200.9 | 2.27× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,800.0 | 2.28× faster |
| Output reuse: abs | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Output reuse: logical not | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,300.0 | 11,100.0 | 2.28× faster |
| square | 1,024 elements | 819.5 | 359.5 | 2.28× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,700.0 | 2,500.0 | 2.28× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 570.0 | 250.0 | 2.28× faster |
| integer greater equal | 1,024 elements, int64 | 820.2 | 359.7 | 2.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,010.0 | 1,320.0 | 2.28× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,000.0 | 10,950.0 | 2.28× faster |
| integer less equal | 1,024 elements, int64 | 826.7 | 362.0 | 2.28× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,050.0 | 4,400.0 | 2.28× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,600.0 | 700.0 | 2.29× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,600.0 | 700.0 | 2.29× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,285.0 | 2,745.0 | 2.29× faster |
| isfinite | 3 elements | 437.0 | 190.5 | 2.29× faster |
| Output reuse: positive | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| Output reuse: floor | 8 × 3, float64 | 390.0 | 170.0 | 2.29× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 10,100.0 | 4,400.0 | 2.30× faster |
| integer pow | 3 elements, int64 | 421.8 | 183.7 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,450.0 | 1,500.0 | 2.30× faster |
| where(condition): 1d | 512 elements | 1,980.0 | 860.0 | 2.30× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,100.0 | 10,900.0 | 2.30× faster |
| integer mod | 3 elements, int64 | 428.0 | 185.7 | 2.30× faster |
| sqrt out | 8 elements | 415.0 | 180.0 | 2.31× faster |
| 2D vector component-wise division | pre-existing rows | 452.6 | 196.2 | 2.31× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| integer remainder | 3 elements, int64 | 429.5 | 185.6 | 2.31× faster |
| argmax | 1,024 elements | 1,278.5 | 552.0 | 2.32× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,259.9 | 543.4 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 24,700.0 | 10,650.0 | 2.32× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,700.0 | 2.32× faster |
| Output reuse: ceil | 8 × 3, float64 | 395.0 | 170.0 | 2.32× faster |
| Output reuse: ptp | 512 × 3, float64 | 31,450.0 | 13,525.0 | 2.33× faster |
| integer greater equal | 3 elements, int64 | 428.3 | 184.0 | 2.33× faster |
| Output reuse: greater equal | 512 × 3, float64 | 955.0 | 410.0 | 2.33× faster |
| floor divide | 1,024 elements | 15,148.0 | 6,500.9 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 18,650.0 | 8,000.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,600.0 | 2,400.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 300.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,900.0 | 2,100.0 | 2.33× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 900.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 300.0 | 2.33× faster |
| isinf | 3 elements | 440.0 | 188.5 | 2.33× faster |
| integer less | 3 elements, int64 | 426.5 | 182.2 | 2.34× faster |
| integer pow | 1,024 elements, int64 | 2,205.3 | 941.7 | 2.34× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,750.0 | 1,600.0 | 2.34× faster |
| nanmin | 1,024 elements, finite/NaN | 3,367.5 | 1,435.0 | 2.35× faster |
| integer greater | 3 elements, int64 | 432.3 | 184.1 | 2.35× faster |
| bitwise and | 3 elements | 425.1 | 180.9 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,050.0 | 8,100.0 | 2.35× faster |
| signbit | 3 elements | 444.5 | 189.0 | 2.35× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,700.0 | 2.35× faster |
| Arguments: astype dtype | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: negative | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| integer power | 1,024 elements, int64 | 2,205.1 | 935.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 426.3 | 180.7 | 2.36× faster |
| integer not equal | 3 elements, int64 | 427.2 | 180.9 | 2.36× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,242.6 | 526.1 | 2.36× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,200.0 | 2,200.0 | 2.36× faster |
| integer less equal | 3 elements, int64 | 426.7 | 180.4 | 2.37× faster |
| Output reuse: greater | 512 × 3, float64 | 970.0 | 410.0 | 2.37× faster |
| Array method: astype | 1,024 elements | 1,047.8 | 442.8 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,900.0 | 10,900.0 | 2.38× faster |
| floor | 3 elements | 399.1 | 167.9 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,700.0 | 4,500.0 | 2.38× faster |
| Array method: astype | 3 elements | 368.7 | 155.0 | 2.38× faster |
| cumprod | 1,024 elements | 5,173.0 | 2,171.7 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,700.0 | 2.38× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 10,250.0 | 4,300.0 | 2.38× faster |
| hypot | 3 elements | 432.8 | 181.5 | 2.38× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,800.0 | 2.39× faster |
| nanmax | 1,024 elements, finite/NaN | 3,444.0 | 1,440.0 | 2.39× faster |
| ceil | 3 elements | 401.4 | 167.8 | 2.39× faster |
| integer negative | 1,024 elements, int64 | 685.7 | 286.3 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 250.0 | 2.40× faster |
| in-place floor divide | 3 elements | 1,200.0 | 500.0 | 2.40× faster |
| greater | 3 elements | 450.2 | 187.5 | 2.40× faster |
| Output reuse: amin | 512 × 3, float64 | 15,650.0 | 6,510.0 | 2.40× faster |
| Output reuse: add | 512 × 3, float64 | 1,130.0 | 470.0 | 2.40× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 4,100.0 | 1,700.0 | 2.41× faster |
| Output reuse: equal | 512 × 3, float64 | 990.0 | 410.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,800.0 | 2,400.0 | 2.42× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,350.0 | 1,800.0 | 2.42× faster |
| dot | 1,024 elements | 855.4 | 353.6 | 2.42× faster |
| maximum | 3 elements | 426.7 | 176.2 | 2.42× faster |
| bitwise or | 3 elements | 435.3 | 179.7 | 2.42× faster |
| not equal | 3 elements | 424.3 | 175.0 | 2.42× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| minimum | 3 elements | 430.2 | 177.1 | 2.43× faster |
| less equal | 3 elements | 421.8 | 173.6 | 2.43× faster |
| bincount | 3 elements | 520.5 | 214.0 | 2.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,600.0 | 2,300.0 | 2.43× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,050.0 | 430.0 | 2.44× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,810.0 | 1,150.0 | 2.44× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: amax | 512 × 3, float64 | 16,065.0 | 6,570.0 | 2.45× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,175.0 | 480.0 | 2.45× faster |
| equal | 3 elements | 443.1 | 180.4 | 2.46× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,750.0 | 2.46× faster |
| around.decimals | 3 elements | 2,697.0 | 1,096.0 | 2.46× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,600.0 | 2.47× faster |
| column stack | 1,024 elements | 3,567.5 | 1,444.5 | 2.47× faster |
| round.decimals | 3 elements | 2,750.5 | 1,113.0 | 2.47× faster |
| less | 3 elements | 424.2 | 171.5 | 2.47× faster |
| integer equal | 1,024 elements, int64 | 769.9 | 310.7 | 2.48× faster |
| reshape | 1,024 elements | 715.5 | 288.5 | 2.48× faster |
| Arguments: bincount weights | 8 elements | 670.0 | 270.0 | 2.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,440.0 | 580.0 | 2.48× faster |
| integer operator.power | 1,024 elements, int64 | 2,222.7 | 894.6 | 2.48× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 446.5 | 179.5 | 2.49× faster |
| logical and | 3 elements | 427.2 | 171.7 | 2.49× faster |
| copy | 3 elements | 542.5 | 218.0 | 2.49× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,350.0 | 2,550.0 | 2.49× faster |
| squeeze | 1 × 16 × 64 | 389.5 | 156.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,250.0 | 500.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,400.0 | 2.50× faster |
| in-place mod | 3 elements | 1,000.0 | 400.0 | 2.50× faster |
| in-place power | 3 elements | 500.0 | 200.0 | 2.50× faster |
| Output reuse: isfinite | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| integer divmod | 3 elements, int64 | 1,082.5 | 432.2 | 2.50× faster |
| Output reuse: sign | 512 × 3, float64 | 1,530.0 | 610.0 | 2.51× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,600.0 | 10,200.0 | 2.51× faster |
| integer operator.add | 3 elements, int64 | 469.1 | 186.9 | 2.51× faster |
| Array method: copy | 1,024 elements | 502.8 | 200.0 | 2.51× faster |
| greater equal | 3 elements | 454.2 | 180.6 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 6,710.0 | 2,660.0 | 2.52× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,010.0 | 400.0 | 2.52× faster |
| operator.right shift | 3 elements | 425.0 | 168.1 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| interp.unordered | 1,024 elements | 38,040.5 | 15,031.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,550.0 | 1,400.0 | 2.54× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,000.0 | 1,970.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,100.0 | 7,900.0 | 2.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 550.0 | 2.55× faster |
| where(condition): 2d | 512 × 2 | 6,705.0 | 2,630.0 | 2.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,830.0 | 1,500.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| Arguments: tobytes order | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: invert | 8 × 3, int64 | 410.0 | 160.0 | 2.56× faster |
| Array method: flatten | 1,024 elements | 506.0 | 197.4 | 2.56× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,180.0 | 460.0 | 2.57× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,750.0 | 1,850.0 | 2.57× faster |
| arccos | 3 elements | 405.9 | 158.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.less | 1,024 elements, int64 | 837.8 | 325.1 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,550.0 | 2.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 7,050.0 | 2.58× faster |
| integer not equal | 1,024 elements, int64 | 803.4 | 311.2 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,800.0 | 2.58× faster |
| operator.divmod | 3 elements | 1,122.9 | 434.4 | 2.58× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,700.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 1,950.0 | 2.59× faster |
| Output reuse: less equal | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| in-place power | 1,024 elements | 1,300.0 | 500.0 | 2.60× faster |
| tan | 3 elements | 399.0 | 153.4 | 2.60× faster |
| operator.matmul | 1,024 elements | 1,102.0 | 423.5 | 2.60× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 365.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,650.0 | 2.61× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,650.0 | 2.61× faster |
| operator.left shift | 3 elements | 478.2 | 183.4 | 2.61× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 600.0 | 230.0 | 2.61× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,850.0 | 9,900.0 | 2.61× faster |
| logical not | 3 elements | 394.6 | 151.1 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,650.0 | 9,800.0 | 2.62× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,700.0 | 9,800.0 | 2.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,550.0 | 4,400.0 | 2.62× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,050.0 | 400.0 | 2.62× faster |
| integer operator.less equal | 1,024 elements, int64 | 870.7 | 331.4 | 2.63× faster |
| shape | 3 elements | 240.5 | 91.5 | 2.63× faster |
| integer operator.multiply | 3 elements, int64 | 470.6 | 178.4 | 2.64× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 250.0 | 2.64× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,850.0 | 700.0 | 2.64× faster |
| integer operator.greater equal | 1,024 elements, int64 | 864.1 | 326.6 | 2.65× faster |
| bitwise invert | 3 elements | 394.6 | 149.1 | 2.65× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,000.0 | 6,800.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,300.0 | 2,000.0 | 2.65× faster |
| sin | 3 elements | 394.2 | 148.7 | 2.65× faster |
| cos | 3 elements | 393.8 | 148.2 | 2.66× faster |
| result type | 3 elements | 210.2 | 79.1 | 2.66× faster |
| transpose | 1 × 3 | 430.5 | 162.0 | 2.66× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,050.0 | 1,900.0 | 2.66× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,050.0 | 9,400.0 | 2.66× faster |
| integer positive | 3 elements, int64 | 391.9 | 147.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 900.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,550.0 | 7,700.0 | 2.67× faster |
| integer operator.subtract | 3 elements, int64 | 478.9 | 179.2 | 2.67× faster |
| nonzero | 3 elements | 589.5 | 220.5 | 2.67× faster |
| positive | 3 elements | 391.8 | 146.5 | 2.67× faster |
| result type | 1,024 elements | 210.8 | 78.8 | 2.68× faster |
| squared length | 1,024 elements | 913.6 | 341.5 | 2.68× faster |
| Output reuse: less | 512 × 3, float64 | 990.0 | 370.0 | 2.68× faster |
| integer operator.greater | 1,024 elements, int64 | 943.1 | 352.1 | 2.68× faster |
| operator.floordiv | 3 elements | 504.5 | 188.3 | 2.68× faster |
| invert | 3 elements | 396.8 | 148.1 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 24,950.0 | 9,300.0 | 2.68× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,100.0 | 1,900.0 | 2.68× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| operator.xor | 3 elements | 473.7 | 176.2 | 2.69× faster |
| shape | 1,024 elements | 234.0 | 87.0 | 2.69× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 24,750.0 | 9,200.0 | 2.69× faster |
| concatenate | 3 elements | 795.5 | 295.5 | 2.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,300.0 | 2.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 1,300.0 | 2.69× faster |
| reshape | 3 elements | 735.0 | 273.0 | 2.69× faster |
| sign | 3 elements | 401.0 | 148.9 | 2.69× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,500.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,300.0 | 2,700.0 | 2.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,300.0 | 2,700.0 | 2.70× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,130.0 | 415.0 | 2.72× faster |
| integer negative | 3 elements, int64 | 399.7 | 146.7 | 2.72× faster |
| Output reuse: not equal | 512 × 3, float64 | 1,010.0 | 370.0 | 2.73× faster |
| absolute | 3 elements | 412.1 | 150.9 | 2.73× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,700.0 | 7,200.0 | 2.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 1,900.0 | 2.74× faster |
| inner | 1,024 elements | 1,200.5 | 438.0 | 2.74× faster |
| bitwise not | 3 elements | 408.8 | 148.7 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,650.0 | 600.0 | 2.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,500.0 | 2,000.0 | 2.75× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 240.0 | 2.75× faster |
| integer operator.negative | 1,024 elements, int64 | 717.4 | 260.7 | 2.75× faster |
| Arguments: interp period | 512 elements | 20,945.0 | 7,590.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| Arguments: searchsorted right | 512 elements | 1,160.0 | 420.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 25,700.0 | 9,300.0 | 2.76× faster |
| integer abs | 3 elements, int64 | 394.7 | 142.7 | 2.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 650.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,800.0 | 6,400.0 | 2.78× faster |
| unravel index | 3 elements | 957.5 | 343.5 | 2.79× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,900.0 | 2.79× faster |
| integer absolute | 3 elements, int64 | 390.8 | 139.8 | 2.80× faster |
| integer operator.power | 3 elements, int64 | 460.7 | 164.8 | 2.80× faster |
| integer maximum | 3 elements, int64 | 429.9 | 153.6 | 2.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,400.0 | 500.0 | 2.80× faster |
| Output reuse: invert | 512 × 3, int64 | 1,260.0 | 450.0 | 2.80× faster |
| count nonzero | 3 elements | 318.0 | 113.5 | 2.80× faster |
| indices | 32 × 32 | 4,237.5 | 1,510.5 | 2.81× faster |
| integer operator.remainder | 3 elements, int64 | 471.6 | 168.1 | 2.81× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,050.0 | 1,800.0 | 2.81× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,600.0 | 2,700.0 | 2.81× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,200.0 | 1,490.0 | 2.82× faster |
| bitwise invert | 1,024 elements | 1,061.5 | 376.3 | 2.82× faster |
| integer subtract | 1,024 elements, int64 | 1,093.2 | 386.6 | 2.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,100.0 | 7,100.0 | 2.83× faster |
| integer operator.bitwise and | 3 elements, int64 | 457.8 | 161.7 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 240.0 | 2.83× faster |
| bitwise not | 1,024 elements | 1,065.2 | 375.2 | 2.84× faster |
| integer minimum | 3 elements, int64 | 432.1 | 152.0 | 2.84× faster |
| invert | 1,024 elements | 1,064.3 | 372.7 | 2.86× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,000.0 | 6,300.0 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 350.0 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 455.2 | 159.0 | 2.86× faster |
| 3D vector absolute value | pre-existing rows | 393.0 | 137.1 | 2.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,500.0 | 2.87× faster |
| integer operator.bitwise or | 3 elements, int64 | 467.1 | 162.9 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 456.2 | 158.7 | 2.87× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,150.0 | 400.0 | 2.88× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,645.0 | 920.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.less equal | 3 elements, int64 | 457.0 | 158.4 | 2.89× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,385.6 | 479.9 | 2.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 462.1 | 159.7 | 2.89× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,750.0 | 2.91× faster |
| Output reuse: fmin | 8 × 3, float64 | 700.0 | 240.0 | 2.92× faster |
| Output reuse: round | 8 × 3, float64 | 1,110.0 | 380.0 | 2.92× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,575.0 | 880.0 | 2.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,600.0 | 2.94× faster |
| Output reuse: copysign | 8 × 3, float64 | 705.0 | 240.0 | 2.94× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| abs | 3 elements | 409.4 | 138.6 | 2.95× faster |
| integer operator.greater | 3 elements, int64 | 499.5 | 168.9 | 2.96× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,450.0 | 2.97× faster |
| Array protocol: contains | 1,024 int64 elements | 2,387.3 | 804.6 | 2.97× faster |
| negative | 3 elements | 405.6 | 135.8 | 2.99× faster |
| empty like | 1,024 elements | 503.5 | 168.5 | 2.99× faster |
| concatenate | 1,024 elements | 1,487.0 | 497.0 | 2.99× faster |
| integer operator.equal | 1,024 elements, int64 | 838.1 | 279.8 | 3.00× faster |
| argmin | 1,024 elements | 1,356.5 | 452.5 | 3.00× faster |
| 2D vector absolute value | pre-existing rows | 397.5 | 132.5 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,900.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise and | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 1,500.0 | 500.0 | 3.00× faster |
| integer operator.greater equal | 3 elements, int64 | 470.4 | 156.7 | 3.00× faster |
| 3D vector unary plus | pre-existing rows | 406.8 | 135.3 | 3.01× faster |
| integer operator.not equal | 1,024 elements, int64 | 855.0 | 284.2 | 3.01× faster |
| 2D vector unary plus | pre-existing rows | 409.6 | 135.8 | 3.02× faster |
| random.rand | 1,024 elements | 7,306.0 | 2,417.5 | 3.02× faster |
| sqrt | 3 elements | 391.5 | 129.2 | 3.03× faster |
| squared distance | 1,024 elements | 2,000.2 | 659.5 | 3.03× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,440.0 | 2,120.0 | 3.04× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,150.0 | 1,030.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| transpose | 16 × 64 | 485.0 | 158.0 | 3.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,400.0 | 3.07× faster |
| integer operator.invert | 1,024 elements, int64 | 1,051.3 | 341.8 | 3.08× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| Output reuse: fmax | 8 × 3, float64 | 730.0 | 235.0 | 3.11× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,490.0 | 800.0 | 3.11× faster |
| where | 1,024 elements | 2,202.7 | 706.8 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| integer operator.negative | 3 elements, int64 | 407.7 | 130.7 | 3.12× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 720.0 | 230.0 | 3.13× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,500.0 | 3.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,850.0 | 3.14× faster |
| squeeze | 1 × 3 | 382.5 | 122.0 | 3.14× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,100.0 | 4,490.0 | 3.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,250.0 | 3,900.0 | 3.14× faster |
| Array method: prod | 3 elements | 718.0 | 228.5 | 3.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,400.0 | 1,400.0 | 3.14× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,140.0 | 680.0 | 3.15× faster |
| integer operator.positive | 3 elements, int64 | 405.9 | 128.5 | 3.16× faster |
| Output reuse: argmin | 8 × 3, float64 | 980.0 | 310.0 | 3.16× faster |
| Array method: prod | 1,024 elements | 1,886.5 | 596.0 | 3.17× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,110.0 | 350.0 | 3.17× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 730.0 | 230.0 | 3.17× faster |
| integer operator.invert | 3 elements, int64 | 407.6 | 128.3 | 3.18× faster |
| sort | 3 elements, non-monotonic | 992.5 | 312.0 | 3.18× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,600.0 | 3.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,840.0 | 890.0 | 3.19× faster |
| integer divmod | 1,024 elements, int64 | 9,242.7 | 2,888.8 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| in-place bitwise xor | 1,024 elements | 1,600.0 | 500.0 | 3.20× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,650.0 | 3.21× faster |
| operator.divmod | 1,024 elements | 9,006.7 | 2,803.0 | 3.21× faster |
| Arguments: index range | 512 × 3, float64 | 29,595.0 | 9,210.0 | 3.21× faster |
| Output reuse: argmax | 8 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| frombuffer.offset | 3 elements | 522.0 | 161.5 | 3.23× faster |
| take | 1,024 elements | 4,675.0 | 1,438.5 | 3.25× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 650.0 | 200.0 | 3.25× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,090.0 | 950.0 | 3.25× faster |
| Output reuse: clip | 8 × 3, float64 | 2,180.0 | 670.0 | 3.25× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,615.0 | 1,110.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,500.0 | 3.27× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 1,800.0 | 3.28× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,250.0 | 1,600.0 | 3.28× faster |
| bool | scalar 1,024 | 290.5 | 88.5 | 3.28× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,510.0 | 460.0 | 3.28× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,400.0 | 3.29× faster |
| Output reuse: minimum | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| unique: return counts | 512 elements | 14,365.0 | 4,365.0 | 3.29× faster |
| Arguments: fromiter count | 512 Python integers | 8,900.0 | 2,700.0 | 3.30× faster |
| divmod | 1,024 elements | 14,463.0 | 4,383.1 | 3.30× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,650.0 | 500.0 | 3.30× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,200.0 | 4,900.0 | 3.31× faster |
| bool | scalar 3 | 291.0 | 88.0 | 3.31× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,300.0 | 1,900.0 | 3.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,300.0 | 1,900.0 | 3.32× faster |
| frombuffer.offset | 1,024 elements | 532.5 | 160.5 | 3.32× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,530.0 | 460.0 | 3.33× faster |
| bincount | 1,024 elements | 1,622.5 | 487.5 | 3.33× faster |
| copy | 1,024 elements | 915.5 | 275.0 | 3.33× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,500.0 | 3.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,420.0 | 1,025.0 | 3.34× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,254.5 | 375.2 | 3.34× faster |
| integer operator.absolute | 3 elements, int64 | 407.7 | 121.8 | 3.35× faster |
| linspace: dtype=float64 | 512 samples | 7,115.0 | 2,120.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,435.0 | 720.0 | 3.38× faster |
| Output reuse: sum | 512 × 3, float64 | 7,230.0 | 2,135.0 | 3.39× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,300.0 | 4,800.0 | 3.40× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,300.0 | 4,500.0 | 3.40× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,300.0 | 4,500.0 | 3.40× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 1,500.0 | 3.40× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D vector negation | pre-existing rows | 420.4 | 123.4 | 3.41× faster |
| Array method: all | 1,024 elements | 2,547.3 | 745.4 | 3.42× faster |
| eye | 32 × 32 | 1,660.0 | 485.5 | 3.42× faster |
| Arguments: index range | 8 × 3, float64 | 2,330.0 | 680.0 | 3.43× faster |
| 3D vector negation | pre-existing rows | 423.6 | 123.6 | 3.43× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,800.0 | 1,400.0 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 7,200.0 | 2,100.0 | 3.43× faster |
| Array method: min | 3 elements | 673.6 | 196.3 | 3.43× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,250.0 | 655.0 | 3.44× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,440.0 | 710.0 | 3.44× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,720.0 | 500.0 | 3.44× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,210.0 | 350.0 | 3.46× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,350.0 | 390.0 | 3.46× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,200.0 | 1,500.0 | 3.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,600.0 | 1,900.0 | 3.47× faster |
| count nonzero | 1,024 elements | 1,053.5 | 303.0 | 3.48× faster |
| integer floor divide | 1,024 elements, int64 | 7,791.1 | 2,235.9 | 3.48× faster |
| fromiter | 1,024 elements | 18,073.5 | 5,182.5 | 3.49× faster |
| column stack | 3 elements | 2,299.0 | 658.5 | 3.49× faster |
| linspace: dtype=bool | 512 samples | 8,110.0 | 2,320.0 | 3.50× faster |
| vecdot | 1,024 elements | 981.0 | 280.5 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| Output reuse: positive | 512 × 3, float64 | 980.0 | 280.0 | 3.50× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,535.0 | 2,720.0 | 3.51× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,545.0 | 440.0 | 3.51× faster |
| random.uniform | 1,024 elements | 9,349.0 | 2,659.5 | 3.52× faster |
| Array method: max | 3 elements | 694.2 | 196.6 | 3.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 1,500.0 | 3.53× faster |
| Array method: sum | 1,024 elements | 952.7 | 269.4 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,560.0 | 440.0 | 3.55× faster |
| random.rand | 3 elements | 702.5 | 198.0 | 3.55× faster |
| array equal | 3 elements | 1,618.5 | 455.5 | 3.55× faster |
| isclose | 1,024 elements | 20,095.5 | 5,634.0 | 3.57× faster |
| operator.floordiv | 1,024 elements | 8,281.8 | 2,320.3 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 409.5 | 114.5 | 3.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 990.9 | 276.1 | 3.59× faster |
| 2D vector addition | indexed row, tuple as right operand | 990.6 | 275.6 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| divmod | 3 elements | 1,144.6 | 317.8 | 3.60× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 981.1 | 272.2 | 3.60× faster |
| moveaxis | 16 × 64 | 2,542.5 | 705.0 | 3.61× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,947.0 | 9,107.9 | 3.62× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,560.0 | 430.0 | 3.63× faster |
| diag | 3 elements | 1,301.0 | 358.5 | 3.63× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,700.0 | 3.63× faster |
| 2D vector addition | indexed row, tuple as left operand | 983.9 | 270.9 | 3.63× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 1,400.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,400.0 | 3,400.0 | 3.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,715.0 | 470.0 | 3.65× faster |
| array equiv | 3 elements | 2,132.5 | 583.5 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 989.7 | 270.7 | 3.66× faster |
| diag | 32 elements | 1,716.0 | 468.5 | 3.66× faster |
| fliplr | 1,024 elements | 458.0 | 125.0 | 3.66× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,700.0 | 2,100.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,020.6 | 278.2 | 3.67× faster |
| linspace: dtype=int64 | 512 samples | 8,810.0 | 2,400.0 | 3.67× faster |
| fliplr | 3 elements | 461.0 | 125.5 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,026.1 | 278.1 | 3.69× faster |
| vstack | 1,024 elements | 3,477.0 | 941.5 | 3.69× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 983.2 | 265.6 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,003.2 | 270.9 | 3.70× faster |
| cumsum | 1,024 elements | 4,370.0 | 1,180.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 1,350.0 | 3.70× faster |
| arange | 3 elements | 496.0 | 133.9 | 3.70× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,150.0 | 580.0 | 3.71× faster |
| moveaxis | 1 × 3 | 2,386.0 | 643.5 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 700.0 | 3.71× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 350.0 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,034.6 | 278.5 | 3.71× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,710.0 | 460.0 | 3.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,630.0 | 1,245.0 | 3.72× faster |
| flatnonzero | 3 elements | 1,145.5 | 307.5 | 3.73× faster |
| ix  | 1,024 elements | 2,099.4 | 563.4 | 3.73× faster |
| integer add | 1,024 elements, int64 | 1,134.1 | 304.3 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,036.2 | 277.3 | 3.74× faster |
| Output reuse: equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Output reuse: not equal | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| Output reuse: less | 8 × 3, float64 | 710.0 | 190.0 | 3.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,685.0 | 1,250.0 | 3.75× faster |
| ptp | 1,024 elements | 3,061.5 | 816.5 | 3.75× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,029.2 | 274.0 | 3.76× faster |
| linspace: retstep=True | 512 samples | 6,650.0 | 1,770.0 | 3.76× faster |
| vstack | 3 elements | 2,570.0 | 683.0 | 3.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,745.0 | 1,260.0 | 3.77× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,023.5 | 270.5 | 3.78× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 983.5 | 259.6 | 3.79× faster |
| intp | scalar 1,024 | 341.0 | 90.0 | 3.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,650.0 | 3,600.0 | 3.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,045.9 | 274.6 | 3.81× faster |
| Array protocol: iter | 1,024 int64 elements | 33,246.0 | 8,722.5 | 3.81× faster |
| trace | 32 × 32 | 1,278.5 | 335.0 | 3.82× faster |
| linspace: endpoint=False | 512 samples | 5,500.0 | 1,440.0 | 3.82× faster |
| isneginf | 1,024 elements | 2,686.0 | 703.0 | 3.82× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,680.0 | 960.0 | 3.83× faster |
| int64 | scalar 3 | 322.0 | 84.0 | 3.83× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,650.0 | 950.0 | 3.84× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 1,300.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,900.0 | 3,600.0 | 3.86× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 1,500.0 | 3.87× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,016.0 | 262.2 | 3.87× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,600.0 | 3.88× faster |
| amin | 1,024 elements | 1,662.7 | 428.8 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 759.5 | 195.8 | 3.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,600.0 | 3,500.0 | 3.89× faster |
| eye | 2 × 2 | 1,447.0 | 372.0 | 3.89× faster |
| ix  | 3 elements | 2,098.4 | 538.4 | 3.90× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,000.0 | 2,300.0 | 3.91× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,440.0 | 2,410.0 | 3.92× faster |
| unique: return index | 512 elements | 15,730.0 | 4,015.0 | 3.92× faster |
| diff | 3 elements | 2,247.0 | 573.5 | 3.92× faster |
| Array protocol: iter | 3 int64 elements | 613.0 | 155.9 | 3.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,600.0 | 3,200.0 | 3.94× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,200.0 | 3.94× faster |
| Array method: any | 3 elements | 1,435.5 | 364.5 | 3.94× faster |
| int64 | scalar 1,024 | 325.0 | 82.5 | 3.94× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,800.0 | 3,500.0 | 3.94× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,760.0 | 700.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| Output reuse: less equal | 8 × 3, float64 | 710.0 | 180.0 | 3.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 730.0 | 185.0 | 3.95× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,580.0 | 400.0 | 3.95× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,850.0 | 720.0 | 3.96× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,150.0 | 1,300.0 | 3.96× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,350.0 | 1,600.0 | 3.97× faster |
| distance | 1,024 elements | 2,839.2 | 715.3 | 3.97× faster |
| array equiv | 1,024 elements | 3,090.5 | 777.5 | 3.97× faster |
| 2D vector addition | existing row, tuple as right operand | 757.2 | 190.1 | 3.98× faster |
| 3D vector subtraction | existing row, tuple as right operand | 805.8 | 202.3 | 3.98× faster |
| integer operator.add | 1,024 elements, int64 | 1,181.0 | 296.1 | 3.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 1,800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,400.0 | 1,600.0 | 4.00× faster |
| in-place left shift | 1,024 elements | 1,600.0 | 400.0 | 4.00× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,240.0 | 310.0 | 4.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 800.0 | 200.0 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,720.0 | 680.0 | 4.00× faster |
| arange | 1,024 elements | 804.4 | 200.6 | 4.01× faster |
| allclose | 1,024 elements | 22,708.5 | 5,646.0 | 4.02× faster |
| clip | 1,024 elements | 2,785.9 | 691.8 | 4.03× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 1,800.0 | 4.03× faster |
| Output reuse: greater | 8 × 3, float64 | 725.0 | 180.0 | 4.03× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 3,300.0 | 4.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 806.7 | 199.9 | 4.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,200.0 | 5,500.0 | 4.04× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 195.0 | 4.05× faster |
| determinant | 32 × 32 | 10,515.5 | 2,594.7 | 4.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,600.0 | 3,600.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,600.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 887.6 | 217.6 | 4.08× faster |
| array equal | 1,024 elements | 2,677.0 | 653.5 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,300.0 | 3,000.0 | 4.10× faster |
| Arguments: take clip | 8 × 3, float64 | 1,230.0 | 300.0 | 4.10× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,065.0 | 3,180.0 | 4.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,800.0 | 3,600.0 | 4.11× faster |
| Arguments: searchsorted right | 8 elements | 1,110.0 | 270.0 | 4.11× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,700.0 | 4.12× faster |
| amax | 1,024 elements | 1,590.7 | 386.2 | 4.12× faster |
| positive | 1,024 elements | 874.2 | 212.1 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,300.0 | 5,400.0 | 4.13× faster |
| identity | 2 × 2 | 1,698.5 | 411.0 | 4.13× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| take | 3 elements | 1,129.0 | 272.0 | 4.15× faster |
| stack | 1,024 elements | 3,463.7 | 834.4 | 4.15× faster |
| 3D vector addition | existing row, tuple as right operand | 796.4 | 191.8 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 650.0 | 4.15× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,330.0 | 320.0 | 4.16× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,290.0 | 310.0 | 4.16× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 762.6 | 182.5 | 4.18× faster |
| trace | 1 × 3 | 1,275.0 | 305.0 | 4.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,650.0 | 3,500.0 | 4.19× faster |
| linalg.det | 32 × 32 | 10,809.0 | 2,581.9 | 4.19× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D vector subtraction | existing row, tuple as right operand | 774.2 | 184.6 | 4.19× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,785.0 | 1,140.0 | 4.20× faster |
| Output reuse: right shift | 8 × 3, int64 | 820.0 | 195.0 | 4.21× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 772.8 | 183.5 | 4.21× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,365.0 | 560.0 | 4.22× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,250.0 | 2,900.0 | 4.22× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,650.0 | 1,100.0 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 772.5 | 182.6 | 4.23× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,270.0 | 300.0 | 4.23× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 756.7 | 178.6 | 4.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,350.0 | 790.0 | 4.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 791.1 | 186.3 | 4.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,650.0 | 3,450.0 | 4.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,100.0 | 1,200.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,600.0 | 1,550.0 | 4.26× faster |
| Output reuse: cumsum | 512 × 3, float64 | 7,160.0 | 1,680.0 | 4.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 1,500.0 | 4.27× faster |
| identity | 32 × 32 | 2,257.0 | 527.5 | 4.28× faster |
| Output reuse: cumprod | 512 × 3, float64 | 7,150.0 | 1,670.0 | 4.28× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| meshgrid | two 32-element vectors | 14,283.0 | 3,331.0 | 4.29× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,500.0 | 2,900.0 | 4.31× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,500.0 | 2,900.0 | 4.31× faster |
| ravel multi index | 3 elements | 1,205.5 | 279.5 | 4.31× faster |
| 2D vector addition | existing row, tuple as left operand | 782.0 | 181.2 | 4.32× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,850.0 | 3,200.0 | 4.33× faster |
| 3D vector subtraction | existing row, tuple as left operand | 807.9 | 186.5 | 4.33× faster |
| cross | 1,024 × 3 | 26,214.0 | 6,051.2 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,500.0 | 1,500.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,430.0 | 330.0 | 4.33× faster |
| 3D vector addition | existing row, tuple as left operand | 798.9 | 184.1 | 4.34× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,950.0 | 1,600.0 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 800.2 | 183.6 | 4.36× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,200.0 | 1,650.0 | 4.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,550.0 | 1,500.0 | 4.37× faster |
| full | 3 elements | 858.5 | 196.5 | 4.37× faster |
| broadcast arrays | 3 elements | 1,503.5 | 344.0 | 4.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,250.0 | 2,800.0 | 4.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,000.0 | 3,200.0 | 4.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,250.0 | 2,800.0 | 4.38× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,750.0 | 400.0 | 4.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,600.0 | 3,100.0 | 4.39× faster |
| broadcast arrays | 1,024 elements | 1,507.5 | 343.5 | 4.39× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,910.0 | 890.0 | 4.39× faster |
| rollaxis | 1 × 3 | 822.0 | 187.0 | 4.40× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,500.0 | 4.40× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,100.0 | 700.0 | 4.43× faster |
| isposinf | 1,024 elements | 3,358.0 | 757.0 | 4.44× faster |
| around | 1,024 elements | 1,663.5 | 375.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 7,100.0 | 1,600.0 | 4.44× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,600.0 | 4.44× faster |
| integer positive | 1,024 elements, int64 | 945.6 | 212.6 | 4.45× faster |
| rollaxis | 16 × 64 | 830.5 | 186.5 | 4.45× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,840.0 | 1,760.0 | 4.45× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,400.0 | 4,800.0 | 4.46× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,600.0 | 3,050.0 | 4.46× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,450.0 | 4,800.0 | 4.47× faster |
| prod | 1,024 elements | 2,602.0 | 581.0 | 4.48× faster |
| degrees | 1,024 elements | 2,064.1 | 459.3 | 4.49× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,400.0 | 3,200.0 | 4.50× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,450.0 | 2,100.0 | 4.50× faster |
| Output reuse: stack | 8 × 3, float64 | 2,970.0 | 660.0 | 4.50× faster |
| expand dims | 1,024 elements | 1,548.0 | 344.0 | 4.50× faster |
| rad2deg | 1,024 elements | 2,074.0 | 460.7 | 4.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,420.0 | 1,640.0 | 4.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 550.0 | 4.55× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 900.0 | 4.56× faster |
| integer true divide | 3 elements, int64 | 964.4 | 211.4 | 4.56× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,100.0 | 4,400.0 | 4.57× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,170.0 | 475.0 | 4.57× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,200.0 | 4,400.0 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,450.0 | 1,400.0 | 4.61× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,300.0 | 4,400.0 | 4.61× faster |
| Output reuse: var | 512 × 3, float64 | 28,955.0 | 6,265.0 | 4.62× faster |
| intp | scalar 3 | 417.0 | 90.0 | 4.63× faster |
| integer divide | 3 elements, int64 | 970.3 | 209.3 | 4.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| diff | 1,024 elements | 3,223.5 | 695.0 | 4.64× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,250.0 | 700.0 | 4.64× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,900.0 | 4,500.0 | 4.64× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 816.5 | 175.8 | 4.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,860.0 | 400.0 | 4.65× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,490.0 | 320.0 | 4.66× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,190.0 | 470.0 | 4.66× faster |
| round | 1,024 elements | 1,596.3 | 342.5 | 4.66× faster |
| expand dims | 3 elements | 1,615.0 | 346.5 | 4.66× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,450.0 | 3,100.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 900.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,600.0 | 4,200.0 | 4.67× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,800.0 | 2,100.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,400.0 | 300.0 | 4.67× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,400.0 | 300.0 | 4.67× faster |
| vecdot | 3 elements | 848.0 | 181.5 | 4.67× faster |
| full like | 3 elements | 1,201.0 | 256.5 | 4.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 19,700.0 | 4,200.0 | 4.69× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 4,450.0 | 4.70× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,200.0 | 4,300.0 | 4.70× faster |
| outer | 1,024 elements | 16,797.5 | 3,571.5 | 4.70× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,510.0 | 530.0 | 4.74× faster |
| all | 1,024 elements | 3,258.7 | 687.3 | 4.74× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,050.0 | 4.76× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,300.0 | 4.77× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 2,600.0 | 4.77× faster |
| Arguments: var correction | 512 × 3, float64 | 27,970.0 | 5,860.0 | 4.77× faster |
| Output reuse: std | 512 × 3, float64 | 30,705.0 | 6,420.0 | 4.78× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 700.0 | 4.79× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,150.0 | 2,950.0 | 4.80× faster |
| integer operator.positive | 1,024 elements, int64 | 924.8 | 192.7 | 4.80× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 500.0 | 4.80× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,600.0 | 750.0 | 4.80× faster |
| Arguments: var ddof | 512 × 3, float64 | 28,405.0 | 5,910.0 | 4.81× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,490.0 | 310.0 | 4.81× faster |
| interp.unordered | 3 elements | 976.5 | 203.0 | 4.81× faster |
| interp | 3 elements | 1,056.5 | 219.5 | 4.81× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,830.0 | 380.0 | 4.82× faster |
| matmul | 3 elements | 885.5 | 183.3 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,500.0 | 3,000.0 | 4.83× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 350.0 | 4.86× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,150.0 | 2,500.0 | 4.86× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 590.0 | 4.86× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: std ddof | 512 × 3, float64 | 29,440.0 | 6,010.0 | 4.90× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,000.0 | 4.90× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,825.0 | 780.0 | 4.90× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,300.0 | 2,100.0 | 4.90× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,290.0 | 670.0 | 4.91× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| nonzero | 1,024 elements | 4,669.5 | 949.5 | 4.92× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,200.0 | 4,100.0 | 4.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,200.0 | 850.0 | 4.94× faster |
| stack | 3 elements | 2,452.9 | 496.2 | 4.94× faster |
| full like | 1,024 elements | 1,529.0 | 308.0 | 4.96× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,995.0 | 5,830.0 | 4.97× faster |
| Arguments: std correction | 512 × 3, float64 | 29,180.0 | 5,840.0 | 5.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 300.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 400.0 | 5.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,500.0 | 700.0 | 5.00× faster |
| in-place bitwise and | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise or | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place bitwise xor | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place left shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| in-place right shift | 3 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,950.0 | 390.0 | 5.00× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,405.0 | 2,080.0 | 5.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,285.0 | 5,830.0 | 5.02× faster |
| flatnonzero | 1,024 elements | 5,090.0 | 1,013.0 | 5.02× faster |
| searchsorted | 1,024 elements | 15,834.0 | 3,147.5 | 5.03× faster |
| broadcast shapes | 1,024 elements | 1,427.0 | 283.5 | 5.03× faster |
| broadcast shapes | 3 elements | 1,431.5 | 283.5 | 5.05× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,750.0 | 4,100.0 | 5.06× faster |
| right shift | 1,024 elements | 1,881.1 | 371.5 | 5.06× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 600.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,400.0 | 4,200.0 | 5.10× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 500.0 | 5.10× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,250.0 | 2,400.0 | 5.10× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,200.0 | 1,600.0 | 5.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,500.0 | 4,000.0 | 5.12× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,435.0 | 670.0 | 5.13× faster |
| full | 1,024 elements | 1,227.5 | 238.5 | 5.15× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,800.0 | 1,900.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,200.0 | 3,900.0 | 5.18× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 210.0 | 5.19× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 4,100.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,600.0 | 500.0 | 5.20× faster |
| where | 3 elements | 983.4 | 189.1 | 5.20× faster |
| Output reuse: mean | 512 × 3, float64 | 10,910.0 | 2,090.0 | 5.22× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,515.0 | 670.0 | 5.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 200.0 | 5.25× faster |
| broadcast to | 3 elements | 2,428.0 | 462.0 | 5.26× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 8,150.0 | 1,550.0 | 5.26× faster |
| Output reuse: radians | 512 × 3, float64 | 2,690.0 | 510.0 | 5.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,500.0 | 1,800.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,400.0 | 1,400.0 | 5.29× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,850.0 | 350.0 | 5.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,800.0 | 1,850.0 | 5.30× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,650.0 | 500.0 | 5.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,300.0 | 5.31× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,261.0 | 4,741.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,600.0 | 1,800.0 | 5.33× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,490.0 | 840.0 | 5.35× faster |
| broadcast to | 1,024 elements | 2,477.5 | 461.0 | 5.37× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,580.0 | 850.0 | 5.39× faster |
| fabs | 1,024 elements | 2,703.0 | 501.5 | 5.39× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,880.0 | 1,830.0 | 5.40× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| hstack | 1,024 elements | 2,284.9 | 422.5 | 5.41× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,870.0 | 3,290.0 | 5.43× faster |
| Arguments: unique equal nan | 512 elements | 14,300.0 | 2,630.0 | 5.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 1,250.0 | 5.44× faster |
| integer operator.matmul | 3 elements, int64 | 891.9 | 163.9 | 5.44× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,170.0 | 1,315.0 | 5.45× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,300.0 | 5.46× faster |
| argmax | 3 elements | 1,042.0 | 190.5 | 5.47× faster |
| searchsorted | 3 elements | 1,103.5 | 201.0 | 5.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 600.0 | 5.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,200.0 | 5.50× faster |
| integer operator.true divide | 3 elements, int64 | 1,061.8 | 192.6 | 5.51× faster |
| argmin | 3 elements | 1,094.0 | 198.0 | 5.53× faster |
| Output reuse: prod | 512 × 3, float64 | 6,555.0 | 1,185.0 | 5.53× faster |
| argsort | 3 elements, non-monotonic | 1,309.5 | 236.0 | 5.55× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,580.0 | 645.0 | 5.55× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 16,100.0 | 2,900.0 | 5.55× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 2,900.0 | 5.55× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,880.0 | 3,940.0 | 5.55× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,220.0 | 1,120.0 | 5.55× faster |
| hypot | 1,024 elements | 5,521.0 | 990.8 | 5.57× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,620.0 | 470.0 | 5.57× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,700.0 | 1,200.0 | 5.58× faster |
| Arguments: take clip | 512 × 3, float64 | 6,240.0 | 1,115.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,400.0 | 250.0 | 5.60× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,700.0 | 2,800.0 | 5.61× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,300.0 | 5.61× faster |
| array | 1,024 elements | 35,387.0 | 6,281.0 | 5.63× faster |
| operator.right shift | 1,024 elements | 2,021.7 | 358.8 | 5.63× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,650.0 | 1,000.0 | 5.65× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 1,200.0 | 5.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,595.0 | 805.0 | 5.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 350.0 | 5.71× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,750.0 | 2,230.0 | 5.72× faster |
| Array protocol: repr | 1,024 int64 elements | 35,632.0 | 6,231.9 | 5.72× faster |
| Array method: mean | 1,024 elements | 3,004.0 | 524.0 | 5.73× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,200.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,750.0 | 1,000.0 | 5.75× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,200.0 | 5.75× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,990.0 | 520.0 | 5.75× faster |
| left shift | 1,024 elements | 1,556.0 | 270.6 | 5.75× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 210.0 | 5.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D vector cross product | pre-existing rows | 483.3 | 83.6 | 5.78× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 16,800.0 | 2,900.0 | 5.79× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 1,200.0 | 5.83× faster |
| repeat | 1,024 elements | 7,006.5 | 1,198.0 | 5.85× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 74,475.0 | 12,690.0 | 5.87× faster |
| interp | 1,024 elements | 8,087.0 | 1,376.5 | 5.88× faster |
| around | 3 elements | 1,143.0 | 194.5 | 5.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 900.0 | 5.89× faster |
| random.randint | 1,024 elements | 12,771.0 | 2,157.0 | 5.92× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,800.0 | 5.93× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 1,150.0 | 6.00× faster |
| repeat | 3 elements | 1,180.0 | 195.5 | 6.04× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 17,600.0 | 2,900.0 | 6.07× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,940.0 | 11,010.0 | 6.08× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,700.0 | 1,100.0 | 6.09× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 17,700.0 | 2,900.0 | 6.10× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,470.0 | 240.0 | 6.13× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,400.0 | 3,000.0 | 6.13× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 75,300.0 | 12,275.0 | 6.13× faster |
| Array method: sum | 3 elements | 676.1 | 110.0 | 6.15× faster |
| sort | 1,024 elements, non-monotonic, repeated | 22,224.5 | 3,612.5 | 6.15× faster |
| array split | 1,024 elements | 7,280.0 | 1,182.5 | 6.16× faster |
| split | 3 elements | 7,170.5 | 1,148.0 | 6.25× faster |
| sum | 1,024 elements | 1,740.5 | 278.5 | 6.25× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,125.0 | 980.0 | 6.25× faster |
| split | 1,024 elements | 8,210.0 | 1,311.5 | 6.26× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,570.0 | 730.0 | 6.26× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,650.0 | 900.0 | 6.28× faster |
| Output reuse: amin | 8 × 3, float64 | 2,200.0 | 350.0 | 6.29× faster |
| Output reuse: stack | 512 × 3, float64 | 8,945.0 | 1,420.0 | 6.30× faster |
| array split | 3 elements | 6,367.0 | 1,009.5 | 6.31× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,725.0 | 3,760.0 | 6.31× faster |
| meshgrid | two 3-element vectors | 12,807.5 | 2,010.0 | 6.37× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 800.0 | 6.38× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,120.0 | 960.0 | 6.38× faster |
| zeros like: dtype=bool | 512 elements | 1,340.0 | 210.0 | 6.38× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,600.0 | 1,500.0 | 6.40× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 3,000.0 | 6.40× faster |
| operator.left shift | 1,024 elements | 1,762.4 | 274.7 | 6.42× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,745.0 | 10,865.0 | 6.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,650.0 | 1,500.0 | 6.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 19,300.0 | 3,000.0 | 6.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,800.0 | 900.0 | 6.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,800.0 | 900.0 | 6.44× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,980.0 | 3,100.0 | 6.45× faster |
| operator.matmul | 3 elements | 945.0 | 146.5 | 6.45× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,750.0 | 1,200.0 | 6.46× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 1,500.0 | 6.47× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,700.0 | 1,500.0 | 6.47× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,735.0 | 3,050.0 | 6.47× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: amax | 8 × 3, float64 | 2,210.0 | 340.0 | 6.50× faster |
| Array method: all | 3 elements | 1,325.4 | 202.2 | 6.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 800.0 | 6.62× faster |
| zeros like: dtype=float | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| deg2rad | 1,024 elements | 2,063.0 | 310.5 | 6.64× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 20,000.0 | 3,000.0 | 6.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 300.0 | 6.67× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,000.0 | 450.0 | 6.67× faster |
| Output reuse: argmin | 512 × 3, float64 | 6,005.0 | 900.0 | 6.67× faster |
| zeros like: dtype=int | 8 elements | 1,335.0 | 200.0 | 6.67× faster |
| radians | 1,024 elements | 2,078.6 | 310.6 | 6.69× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,700.0 | 850.0 | 6.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,700.0 | 400.0 | 6.75× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,050.0 | 450.0 | 6.78× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 20,400.0 | 3,000.0 | 6.80× faster |
| argwhere | 1,024 elements | 7,365.4 | 1,082.4 | 6.80× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 2,800.0 | 6.82× faster |
| zeros like: dtype=int | 512 elements | 1,510.0 | 220.0 | 6.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 400.0 | 6.88× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 22,050.0 | 3,200.0 | 6.89× faster |
| ravel multi index | 1,024 elements | 7,117.5 | 1,031.5 | 6.90× faster |
| nansum | 1,024 elements, finite/NaN | 10,319.5 | 1,494.0 | 6.91× faster |
| ones | 1,024 elements | 1,246.7 | 180.2 | 6.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,450.0 | 1,500.0 | 6.97× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,495.0 | 500.0 | 6.99× faster |
| Array method: mean | 3 elements | 2,446.5 | 350.0 | 6.99× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| zeros like: dtype=float | 512 elements | 1,540.0 | 220.0 | 7.00× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,370.0 | 910.0 | 7.00× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 7,025.0 | 1,000.0 | 7.02× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 19,800.0 | 2,800.0 | 7.07× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,490.0 | 350.0 | 7.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,700.0 | 800.0 | 7.12× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 4,000.0 | 560.0 | 7.14× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 25,750.0 | 3,600.0 | 7.15× faster |
| Arguments: unique options | 512 elements | 32,970.0 | 4,605.0 | 7.16× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,160.0 | 860.0 | 7.16× faster |
| std | 1,024 elements | 13,814.0 | 1,918.0 | 7.20× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,565.0 | 4,785.0 | 7.22× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 600.0 | 7.33× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,395.0 | 870.0 | 7.35× faster |
| Array method: any | 1,024 elements | 2,671.0 | 362.5 | 7.37× faster |
| prod | 3 elements | 1,411.0 | 190.0 | 7.43× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 350.0 | 7.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 313,300.0 | 42,065.0 | 7.45× faster |
| sin | 1,024 elements | 4,329.9 | 579.7 | 7.47× faster |
| cos | 1,024 elements | 4,348.7 | 582.1 | 7.47× faster |
| Output reuse: prod | 8 × 3, float64 | 1,980.0 | 265.0 | 7.47× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,500.0 | 600.0 | 7.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| Output reuse: sum | 8 × 3, float64 | 2,025.0 | 270.0 | 7.50× faster |
| ones like | 3 elements | 1,406.0 | 186.0 | 7.56× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 22,400.0 | 2,950.0 | 7.59× faster |
| inner | 3 elements | 1,029.5 | 135.5 | 7.60× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,160.0 | 675.0 | 7.64× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 26,400.0 | 3,450.0 | 7.65× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,300.0 | 430.0 | 7.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,100.0 | 7.74× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,190.0 | 410.0 | 7.78× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,790.0 | 230.0 | 7.78× faster |
| round | 3 elements | 1,144.8 | 146.6 | 7.81× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,800.0 | 3,300.0 | 7.82× faster |
| unique with inverse indices | 512 elements, int64, reversed | 28,150.0 | 3,600.0 | 7.82× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,400.0 | 430.0 | 7.91× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,060.0 | 260.0 | 7.92× faster |
| zeros like | 1,024 elements | 1,461.6 | 183.7 | 7.96× faster |
| cumsum | 3 elements | 1,610.0 | 202.0 | 7.97× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 27,100.0 | 3,400.0 | 7.97× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,920.0 | 240.0 | 8.00× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,965.0 | 7,110.0 | 8.01× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 57,250.0 | 7,050.0 | 8.12× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,250.0 | 400.0 | 8.12× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,005.0 | 245.0 | 8.18× faster |
| ones | 3 elements | 952.9 | 116.4 | 8.19× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,785.0 | 950.0 | 8.19× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,365.0 | 650.0 | 8.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 350.0 | 8.29× faster |
| Arguments: interp period | 8 elements | 10,870.0 | 1,310.0 | 8.30× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,150.0 | 500.0 | 8.30× faster |
| isneginf | 3 elements | 1,533.0 | 184.0 | 8.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,690.0 | 560.0 | 8.38× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,930.0 | 230.0 | 8.39× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,300.0 | 1,700.0 | 8.41× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,680.0 | 7,330.0 | 8.41× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,400.0 | 400.0 | 8.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,985.0 | 7,050.0 | 8.51× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 60,960.0 | 7,130.0 | 8.55× faster |
| ones like | 1,024 elements | 1,984.0 | 232.0 | 8.55× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 350.0 | 8.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,300.0 | 500.0 | 8.60× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,635.0 | 190.0 | 8.61× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 13,800.0 | 1,600.0 | 8.62× faster |
| indices | 2 × 2 | 2,931.0 | 339.0 | 8.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 61,445.0 | 7,090.0 | 8.67× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| clip | 3 elements | 2,049.0 | 234.8 | 8.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 500.0 | 8.80× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 60,955.0 | 6,900.0 | 8.83× faster |
| Output reuse: all | 8 × 3, float64 | 2,215.0 | 250.0 | 8.86× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,340.0 | 600.0 | 8.90× faster |
| unique: return index | 8 elements | 5,445.0 | 610.0 | 8.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,430.0 | 160.0 | 8.94× faster |
| any | 3 elements | 2,170.0 | 241.5 | 8.99× faster |
| mean | 1,024 elements | 3,552.5 | 395.0 | 8.99× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,580.0 | 620.0 | 9.00× faster |
| random.uniform | 3 elements | 2,174.0 | 241.5 | 9.00× faster |
| hstack | 3 elements | 1,728.1 | 190.9 | 9.05× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,840.0 | 6,590.0 | 9.08× faster |
| zeros like | 3 elements | 1,178.7 | 129.7 | 9.09× faster |
| Output reuse: any | 8 × 3, float64 | 2,190.0 | 240.0 | 9.12× faster |
| linspace | 1,024 elements | 6,457.0 | 705.3 | 9.15× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,225.0 | 570.0 | 9.17× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 500.0 | 9.20× faster |
| 3D vector dot product | pre-existing rows | 747.6 | 81.2 | 9.21× faster |
| dot | 3 elements | 750.6 | 81.5 | 9.21× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,750.0 | 190.0 | 9.21× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,940.0 | 210.0 | 9.24× faster |
| diagflat | 32 elements | 5,050.5 | 545.5 | 9.26× faster |
| amin | 3 elements | 1,305.9 | 140.8 | 9.27× faster |
| Output reuse: take | 8 × 3, float64 | 1,950.0 | 210.0 | 9.29× faster |
| 2D vector dot product | pre-existing rows | 753.2 | 80.7 | 9.33× faster |
| amax | 3 elements | 1,310.9 | 140.0 | 9.36× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 500.0 | 9.40× faster |
| ptp | 3 elements | 2,477.0 | 260.0 | 9.53× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,820.0 | 610.0 | 9.54× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Output reuse: take | 512 × 3, float64 | 6,220.0 | 640.0 | 9.72× faster |
| interp.periodic | 3 elements | 12,148.5 | 1,224.5 | 9.92× faster |
| Output reuse: all | 512 × 3, float64 | 9,580.0 | 960.0 | 9.98× faster |
| tan | 1,024 elements | 6,313.8 | 624.7 | 10.11× faster |
| outer | 3 elements | 2,239.0 | 221.5 | 10.11× faster |
| cumprod | 3 elements | 1,502.5 | 147.3 | 10.20× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,855.0 | 475.0 | 10.22× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 26,600.0 | 2,600.0 | 10.23× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,150.0 | 210.0 | 10.24× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,860.0 | 570.0 | 10.28× faster |
| diagflat | 3 elements | 4,496.5 | 433.0 | 10.38× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 26,000.0 | 2,500.0 | 10.40× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,650.0 | 1,600.0 | 10.41× faster |
| linspace: dtype=int64 | 8 samples | 7,190.0 | 690.0 | 10.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,700.0 | 1,600.0 | 10.44× faster |
| isposinf | 3 elements | 1,997.0 | 191.0 | 10.46× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,460.0 | 2,050.0 | 10.47× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,200.0 | 400.0 | 10.50× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,420.0 | 2,130.0 | 10.53× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,220.0 | 2,000.0 | 10.61× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,335.0 | 220.0 | 10.61× faster |
| sum | 3 elements | 1,407.2 | 132.5 | 10.62× faster |
| arccos | 1,024 elements | 6,680.4 | 620.2 | 10.77× faster |
| tile | 1,024 elements | 3,836.5 | 356.0 | 10.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 16,300.0 | 1,500.0 | 10.87× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,340.0 | 300.0 | 11.13× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,930.0 | 530.0 | 11.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 16,850.0 | 1,500.0 | 11.23× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 7,005.0 | 610.0 | 11.48× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,850.0 | 160.0 | 11.56× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 59,400.0 | 5,100.0 | 11.65× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 58,600.0 | 5,000.0 | 11.72× faster |
| squared length | 3 elements | 800.4 | 68.2 | 11.74× faster |
| unique: axis=0, return counts | 512 × 2 | 238,445.0 | 20,315.0 | 11.74× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,415.0 | 290.0 | 11.78× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,375.0 | 1,560.0 | 11.78× faster |
| linspace: dtype=float64 | 8 samples | 6,495.0 | 550.0 | 11.81× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,610.0 | 390.0 | 11.82× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,740.0 | 400.0 | 11.85× faster |
| 2D vector squared length | pre-existing rows | 827.8 | 69.3 | 11.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 26,600.0 | 2,200.0 | 12.09× faster |
| 3D vector squared length | pre-existing rows | 832.8 | 68.6 | 12.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 1,100.0 | 12.27× faster |
| nansum | 3 elements, finite/NaN | 4,473.0 | 363.5 | 12.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,700.0 | 300.0 | 12.33× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,600.0 | 1,100.0 | 12.36× faster |
| unique: axis=0, return index | 512 × 2 | 251,845.0 | 20,360.0 | 12.37× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 1,100.0 | 12.45× faster |
| unique with inverse indices | 512 elements, float64, reversed | 29,900.0 | 2,400.0 | 12.46× faster |
| linspace: dtype=bool | 8 samples | 6,840.0 | 545.0 | 12.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,800.0 | 1,000.0 | 12.80× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,760.0 | 215.0 | 12.84× faster |
| linspace: endpoint=False | 8 samples | 5,040.0 | 390.0 | 12.92× faster |
| mean | 3 elements | 2,911.5 | 223.5 | 13.03× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,700.0 | 1,800.0 | 13.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,600.0 | 1,100.0 | 13.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,600.0 | 1,100.0 | 13.27× faster |
| unravel index | 1,024 elements | 16,149.5 | 1,215.5 | 13.29× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 274,285.0 | 20,465.0 | 13.40× faster |
| linspace: retstep=True | 8 samples | 5,680.0 | 420.0 | 13.52× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,500.0 | 400.0 | 13.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,750.0 | 1,000.0 | 13.75× faster |
| random.seed | seed value | 1,435.5 | 101.0 | 14.21× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,300.0 | 1,000.0 | 14.30× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,730.0 | 540.0 | 14.31× faster |
| any | 1,024 elements | 3,493.5 | 242.5 | 14.41× faster |
| all | 3 elements | 2,055.9 | 139.9 | 14.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 1,000.0 | 14.70× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,690.0 | 250.0 | 14.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 13,300.0 | 900.0 | 14.78× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,335.0 | 4,005.0 | 15.06× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 60,425.0 | 3,970.0 | 15.22× faster |
| distance | 3 elements | 2,110.1 | 138.5 | 15.24× faster |
| tile | 3 elements | 3,046.0 | 198.0 | 15.38× faster |
| 3D vector distance | pre-existing rows | 2,152.4 | 139.2 | 15.46× faster |
| 2D vector distance | pre-existing rows | 2,112.4 | 135.6 | 15.58× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 60,855.0 | 3,880.0 | 15.68× faster |
| mean function: out | 512 × 4 × 3, float64 | 61,870.0 | 3,910.0 | 15.82× faster |
| 3D vector length (norm) | pre-existing rows | 1,454.1 | 90.8 | 16.01× faster |
| linalg.norm | 3 elements | 1,423.2 | 88.4 | 16.10× faster |
| squared distance | 3 elements | 1,393.4 | 86.2 | 16.16× faster |
| determinant | 3 × 3 | 2,874.0 | 175.7 | 16.36× faster |
| linalg.det | 3 × 3 | 2,911.9 | 177.4 | 16.41× faster |
| 2D vector length (norm) | pre-existing rows | 1,464.0 | 88.1 | 16.62× faster |
| 3D vector squared distance | pre-existing rows | 1,442.0 | 86.5 | 16.67× faster |
| argwhere | 3 elements | 2,456.7 | 147.2 | 16.69× faster |
| Output reuse: mean | 8 × 3, float64 | 4,695.0 | 280.0 | 16.77× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.88× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,210.0 | 190.0 | 16.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,600.0 | 800.0 | 17.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| linspace: array endpoints, axis=1 | 8 samples | 17,350.0 | 1,010.0 | 17.18× faster |
| roll | 1,024 elements | 9,523.0 | 554.0 | 17.19× faster |
| 2D vector squared distance | pre-existing rows | 1,458.9 | 84.5 | 17.27× faster |
| random.randint | 3 elements | 5,259.0 | 298.5 | 17.62× faster |
| unique | 1,024 elements | 14,310.5 | 807.9 | 17.71× faster |
| Output reuse: any | 512 × 3, float64 | 8,870.0 | 500.0 | 17.74× faster |
| Output reuse: var | 8 × 3, float64 | 11,055.0 | 600.0 | 18.43× faster |
| nanmax | 3 elements, finite/NaN | 2,985.0 | 161.0 | 18.54× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,900.0 | 210.0 | 18.57× faster |
| Arguments: unique equal nan | 8 elements | 10,215.0 | 550.0 | 18.57× faster |
| normalize | 3 elements | 2,368.8 | 126.7 | 18.70× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,200.0 | 750.0 | 18.93× faster |
| Output reuse: std | 8 × 3, float64 | 11,570.0 | 610.0 | 18.97× faster |
| roll | 3 elements | 8,436.0 | 443.0 | 19.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,450.0 | 700.0 | 19.21× faster |
| 3D vector normalization | pre-existing rows | 2,474.4 | 124.4 | 19.89× faster |
| unique: return counts | 8 elements | 10,550.0 | 530.0 | 19.91× faster |
| 2D vector normalization | pre-existing rows | 2,461.5 | 122.8 | 20.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 700.0 | 20.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,820.0 | 2,840.0 | 20.36× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 73,590.0 | 3,610.0 | 20.39× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,300.0 | 700.0 | 20.43× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,855.0 | 280.0 | 20.91× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,600.0 | 600.0 | 21.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,700.0 | 700.0 | 21.00× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,720.0 | 220.0 | 21.45× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,900.0 | 600.0 | 21.50× faster |
| linspace | 3 elements | 5,235.8 | 240.7 | 21.75× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,065.0 | 2,570.0 | 21.82× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 82,015.0 | 3,710.0 | 22.11× faster |
| nanmin | 3 elements, finite/NaN | 3,339.5 | 149.5 | 22.34× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,005.0 | 890.0 | 22.48× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,650.0 | 650.0 | 22.54× faster |
| sum method: out | 512 × 4 × 3, float64 | 56,820.0 | 2,520.0 | 22.55× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 76,225.0 | 3,370.0 | 22.62× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 82,715.0 | 3,530.0 | 23.43× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,100.0 | 600.0 | 23.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,045.0 | 470.0 | 23.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,000.0 | 500.0 | 24.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,050.0 | 500.0 | 24.10× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,710.0 | 2,420.0 | 24.26× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,250.0 | 500.0 | 24.50× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,350.0 | 500.0 | 24.70× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,390.0 | 460.0 | 24.76× faster |
| Array protocol: contains | 3 int64 elements | 1,768.1 | 71.4 | 24.76× faster |
| Arguments: var correction | 8 × 3, float64 | 10,710.0 | 430.0 | 24.91× faster |
| Arguments: unique options | 8 elements | 19,395.0 | 760.0 | 25.52× faster |
| Arguments: var dtype | 8 × 3, float64 | 10,735.0 | 400.0 | 26.84× faster |
| Arguments: std correction | 8 × 3, float64 | 11,540.0 | 420.0 | 27.48× faster |
| Arguments: std dtype | 8 × 3, float64 | 11,290.0 | 410.0 | 27.54× faster |
| unique | 3 elements | 7,900.0 | 272.4 | 29.00× faster |
| std | 3 elements | 10,976.0 | 317.5 | 34.57× faster |
| isclose | 3 elements | 15,813.5 | 427.0 | 37.03× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 43,135.0 | 1,010.0 | 42.71× faster |
| unique: axis=0, return index | 8 × 2 | 34,820.0 | 650.0 | 53.57× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 52,955.0 | 910.0 | 58.19× faster |
| unique: axis=0, return counts | 8 × 2 | 41,330.0 | 650.0 | 63.58× faster |
| allclose | 3 elements | 17,789.5 | 262.0 | 67.90× faster |
| 3D vector cross product | pre-existing rows | 17,741.0 | 135.5 | 130.93× faster |
| cross | 3 elements | 17,895.0 | 134.8 | 132.75× faster |
| Array protocol: repr | 3 int64 elements | 23,618.0 | 105.2 | 224.51× faster |
| coplanar | 4 points | 24,507.0 | 72.5 | 338.03× faster |
| coplanar | 1,024 points | 1,486,623.5 | 2,105.0 | 706.23× faster |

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
