# nvarray full benchmark (amd64, windows)

**2026-12-16 02:58 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.13× faster** · Average nvarray vs NumPy: **5.23× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| asarray **NumPy wins** | 3 elements | 92.5 | 95.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 93.0 | 95.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 92.0 | 94.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 92.0 | 94.0 | 1.02× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 242.7 | 243.9 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 52.0 | 52.0 | same speed |
| Array protocol: len | 3 int64 elements | 52.9 | 52.8 | 1.00× faster |
| Array method: tobytes | 3 elements | 98.2 | 94.5 | 1.04× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,085.0 | 7,700.0 | 1.05× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,855.0 | 8,410.0 | 1.05× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 3,700.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 26,230.0 | 24,880.0 | 1.05× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,075.0 | 18,045.0 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,440.0 | 8,850.0 | 1.07× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,010.0 | 12,170.0 | 1.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,640.0 | 24,585.0 | 1.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 9,980.0 | 9,130.0 | 1.09× faster |
| Output reuse: tan | 512 × 3, float64 | 6,135.0 | 5,610.0 | 1.09× faster |
| Array method: tolist | 3 elements | 133.0 | 121.6 | 1.09× faster |
| sinh | 1,024 elements | 8,691.0 | 7,907.5 | 1.10× faster |
| arcsinh | 1,024 elements | 18,713.5 | 16,865.5 | 1.11× faster |
| Output reuse: sinh | 512 × 3, float64 | 12,225.0 | 11,010.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| log1p | 1,024 elements | 7,746.0 | 6,966.5 | 1.11× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,040.0 | 8,120.0 | 1.11× faster |
| floor divide | 1,024 elements | 15,025.0 | 13,484.0 | 1.11× faster |
| expm1 | 1,024 elements | 6,373.0 | 5,691.5 | 1.12× faster |
| Output reuse: trunc | 512 × 3, float64 | 830.0 | 740.0 | 1.12× faster |
| log10 | 1,024 elements | 6,056.5 | 5,356.0 | 1.13× faster |
| log2 | 1,024 elements | 9,287.0 | 8,203.5 | 1.13× faster |
| arcsin | 1,024 elements | 6,779.5 | 5,976.5 | 1.13× faster |
| log | 1,024 elements | 5,814.5 | 5,106.0 | 1.14× faster |
| exp | 1,024 elements | 5,538.5 | 4,837.0 | 1.15× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,745.5 | 64,345.5 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 329.2 | 287.2 | 1.15× faster |
| sin out | 512 elements | 2,900.0 | 2,530.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: astype copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,800.0 | 6,750.0 | 1.16× faster |
| Array method: tolist | 1,024 elements | 17,178.0 | 14,781.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,100.0 | 1,800.0 | 1.17× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,655.7 | 2,275.3 | 1.17× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,864.5 | 76,851.5 | 1.17× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 66,138.5 | 56,464.0 | 1.17× faster |
| Output reuse: log | 512 × 3, float64 | 8,350.0 | 7,030.0 | 1.19× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 3,600.0 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 53,661.5 | 44,920.5 | 1.19× faster |
| Array method: tolist.rows | 3 × 3 float64 | 224.0 | 187.0 | 1.20× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,000.0 | 1.20× faster |
| Output reuse: exp | 512 × 3, float64 | 8,535.0 | 7,060.0 | 1.21× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,600.0 | 4,600.0 | 1.22× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 3,600.0 | 1.22× faster |
| Output reuse: cos | 512 × 3, float64 | 4,555.0 | 3,725.0 | 1.22× faster |
| Array method: reshape | 1,024 elements | 210.1 | 171.0 | 1.23× faster |
| arctan | 1,024 elements | 5,983.5 | 4,865.0 | 1.23× faster |
| Array method: transpose | 3 elements | 262.0 | 213.0 | 1.23× faster |
| Arguments: array copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 270.5 | 218.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,200.0 | 7,400.0 | 1.24× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 3,600.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 120.0 | 1.25× faster |
| vector norm: ord=3, axis=0 | 512 elements | 13,520.0 | 10,800.0 | 1.25× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 13,570.0 | 10,790.0 | 1.26× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 3,400.0 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,300.0 | 7,300.0 | 1.27× faster |
| copysign | 1,024 elements | 2,926.5 | 2,291.0 | 1.28× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 125.0 | 1.28× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,620.0 | 1,260.0 | 1.29× faster |
| Arguments: round decimals | 512 × 3, float64 | 3,980.0 | 3,080.0 | 1.29× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 166.5 | 127.5 | 1.31× faster |
| Output reuse: sin | 512 × 3, float64 | 4,855.0 | 3,690.0 | 1.32× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,880.0 | 2,185.0 | 1.32× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,850.0 | 1.32× faster |
| vecdot | 1,024 elements | 1,010.0 | 760.5 | 1.33× faster |
| trunc | 1,024 elements | 774.5 | 581.5 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,100.0 | 6,800.0 | 1.34× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 590.0 | 1.34× faster |
| Output reuse: signbit | 512 × 3, float64 | 670.0 | 500.0 | 1.34× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,500.0 | 4,100.0 | 1.34× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,100.0 | 3,800.0 | 1.34× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,700.0 | 4,200.0 | 1.36× faster |
| fmax | 1,024 elements | 896.0 | 657.0 | 1.36× faster |
| fmin | 1,024 elements | 913.0 | 669.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,300.0 | 6,800.0 | 1.37× faster |
| maximum | 1,024 elements | 819.8 | 598.1 | 1.37× faster |
| isnan | 1,024 elements | 658.0 | 480.0 | 1.37× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| Arguments: bincount weights | 512 elements | 1,170.0 | 850.0 | 1.38× faster |
| fmin.different | 1,024 elements | 841.0 | 610.5 | 1.38× faster |
| Array method: reshape | 3 elements | 210.1 | 152.1 | 1.38× faster |
| Output reuse: floor | 512 × 3, float64 | 790.0 | 570.0 | 1.39× faster |
| Array method: prod | 1,024 elements | 1,930.5 | 1,383.0 | 1.40× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| divide | 1,024 elements | 1,022.9 | 729.6 | 1.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,250.0 | 1,600.0 | 1.41× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,262.8 | 2,318.9 | 1.41× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,330.0 | 940.0 | 1.41× faster |
| minimum | 1,024 elements | 848.3 | 598.5 | 1.42× faster |
| iterable | 1,024 elements | 125.5 | 88.5 | 1.42× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,550.0 | 2,500.0 | 1.42× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,400.0 | 3,800.0 | 1.42× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,700.0 | 1,900.0 | 1.42× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,000.0 | 1,400.0 | 1.43× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,500.0 | 3,850.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| true divide | 1,024 elements | 1,036.7 | 724.4 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,300.0 | 4,400.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| iterable | 3 elements | 126.0 | 87.5 | 1.44× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,295.0 | 1,590.0 | 1.44× faster |
| Output reuse: ceil | 512 × 3, float64 | 830.0 | 570.0 | 1.46× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,500.0 | 2,400.0 | 1.46× faster |
| pow | 3 elements | 488.6 | 334.8 | 1.46× faster |
| power | 3 elements | 486.3 | 332.6 | 1.46× faster |
| float64 | scalar 3 | 136.0 | 93.0 | 1.46× faster |
| logical not | 1,024 elements | 1,184.9 | 808.8 | 1.47× faster |
| in-place floor divide | 1,024 elements | 2,500.0 | 1,700.0 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 5,960.0 | 4,050.0 | 1.47× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,500.0 | 1.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,300.0 | 2,900.0 | 1.48× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,800.0 | 3,900.0 | 1.49× faster |
| linspace: array endpoints, axis=1 | 512 samples | 26,740.0 | 17,950.0 | 1.49× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| Output reuse: log2 | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| Output reuse: log1p | 8 × 3, float64 | 540.0 | 360.0 | 1.50× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| float64 | scalar 1,024 | 137.5 | 91.5 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,450.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,500.0 | 1.51× faster |
| subtract | 3 elements | 424.9 | 279.8 | 1.52× faster |
| sqrt | 1,024 elements | 1,148.0 | 753.6 | 1.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,220.0 | 800.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 3,200.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,760.0 | 1,795.0 | 1.54× faster |
| flip | 1,024 elements | 496.5 | 321.5 | 1.54× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 3,300.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| atleast 1d | 1,024 elements | 301.0 | 194.0 | 1.55× faster |
| signbit | 1,024 elements | 680.0 | 438.0 | 1.55× faster |
| add | 3 elements | 428.4 | 275.8 | 1.55× faster |
| multiply | 3 elements | 430.7 | 277.2 | 1.55× faster |
| atleast 1d | 3 elements | 300.0 | 193.0 | 1.55× faster |
| flip | 3 elements | 509.0 | 327.0 | 1.56× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,150.0 | 3,300.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,400.0 | 2,800.0 | 1.57× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 330.0 | 1.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,640.0 | 2,300.0 | 1.58× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,700.0 | 3,600.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,000.0 | 3,150.0 | 1.59× faster |
| Output reuse: log10 | 8 × 3, float64 | 500.0 | 315.0 | 1.59× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 340.0 | 1.59× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,250.0 | 3,300.0 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,505.0 | 945.0 | 1.59× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 29,945.0 | 18,745.0 | 1.60× faster |
| Arguments: empty like shape | 8 × 3, float64 | 400.0 | 250.0 | 1.60× faster |
| integer maximum | 1,024 elements, int64 | 832.1 | 520.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| remainder | 3 elements | 470.4 | 292.1 | 1.61× faster |
| Array method: ravel | 1,024 elements | 146.4 | 90.9 | 1.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,800.0 | 3,600.0 | 1.61× faster |
| sqrt out | 512 elements | 790.0 | 490.0 | 1.61× faster |
| frombuffer.writable | 3 elements | 266.0 | 164.0 | 1.62× faster |
| mod | 3 elements | 477.1 | 293.6 | 1.62× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 3,500.0 | 1.63× faster |
| Output reuse: arctan | 8 × 3, float64 | 505.0 | 310.0 | 1.63× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,300.0 | 3,250.0 | 1.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,000.0 | 1.63× faster |
| Output reuse: exp | 8 × 3, float64 | 490.0 | 300.0 | 1.63× faster |
| Array method: ravel | 3 elements | 146.2 | 89.5 | 1.63× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,635.0 | 1,000.0 | 1.64× faster |
| floor | 1,024 elements | 723.3 | 441.5 | 1.64× faster |
| Output reuse: divide | 512 × 3, float64 | 1,460.0 | 890.0 | 1.64× faster |
| logical xor | 1,024 elements | 2,154.8 | 1,313.3 | 1.64× faster |
| frombuffer.writable | 1,024 elements | 267.5 | 163.0 | 1.64× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 21,700.0 | 13,200.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,100.0 | 3,100.0 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 510.0 | 310.0 | 1.65× faster |
| integer minimum | 1,024 elements, int64 | 873.7 | 531.0 | 1.65× faster |
| Output reuse: square | 512 × 3, float64 | 810.0 | 490.0 | 1.65× faster |
| zeros | 1,024 elements | 316.2 | 190.5 | 1.66× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 300.0 | 1.67× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,640.0 | 980.0 | 1.67× faster |
| Output reuse: degrees | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| Output reuse: logical not | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,230.0 | 730.0 | 1.68× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,700.0 | 1,600.0 | 1.69× faster |
| bitwise and | 1,024 elements | 1,135.9 | 670.1 | 1.70× faster |
| Output reuse: isnan | 512 × 3, float64 | 695.0 | 410.0 | 1.70× faster |
| zeros | 3 elements | 176.9 | 104.3 | 1.70× faster |
| ceil | 1,024 elements | 732.7 | 431.3 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,300.0 | 13,650.0 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,500.0 | 13,150.0 | 1.71× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 21,750.0 | 12,700.0 | 1.71× faster |
| empty | 3 elements | 191.3 | 111.7 | 1.71× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,650.0 | 13,200.0 | 1.72× faster |
| frombuffer | 3 elements | 278.5 | 162.0 | 1.72× faster |
| Output reuse: power | 8 × 3, float64 | 1,050.0 | 610.0 | 1.72× faster |
| Arguments: transpose axes | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 1,097.4 | 635.9 | 1.73× faster |
| Arguments: empty like shape | 512 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 22,000.0 | 12,700.0 | 1.73× faster |
| negative | 1,024 elements | 675.5 | 389.1 | 1.74× faster |
| isfinite | 1,024 elements | 754.5 | 434.5 | 1.74× faster |
| nvarray | 3 elements | 194.0 | 111.7 | 1.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,900.0 | 1.74× faster |
| integer divide | 1,024 elements, int64 | 2,462.8 | 1,416.9 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 2,300.0 | 1.74× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,000.0 | 2,300.0 | 1.74× faster |
| sign | 1,024 elements | 1,525.1 | 875.2 | 1.74× faster |
| round.decimals | 1,024 elements | 4,380.0 | 2,510.0 | 1.75× faster |
| around.decimals | 1,024 elements | 4,367.0 | 2,501.5 | 1.75× faster |
| frombuffer | 1,024 elements | 278.5 | 159.5 | 1.75× faster |
| integer absolute | 1,024 elements, int64 | 1,122.3 | 641.7 | 1.75× faster |
| arange | 1,024 elements | 850.1 | 486.0 | 1.75× faster |
| bitwise xor | 1,024 elements | 1,171.7 | 669.6 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 26,095.0 | 14,885.0 | 1.75× faster |
| isscalar | 3 elements | 658.5 | 375.0 | 1.76× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,900.0 | 1.76× faster |
| where(condition): 1d | 8 elements | 405.0 | 230.0 | 1.76× faster |
| Output reuse: round | 512 × 3, float64 | 1,570.0 | 890.0 | 1.76× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 300.0 | 1.77× faster |
| interp.periodic | 1,024 elements | 51,710.0 | 29,255.5 | 1.77× faster |
| copysign | 3 elements | 438.0 | 247.5 | 1.77× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,010.0 | 570.0 | 1.77× faster |
| logical or | 1,024 elements | 1,629.1 | 918.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 2,700.0 | 1.78× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 900.0 | 1.78× faster |
| Output reuse: negative | 512 × 3, float64 | 730.0 | 410.0 | 1.78× faster |
| unique | 1,024 elements | 14,059.5 | 7,886.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 2,800.0 | 1.79× faster |
| trunc | 3 elements | 409.0 | 229.0 | 1.79× faster |
| fmin | 3 elements | 466.0 | 260.5 | 1.79× faster |
| 3D vector addition | pre-existing rows | 467.5 | 261.3 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,900.0 | 1.79× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,390.7 | 2,452.1 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 26,815.0 | 14,940.0 | 1.79× faster |
| 3D vector subtraction | pre-existing rows | 482.4 | 268.1 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,500.0 | 2,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,500.0 | 3,600.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 7,950.0 | 4,400.0 | 1.81× faster |
| var | 1,024 elements | 11,827.0 | 6,537.5 | 1.81× faster |
| greater equal | 1,024 elements | 719.6 | 397.6 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 3,200.0 | 1.81× faster |
| squeeze | 1 × 3 | 362.5 | 200.0 | 1.81× faster |
| true divide | 3 elements | 419.1 | 231.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,900.0 | 2,700.0 | 1.81× faster |
| divide | 3 elements | 417.7 | 229.8 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 2,750.0 | 1.82× faster |
| fabs | 3 elements | 403.5 | 221.5 | 1.82× faster |
| Output reuse: clip | 512 × 3, float64 | 2,880.0 | 1,580.0 | 1.82× faster |
| 2D vector subtraction | pre-existing rows | 482.0 | 264.0 | 1.83× faster |
| integer true divide | 1,024 elements, int64 | 2,668.3 | 1,459.9 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 19,750.0 | 10,800.0 | 1.83× faster |
| greater | 1,024 elements | 718.9 | 392.2 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 2,400.0 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 12,860.0 | 7,010.0 | 1.83× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,745.0 | 950.0 | 1.84× faster |
| 2D vector addition | pre-existing rows | 478.5 | 260.5 | 1.84× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,900.0 | 4,300.0 | 1.84× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,520.0 | 12,255.0 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 680.0 | 370.0 | 1.84× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 5,900.0 | 3,200.0 | 1.84× faster |
| operator.xor | 1,024 elements | 1,205.3 | 652.6 | 1.85× faster |
| floor divide | 3 elements | 467.9 | 253.0 | 1.85× faster |
| ndim | 3 elements | 209.0 | 113.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,700.0 | 2,000.0 | 1.85× faster |
| ndim | 1,024 elements | 210.0 | 113.5 | 1.85× faster |
| Output reuse: tan | 8 × 3, float64 | 500.0 | 270.0 | 1.85× faster |
| logical and | 1,024 elements | 1,595.1 | 860.8 | 1.85× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,900.0 | 2,100.0 | 1.86× faster |
| linalg.norm | 1,024 elements | 1,626.5 | 875.6 | 1.86× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 27,665.0 | 14,880.0 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 6,919.8 | 3,718.9 | 1.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 1,800.0 | 1.86× faster |
| fmax | 3 elements | 465.5 | 249.5 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,000.0 | 1.87× faster |
| diagonal | 1 × 3 | 704.0 | 376.5 | 1.87× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 750.0 | 400.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,700.0 | 2,500.0 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,400.0 | 11,900.0 | 1.88× faster |
| Output reuse: abs | 512 × 3, float64 | 810.0 | 430.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,800.0 | 5,200.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 5,200.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| size | 1,024 elements | 247.5 | 131.0 | 1.89× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,010.0 | 2,650.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,050.0 | 3,200.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 21,000.0 | 11,100.0 | 1.89× faster |
| size | 3 elements | 248.0 | 131.0 | 1.89× faster |
| Output reuse: isfinite | 512 × 3, float64 | 720.0 | 380.0 | 1.89× faster |
| Arguments: transpose axes | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,005.0 | 6,855.0 | 1.90× faster |
| mod | 1,024 elements | 14,951.0 | 7,880.7 | 1.90× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,721.2 | 1,433.5 | 1.90× faster |
| prod | 1,024 elements | 2,520.5 | 1,325.0 | 1.90× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| Output reuse: rint | 512 × 3, float64 | 820.0 | 430.0 | 1.91× faster |
| diagonal | 32 × 32 | 718.0 | 376.5 | 1.91× faster |
| abs | 1,024 elements | 722.7 | 378.6 | 1.91× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,680.0 | 880.0 | 1.91× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,256.2 | 657.3 | 1.91× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,142.3 | 597.6 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,500.0 | 10,700.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,600.0 | 2,400.0 | 1.92× faster |
| empty like | 3 elements | 336.0 | 175.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,700.0 | 11,800.0 | 1.92× faster |
| absolute | 1,024 elements | 727.2 | 377.9 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 22,900.0 | 11,900.0 | 1.92× faster |
| square | 3 elements | 423.5 | 220.0 | 1.93× faster |
| arcsinh | 3 elements | 462.0 | 240.0 | 1.93× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,600.0 | 2,900.0 | 1.93× faster |
| remainder | 1,024 elements | 14,979.0 | 7,753.8 | 1.93× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 10,100.0 | 5,200.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 7,600.0 | 3,900.0 | 1.95× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 19,300.0 | 9,900.0 | 1.95× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 780.0 | 400.0 | 1.95× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 790.0 | 405.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,050.0 | 11,300.0 | 1.95× faster |
| 3D vector component-wise multiplication | pre-existing rows | 474.6 | 243.2 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,250.0 | 11,400.0 | 1.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,700.0 | 2,400.0 | 1.96× faster |
| Output reuse: cos | 8 × 3, float64 | 470.0 | 240.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 3,200.0 | 1.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 21,100.0 | 10,700.0 | 1.97× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 7,900.0 | 4,000.0 | 1.97× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| add | 1,024 elements | 801.3 | 404.8 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,800.0 | 10,500.0 | 1.98× faster |
| subtract | 1,024 elements | 796.2 | 399.9 | 1.99× faster |
| var | 3 elements | 9,952.0 | 4,997.0 | 1.99× faster |
| Array protocol: unpickle | 3 int64 elements | 4,015.3 | 2,015.4 | 1.99× faster |
| equal | 1,024 elements | 741.4 | 371.5 | 2.00× faster |
| Array method: min | 1,024 elements | 927.4 | 464.4 | 2.00× faster |
| 2D vector component-wise multiplication | pre-existing rows | 459.4 | 230.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 3,900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 350.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 600.0 | 300.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,800.0 | 2,900.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 300.0 | 2.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 300.0 | 2.00× faster |
| less | 1,024 elements | 740.7 | 368.6 | 2.01× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 935.0 | 465.0 | 2.01× faster |
| empty | 1,024 elements | 233.7 | 116.1 | 2.01× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 7,050.0 | 3,500.0 | 2.01× faster |
| fmin.different | 3 elements | 423.0 | 210.0 | 2.01× faster |
| isscalar | 1,024 elements | 642.0 | 318.5 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,000.0 | 11,400.0 | 2.02× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,760.0 | 870.0 | 2.02× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 8,100.0 | 4,000.0 | 2.02× faster |
| Array method: copy | 3 elements | 272.9 | 134.4 | 2.03× faster |
| rint | 1,024 elements | 782.0 | 385.0 | 2.03× faster |
| normalize | 1,024 elements | 3,382.1 | 1,665.0 | 2.03× faster |
| nvarray | 1,024 elements | 334.1 | 164.3 | 2.03× faster |
| integer remainder | 1,024 elements, int64 | 8,172.4 | 4,013.7 | 2.04× faster |
| sinh | 3 elements | 433.5 | 212.5 | 2.04× faster |
| Array method: max | 1,024 elements | 915.2 | 448.2 | 2.04× faster |
| rad2deg | 3 elements | 373.3 | 182.8 | 2.04× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| arctan | 3 elements | 405.5 | 198.0 | 2.05× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,100.0 | 2,000.0 | 2.05× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| Arguments: fromiter count | 8 Python integers | 770.0 | 375.0 | 2.05× faster |
| Array method: flatten | 3 elements | 272.2 | 132.1 | 2.06× faster |
| integer mod | 1,024 elements, int64 | 8,129.8 | 3,943.7 | 2.06× faster |
| integer multiply | 1,024 elements, int64 | 1,079.6 | 523.7 | 2.06× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,600.0 | 3,200.0 | 2.06× faster |
| power | 1,024 elements | 17,627.0 | 8,537.1 | 2.06× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,420.0 | 1,170.0 | 2.07× faster |
| rint | 3 elements | 414.0 | 200.0 | 2.07× faster |
| arcsin | 3 elements | 428.5 | 207.0 | 2.07× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,205.5 | 3,959.2 | 2.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,410.0 | 680.0 | 2.07× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,035.0 | 14,000.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,600.0 | 2,700.0 | 2.07× faster |
| degrees | 3 elements | 376.9 | 181.7 | 2.07× faster |
| expm1 | 3 elements | 436.5 | 210.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 3,950.0 | 1,900.0 | 2.08× faster |
| Output reuse: isinf | 512 × 3, float64 | 790.0 | 380.0 | 2.08× faster |
| multiply | 1,024 elements | 810.6 | 389.7 | 2.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 3,500.0 | 2.09× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,415.0 | 14,545.0 | 2.09× faster |
| integer add | 3 elements, int64 | 429.6 | 205.2 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,500.0 | 3,100.0 | 2.10× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,500.0 | 3,100.0 | 2.10× faster |
| pow | 1,024 elements | 18,014.5 | 8,588.5 | 2.10× faster |
| radians | 3 elements | 372.9 | 177.4 | 2.10× faster |
| logical xor | 3 elements | 432.0 | 205.4 | 2.10× faster |
| Output reuse: sign | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| fromiter | 3 elements | 668.0 | 317.0 | 2.11× faster |
| logical or | 3 elements | 440.0 | 208.8 | 2.11× faster |
| bitwise or | 1,024 elements | 1,175.1 | 557.6 | 2.11× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,800.0 | 2.11× faster |
| right shift | 3 elements | 429.4 | 203.3 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,750.0 | 2.11× faster |
| integer subtract | 3 elements, int64 | 409.1 | 193.4 | 2.12× faster |
| exp | 3 elements | 429.5 | 203.0 | 2.12× faster |
| log2 | 3 elements | 435.0 | 205.5 | 2.12× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,600.0 | 1,700.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 441.5 | 208.4 | 2.12× faster |
| log1p | 3 elements | 415.5 | 196.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 2,500.0 | 2.12× faster |
| arctan2 | 1,024 elements | 13,857.0 | 6,530.3 | 2.12× faster |
| Output reuse: equal | 512 × 3, float64 | 955.0 | 450.0 | 2.12× faster |
| less equal | 1,024 elements | 724.3 | 341.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,950.0 | 2,800.0 | 2.12× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,250.0 | 2,000.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,700.0 | 800.0 | 2.12× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 800.0 | 2.12× faster |
| integer multiply | 3 elements, int64 | 409.6 | 192.4 | 2.13× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 490.0 | 230.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,400.0 | 3,000.0 | 2.13× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,550.0 | 2,600.0 | 2.13× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,220.0 | 570.0 | 2.14× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,330.0 | 2,490.0 | 2.14× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| log | 3 elements | 421.5 | 195.0 | 2.16× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 2,940.0 | 1,360.0 | 2.16× faster |
| Output reuse: add | 512 × 3, float64 | 1,060.0 | 490.0 | 2.16× faster |
| not equal | 1,024 elements | 738.1 | 341.0 | 2.16× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| log10 | 3 elements | 427.0 | 197.0 | 2.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,300.0 | 2,900.0 | 2.17× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 500.0 | 230.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,700.0 | 8,600.0 | 2.17× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,182.4 | 541.8 | 2.18× faster |
| array | 3 elements | 407.7 | 186.7 | 2.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 3,200.0 | 2.19× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,600.0 | 2.19× faster |
| deg2rad | 3 elements | 395.8 | 180.9 | 2.19× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,300.0 | 1,050.0 | 2.19× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 2,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 18,700.0 | 8,500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,600.0 | 8,900.0 | 2.20× faster |
| isinf | 1,024 elements | 740.5 | 336.0 | 2.20× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Output reuse: negative | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,500.0 | 8,800.0 | 2.22× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 17,550.0 | 7,900.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,000.0 | 4,500.0 | 2.22× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,000.0 | 900.0 | 2.22× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| Output reuse: rint | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,450.0 | 2,000.0 | 2.23× faster |
| in-place mod | 1,024 elements | 9,350.0 | 4,200.0 | 2.23× faster |
| arctan2 | 3 elements | 463.3 | 208.0 | 2.23× faster |
| Array protocol: pickle | 3 int64 elements | 6,043.9 | 2,712.2 | 2.23× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,440.0 | 645.0 | 2.23× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,050.0 | 8,500.0 | 2.24× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,750.0 | 4,350.0 | 2.24× faster |
| integer pow | 3 elements, int64 | 419.1 | 186.8 | 2.24× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 439.5 | 195.7 | 2.25× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,195.4 | 531.5 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| cumprod | 1,024 elements | 4,896.3 | 2,172.7 | 2.25× faster |
| Output reuse: amax | 512 × 3, float64 | 15,275.0 | 6,775.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,700.0 | 4,300.0 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,750.0 | 11,400.0 | 2.26× faster |
| where(condition): 1d | 512 elements | 1,900.0 | 840.0 | 2.26× faster |
| 2D vector component-wise division | pre-existing rows | 475.5 | 210.1 | 2.26× faster |
| atleast 2d | 3 elements | 616.0 | 272.0 | 2.26× faster |
| square | 1,024 elements | 812.0 | 358.5 | 2.26× faster |
| integer mod | 3 elements, int64 | 440.3 | 194.3 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,500.0 | 2.27× faster |
| where(condition): 2d | 512 × 2 | 6,350.0 | 2,800.0 | 2.27× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,200.0 | 11,100.0 | 2.27× faster |
| isnan | 3 elements | 385.0 | 169.5 | 2.27× faster |
| integer power | 3 elements, int64 | 425.0 | 187.0 | 2.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,615.0 | 710.0 | 2.27× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 6,160.0 | 2,705.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,150.0 | 2,700.0 | 2.28× faster |
| integer remainder | 3 elements, int64 | 444.3 | 195.0 | 2.28× faster |
| signbit | 3 elements | 408.0 | 179.0 | 2.28× faster |
| empty like | 1,024 elements | 382.0 | 167.5 | 2.28× faster |
| integer less | 3 elements, int64 | 428.3 | 187.6 | 2.28× faster |
| atleast 2d | 1,024 elements | 619.0 | 271.0 | 2.28× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| matmul | 1,024 elements | 1,080.4 | 472.6 | 2.29× faster |
| argmax | 1,024 elements | 1,348.0 | 589.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 26,350.0 | 11,500.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 25,700.0 | 11,200.0 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 18,600.0 | 8,100.0 | 2.30× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 6,900.0 | 3,000.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| left shift | 3 elements | 430.8 | 186.9 | 2.30× faster |
| integer less | 1,024 elements, int64 | 814.9 | 352.6 | 2.31× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 5,550.0 | 2,400.0 | 2.31× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: amin | 512 × 3, float64 | 15,490.0 | 6,690.0 | 2.32× faster |
| isinf | 3 elements | 412.5 | 178.0 | 2.32× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,090.0 | 470.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 25,050.0 | 10,800.0 | 2.32× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 26,450.0 | 11,400.0 | 2.32× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,700.0 | 11,500.0 | 2.32× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,370.0 | 590.0 | 2.32× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,300.0 | 1,850.0 | 2.32× faster |
| integer greater | 1,024 elements, int64 | 821.4 | 353.2 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,200.0 | 1,800.0 | 2.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 300.0 | 2.33× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 300.0 | 2.33× faster |
| in-place power | 1,024 elements | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,610.0 | 690.0 | 2.33× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,400.0 | 8,300.0 | 2.34× faster |
| floor | 3 elements | 382.7 | 163.7 | 2.34× faster |
| Output reuse: greater equal | 512 × 3, float64 | 960.0 | 410.0 | 2.34× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,630.0 | 1,550.0 | 2.34× faster |
| integer less equal | 1,024 elements, int64 | 828.2 | 353.4 | 2.34× faster |
| integer equal | 3 elements, int64 | 423.5 | 180.7 | 2.34× faster |
| integer greater | 3 elements, int64 | 428.6 | 182.7 | 2.35× faster |
| Output reuse: sqrt | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| Output reuse: invert | 8 × 3, int64 | 400.0 | 170.0 | 2.35× faster |
| isfinite | 3 elements | 427.5 | 181.5 | 2.36× faster |
| bitwise and | 3 elements | 427.9 | 181.6 | 2.36× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,400.0 | 2.36× faster |
| integer not equal | 3 elements, int64 | 427.6 | 181.4 | 2.36× faster |
| integer greater equal | 1,024 elements, int64 | 837.8 | 355.2 | 2.36× faster |
| bitwise xor | 3 elements | 426.4 | 180.4 | 2.36× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,100.0 | 3,000.0 | 2.37× faster |
| concatenate | 3 elements | 776.5 | 328.0 | 2.37× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 460.0 | 2.37× faster |
| integer less equal | 3 elements, int64 | 427.9 | 180.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| ceil | 3 elements | 390.0 | 164.2 | 2.38× faster |
| integer greater equal | 3 elements, int64 | 428.9 | 179.8 | 2.39× faster |
| 3D vector component-wise division | pre-existing rows | 475.7 | 199.3 | 2.39× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 3,100.0 | 2.39× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,800.0 | 10,800.0 | 2.39× faster |
| hypot | 3 elements | 430.4 | 180.1 | 2.39× faster |
| Output reuse: greater | 512 × 3, float64 | 980.0 | 410.0 | 2.39× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,500.0 | 2,300.0 | 2.39× faster |
| bitwise or | 3 elements | 436.5 | 182.3 | 2.39× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 250.0 | 2.40× faster |
| Array method: astype | 1,024 elements | 1,054.5 | 439.1 | 2.40× faster |
| Array method: astype | 3 elements | 373.0 | 155.0 | 2.41× faster |
| integer negative | 1,024 elements, int64 | 692.8 | 287.7 | 2.41× faster |
| integer pow | 1,024 elements, int64 | 2,199.1 | 912.9 | 2.41× faster |
| integer power | 1,024 elements, int64 | 2,199.0 | 911.8 | 2.41× faster |
| sqrt out | 8 elements | 410.0 | 170.0 | 2.41× faster |
| Output reuse: ceil | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| Output reuse: signbit | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 5,800.0 | 2,400.0 | 2.42× faster |
| copy | 3 elements | 509.0 | 210.5 | 2.42× faster |
| less | 3 elements | 442.7 | 182.4 | 2.43× faster |
| minimum | 3 elements | 443.2 | 182.5 | 2.43× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,250.0 | 1,750.0 | 2.43× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,650.0 | 1,500.0 | 2.43× faster |
| bincount | 3 elements | 525.0 | 215.5 | 2.44× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| maximum | 3 elements | 442.0 | 181.3 | 2.44× faster |
| equal | 3 elements | 441.6 | 181.1 | 2.44× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 410.0 | 2.44× faster |
| not equal | 3 elements | 439.8 | 180.2 | 2.44× faster |
| greater | 3 elements | 445.2 | 182.2 | 2.44× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| reshape | 1,024 elements | 754.5 | 307.5 | 2.45× faster |
| less equal | 3 elements | 441.8 | 179.2 | 2.47× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,500.0 | 2.47× faster |
| column stack | 1,024 elements | 3,559.5 | 1,437.0 | 2.48× faster |
| integer operator.add | 3 elements, int64 | 455.6 | 183.7 | 2.48× faster |
| greater equal | 3 elements | 450.5 | 181.6 | 2.48× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 670.0 | 270.0 | 2.48× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,350.0 | 1,750.0 | 2.49× faster |
| Output reuse: sign | 512 × 3, float64 | 1,470.0 | 590.0 | 2.49× faster |
| arccos | 3 elements | 391.1 | 156.6 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 11,250.0 | 4,500.0 | 2.50× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 25,000.0 | 10,000.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,750.0 | 700.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,700.0 | 1,080.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 500.0 | 200.0 | 2.50× faster |
| Output reuse: less equal | 512 × 3, float64 | 925.0 | 370.0 | 2.50× faster |
| Arguments: interp period | 512 elements | 20,365.0 | 8,145.0 | 2.50× faster |
| squeeze | 1 × 16 × 64 | 379.5 | 150.5 | 2.52× faster |
| operator.matmul | 1,024 elements | 1,038.5 | 411.5 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 461.8 | 182.9 | 2.52× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,700.0 | 2.53× faster |
| Output reuse: fabs | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,650.0 | 650.0 | 2.54× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| integer equal | 1,024 elements, int64 | 777.7 | 306.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,100.0 | 2,400.0 | 2.54× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,100.0 | 2,400.0 | 2.54× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 915.0 | 360.0 | 2.54× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,950.0 | 1,550.0 | 2.55× faster |
| integer operator.power | 1,024 elements, int64 | 2,305.8 | 903.6 | 2.55× faster |
| bitwise invert | 3 elements | 377.6 | 147.9 | 2.55× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 3,850.0 | 1,500.0 | 2.57× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 4,910.0 | 1,910.0 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| operator.divmod | 3 elements | 1,137.3 | 441.6 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 474.4 | 183.7 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,150.0 | 4,700.0 | 2.59× faster |
| integer divmod | 3 elements, int64 | 1,108.5 | 428.7 | 2.59× faster |
| logical and | 3 elements | 467.0 | 180.1 | 2.59× faster |
| nanmax | 1,024 elements, finite/NaN | 3,369.5 | 1,299.0 | 2.59× faster |
| Output reuse: not equal | 512 × 3, float64 | 960.0 | 370.0 | 2.59× faster |
| Array method: copy | 1,024 elements | 510.0 | 196.4 | 2.60× faster |
| bitwise not | 3 elements | 381.0 | 146.7 | 2.60× faster |
| around.decimals | 3 elements | 2,845.5 | 1,095.0 | 2.60× faster |
| cos | 3 elements | 381.0 | 146.6 | 2.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,300.0 | 500.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,000.0 | 10,000.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| integer operator.less | 1,024 elements, int64 | 872.9 | 335.4 | 2.60× faster |
| integer not equal | 1,024 elements, int64 | 813.6 | 312.6 | 2.60× faster |
| round.decimals | 3 elements | 2,932.0 | 1,122.5 | 2.61× faster |
| Arguments: searchsorted right | 512 elements | 1,100.0 | 420.0 | 2.62× faster |
| sin | 3 elements | 381.8 | 145.7 | 2.62× faster |
| invert | 3 elements | 378.7 | 144.5 | 2.62× faster |
| operator.floordiv | 3 elements | 477.3 | 182.1 | 2.62× faster |
| Output reuse: less | 512 × 3, float64 | 970.0 | 370.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,100.0 | 800.0 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 411.5 | 156.5 | 2.63× faster |
| arange | 3 elements | 475.7 | 180.8 | 2.63× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 25,800.0 | 9,800.0 | 2.63× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,080.0 | 410.0 | 2.63× faster |
| tan | 3 elements | 394.3 | 149.5 | 2.64× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 18,200.0 | 6,900.0 | 2.64× faster |
| dot | 1,024 elements | 1,001.6 | 378.5 | 2.65× faster |
| Arguments: astype dtype | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| operator.xor | 3 elements | 469.6 | 177.4 | 2.65× faster |
| Output reuse: round | 8 × 3, float64 | 1,060.0 | 400.0 | 2.65× faster |
| Output reuse: invert | 512 × 3, int64 | 1,180.0 | 445.0 | 2.65× faster |
| nonzero | 3 elements | 582.0 | 219.0 | 2.66× faster |
| sign | 3 elements | 400.7 | 150.7 | 2.66× faster |
| result type | 3 elements | 218.1 | 82.0 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,500.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 600.0 | 2.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| result type | 1,024 elements | 216.9 | 81.3 | 2.67× faster |
| concatenate | 1,024 elements | 1,347.5 | 504.5 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,600.0 | 9,950.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,300.0 | 4,600.0 | 2.67× faster |
| shape | 1,024 elements | 238.0 | 89.0 | 2.67× faster |
| Array method: flatten | 1,024 elements | 518.3 | 193.8 | 2.67× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,350.0 | 9,850.0 | 2.68× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,550.0 | 1,700.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 2,500.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,500.0 | 2.68× faster |
| transpose | 1 × 3 | 418.5 | 156.0 | 2.68× faster |
| integer operator.remainder | 3 elements, int64 | 482.4 | 179.8 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 24,700.0 | 9,200.0 | 2.68× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 24,700.0 | 9,200.0 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| invert | 1,024 elements | 1,024.7 | 381.1 | 2.69× faster |
| squared length | 1,024 elements | 898.5 | 334.0 | 2.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 17,800.0 | 6,600.0 | 2.70× faster |
| integer operator.less equal | 1,024 elements, int64 | 916.2 | 339.4 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| shape | 3 elements | 239.0 | 88.5 | 2.70× faster |
| bitwise not | 1,024 elements | 1,026.7 | 379.4 | 2.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 911.1 | 336.4 | 2.71× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 1,550.0 | 2.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,030.0 | 380.0 | 2.71× faster |
| bitwise invert | 1,024 elements | 1,026.9 | 378.8 | 2.71× faster |
| integer positive | 3 elements, int64 | 394.6 | 145.4 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| integer operator.negative | 1,024 elements, int64 | 743.5 | 273.7 | 2.72× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,650.0 | 9,800.0 | 2.72× faster |
| operator.left shift | 3 elements | 467.5 | 171.9 | 2.72× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| positive | 3 elements | 391.2 | 143.6 | 2.72× faster |
| nanmin | 1,024 elements, finite/NaN | 3,435.5 | 1,261.0 | 2.72× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 550.0 | 2.73× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 550.0 | 2.73× faster |
| unravel index | 3 elements | 895.0 | 327.5 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,500.0 | 2.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,900.0 | 2.74× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 1,900.0 | 2.74× faster |
| integer operator.greater | 1,024 elements, int64 | 925.8 | 337.9 | 2.74× faster |
| logical not | 3 elements | 391.6 | 142.5 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,100.0 | 400.0 | 2.75× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| integer operator.power | 3 elements, int64 | 471.1 | 171.3 | 2.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 2,500.0 | 2.76× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,150.0 | 1,500.0 | 2.77× faster |
| Arguments: bincount weights | 8 elements | 720.0 | 260.0 | 2.77× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 970.0 | 350.0 | 2.77× faster |
| integer minimum | 3 elements, int64 | 432.4 | 155.9 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,200.0 | 6,200.0 | 2.77× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,000.0 | 1,800.0 | 2.78× faster |
| integer maximum | 3 elements, int64 | 432.4 | 155.6 | 2.78× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,450.0 | 1,600.0 | 2.78× faster |
| operator.right shift | 3 elements | 471.2 | 169.4 | 2.78× faster |
| integer absolute | 3 elements, int64 | 400.9 | 144.1 | 2.78× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,900.0 | 2.79× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,300.0 | 1,900.0 | 2.79× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,700.0 | 6,700.0 | 2.79× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| count nonzero | 3 elements | 322.0 | 115.0 | 2.80× faster |
| integer negative | 3 elements, int64 | 413.8 | 147.7 | 2.80× faster |
| interp.unordered | 1,024 elements | 38,069.0 | 13,584.5 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,800.0 | 1,700.0 | 2.82× faster |
| random.rand | 1,024 elements | 6,862.5 | 2,430.0 | 2.82× faster |
| integer operator.bitwise or | 3 elements, int64 | 487.6 | 172.6 | 2.83× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,430.0 | 860.0 | 2.83× faster |
| Output reuse: divide | 8 × 3, float64 | 650.0 | 230.0 | 2.83× faster |
| inner | 1,024 elements | 1,163.0 | 411.0 | 2.83× faster |
| 2D vector absolute value | pre-existing rows | 387.6 | 136.9 | 2.83× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,050.0 | 1,430.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| integer abs | 3 elements, int64 | 398.8 | 140.5 | 2.84× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,100.0 | 2,500.0 | 2.84× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,427.2 | 502.3 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.bitwise and | 3 elements, int64 | 487.6 | 171.3 | 2.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| integer operator.less | 3 elements, int64 | 470.7 | 164.7 | 2.86× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 630.0 | 220.0 | 2.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,500.0 | 2.87× faster |
| absolute | 3 elements | 390.5 | 136.0 | 2.87× faster |
| integer operator.invert | 1,024 elements, int64 | 1,109.8 | 386.3 | 2.87× faster |
| integer operator.greater equal | 3 elements, int64 | 479.0 | 166.4 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 477.7 | 165.9 | 2.88× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,125.0 | 390.0 | 2.88× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 450.0 | 2.89× faster |
| Output reuse: add | 8 × 3, float64 | 665.0 | 230.0 | 2.89× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,330.0 | 460.0 | 2.89× faster |
| integer operator.not equal | 3 elements, int64 | 478.0 | 165.2 | 2.89× faster |
| integer operator.equal | 3 elements, int64 | 481.7 | 166.3 | 2.90× faster |
| 3D vector absolute value | pre-existing rows | 399.9 | 137.9 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 500.0 | 2.90× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,450.0 | 500.0 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,650.0 | 1,600.0 | 2.91× faster |
| abs | 3 elements | 390.1 | 134.2 | 2.91× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 550.0 | 2.91× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,800.0 | 2.92× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,400.0 | 2.93× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,475.0 | 2,210.0 | 2.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,700.0 | 2.94× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,300.0 | 1,800.0 | 2.94× faster |
| integer operator.less equal | 3 elements, int64 | 488.7 | 165.8 | 2.95× faster |
| Output reuse: minimum | 8 × 3, float64 | 680.0 | 230.0 | 2.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 12,150.0 | 4,100.0 | 2.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,750.0 | 2.97× faster |
| Arguments: diff order axis | 512 × 3, float64 | 8,965.0 | 3,010.0 | 2.98× faster |
| integer add | 1,024 elements, int64 | 1,099.9 | 367.0 | 3.00× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,200.0 | 5,400.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 400.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,700.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place mod | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| in-place bitwise or | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| in-place bitwise xor | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: subtract | 8 × 3, float64 | 660.0 | 220.0 | 3.00× faster |
| Output reuse: fmax | 8 × 3, float64 | 690.0 | 230.0 | 3.00× faster |
| Output reuse: argmax | 8 × 3, float64 | 960.0 | 320.0 | 3.00× faster |
| integer operator.not equal | 1,024 elements, int64 | 863.6 | 287.3 | 3.01× faster |
| negative | 3 elements | 394.7 | 131.3 | 3.01× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,300.0 | 5,400.0 | 3.02× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,450.0 | 3.02× faster |
| argmin | 1,024 elements | 1,291.5 | 427.5 | 3.02× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,300.0 | 760.0 | 3.03× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,460.0 | 1,140.0 | 3.04× faster |
| transpose | 16 × 64 | 463.0 | 152.5 | 3.04× faster |
| Array protocol: contains | 1,024 int64 elements | 2,340.1 | 769.7 | 3.04× faster |
| integer subtract | 1,024 elements, int64 | 1,129.2 | 370.7 | 3.05× faster |
| squared distance | 1,024 elements | 2,083.1 | 680.5 | 3.06× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| copy | 1,024 elements | 865.0 | 282.0 | 3.07× faster |
| integer operator.equal | 1,024 elements, int64 | 884.3 | 286.6 | 3.09× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| Output reuse: multiply | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Output reuse: maximum | 8 × 3, float64 | 680.0 | 220.0 | 3.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 3,000.0 | 970.0 | 3.09× faster |
| integer operator.invert | 3 elements, int64 | 416.4 | 134.5 | 3.10× faster |
| Output reuse: argmin | 8 × 3, float64 | 960.0 | 310.0 | 3.10× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,550.0 | 500.0 | 3.10× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 4,900.0 | 3.10× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 4,900.0 | 3.10× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,050.0 | 1,950.0 | 3.10× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| array equal | 3 elements | 1,475.5 | 473.0 | 3.12× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,000.0 | 1,600.0 | 3.12× faster |
| integer operator.positive | 3 elements, int64 | 423.1 | 135.2 | 3.13× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,380.0 | 1,080.0 | 3.13× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 14,215.0 | 4,540.0 | 3.13× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 700.0 | 3.14× faster |
| in-place right shift | 1,024 elements | 2,200.0 | 700.0 | 3.14× faster |
| 3D vector unary plus | pre-existing rows | 427.4 | 135.8 | 3.15× faster |
| where | 1,024 elements | 2,196.0 | 696.6 | 3.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 1,300.0 | 3.15× faster |
| integer operator.negative | 3 elements, int64 | 427.8 | 135.5 | 3.16× faster |
| sqrt | 3 elements | 374.4 | 118.5 | 3.16× faster |
| array equal | 1,024 elements | 2,153.0 | 681.0 | 3.16× faster |
| 2D vector unary plus | pre-existing rows | 426.0 | 134.6 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,700.0 | 1,800.0 | 3.17× faster |
| in-place bitwise and | 1,024 elements | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,040.0 | 960.0 | 3.17× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,050.0 | 1,900.0 | 3.18× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,530.0 | 480.0 | 3.19× faster |
| bool | scalar 3 | 287.0 | 90.0 | 3.19× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 4,800.0 | 1,500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,600.0 | 500.0 | 3.20× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 354.0 | 110.5 | 3.20× faster |
| linspace: dtype=float64 | 512 samples | 6,960.0 | 2,170.0 | 3.21× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 740.0 | 230.0 | 3.22× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| indices | 32 × 32 | 4,293.5 | 1,326.0 | 3.24× faster |
| Output reuse: positive | 512 × 3, float64 | 940.0 | 290.0 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| in-place floor divide | 3 elements | 1,300.0 | 400.0 | 3.25× faster |
| divmod | 1,024 elements | 14,390.5 | 4,419.3 | 3.26× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,345.0 | 720.0 | 3.26× faster |
| integer operator.add | 1,024 elements, int64 | 1,175.9 | 361.0 | 3.26× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,500.0 | 460.0 | 3.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 1,100.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 595.0 | 181.5 | 3.28× faster |
| bool | scalar 1,024 | 287.0 | 87.5 | 3.28× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,250.0 | 1,600.0 | 3.28× faster |
| frombuffer.offset | 3 elements | 596.0 | 181.5 | 3.28× faster |
| integer divmod | 1,024 elements, int64 | 9,344.1 | 2,844.3 | 3.29× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 210.0 | 3.29× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,860.0 | 870.0 | 3.29× faster |
| operator.divmod | 1,024 elements | 9,042.3 | 2,744.9 | 3.29× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,650.0 | 500.0 | 3.30× faster |
| sort | 3 elements, non-monotonic | 980.5 | 297.0 | 3.30× faster |
| Array method: all | 1,024 elements | 2,472.2 | 748.8 | 3.30× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,950.0 | 1,800.0 | 3.31× faster |
| take | 1,024 elements | 4,619.5 | 1,395.0 | 3.31× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 1,600.0 | 3.31× faster |
| Arguments: index range | 512 × 3, float64 | 28,930.0 | 8,730.0 | 3.31× faster |
| isclose | 1,024 elements | 19,961.0 | 6,004.5 | 3.32× faster |
| Output reuse: sum | 512 × 3, float64 | 7,015.0 | 2,110.0 | 3.32× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 450.0 | 3.33× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 450.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 300.0 | 3.33× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,500.0 | 450.0 | 3.33× faster |
| array equiv | 3 elements | 1,930.5 | 578.5 | 3.34× faster |
| integer operator.absolute | 3 elements, int64 | 434.8 | 130.2 | 3.34× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,350.0 | 1,600.0 | 3.34× faster |
| vstack | 1,024 elements | 3,333.0 | 995.5 | 3.35× faster |
| Array method: prod | 3 elements | 768.5 | 229.5 | 3.35× faster |
| isneginf | 1,024 elements | 2,644.5 | 788.0 | 3.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,700.0 | 1,100.0 | 3.36× faster |
| unique: return counts | 512 elements | 13,935.0 | 4,140.0 | 3.37× faster |
| Array protocol: reversed | 1,024 int64 elements | 31,205.0 | 9,262.7 | 3.37× faster |
| eye | 32 × 32 | 1,653.0 | 490.0 | 3.37× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,600.0 | 3.38× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,350.0 | 400.0 | 3.38× faster |
| moveaxis | 16 × 64 | 2,443.5 | 723.5 | 3.38× faster |
| Arguments: fromiter count | 512 Python integers | 8,785.0 | 2,590.0 | 3.39× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 1,900.0 | 3.39× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,460.0 | 430.0 | 3.40× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,010.0 | 590.0 | 3.41× faster |
| bincount | 1,024 elements | 1,596.5 | 468.5 | 3.41× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,850.0 | 2,010.0 | 3.41× faster |
| Output reuse: clip | 8 × 3, float64 | 2,080.0 | 610.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,250.1 | 364.3 | 3.43× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 200.0 | 3.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| reshape | 3 elements | 1,028.0 | 297.5 | 3.46× faster |
| count nonzero | 1,024 elements | 1,058.0 | 305.0 | 3.47× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,830.0 | 1,965.0 | 3.48× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,495.0 | 430.0 | 3.48× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,740.0 | 500.0 | 3.48× faster |
| Array method: min | 3 elements | 670.1 | 192.1 | 3.49× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,130.0 | 610.0 | 3.49× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,300.0 | 1,800.0 | 3.50× faster |
| Output reuse: equal | 8 × 3, float64 | 700.0 | 200.0 | 3.50× faster |
| vstack | 3 elements | 2,522.0 | 720.5 | 3.50× faster |
| Array protocol: iter | 1,024 int64 elements | 31,289.0 | 8,934.9 | 3.50× faster |
| diag | 3 elements | 1,284.5 | 366.5 | 3.50× faster |
| integer floor divide | 1,024 elements, int64 | 8,116.7 | 2,312.1 | 3.51× faster |
| linspace: dtype=int64 | 512 samples | 8,360.0 | 2,380.0 | 3.51× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,000.0 | 3,700.0 | 3.51× faster |
| linspace: retstep=True | 512 samples | 6,245.0 | 1,770.0 | 3.53× faster |
| fromiter | 1,024 elements | 17,262.5 | 4,888.0 | 3.53× faster |
| random.rand | 3 elements | 633.5 | 179.0 | 3.54× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| linspace: dtype=bool | 512 samples | 7,840.0 | 2,210.0 | 3.55× faster |
| Array method: max | 3 elements | 688.9 | 193.4 | 3.56× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,700.0 | 1,600.0 | 3.56× faster |
| random.uniform | 1,024 elements | 9,076.0 | 2,543.5 | 3.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,250.0 | 350.0 | 3.57× faster |
| array equiv | 1,024 elements | 2,527.5 | 707.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| operator.floordiv | 1,024 elements | 7,947.6 | 2,211.6 | 3.59× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 750.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| Output reuse: less | 8 × 3, float64 | 720.0 | 200.0 | 3.60× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,500.0 | 1,800.0 | 3.61× faster |
| diff | 3 elements | 2,191.5 | 605.5 | 3.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,800.0 | 1,600.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,450.0 | 400.0 | 3.62× faster |
| column stack | 3 elements | 2,295.0 | 632.5 | 3.63× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,180.0 | 600.0 | 3.63× faster |
| fliplr | 3 elements | 436.0 | 120.0 | 3.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,100.0 | 1,950.0 | 3.64× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,600.0 | 3,450.0 | 3.65× faster |
| Array method: any | 3 elements | 1,456.0 | 398.5 | 3.65× faster |
| Arguments: index range | 8 × 3, float64 | 2,450.0 | 670.0 | 3.66× faster |
| divmod | 3 elements | 1,167.1 | 318.7 | 3.66× faster |
| 2D vector addition | indexed row, tuple as right operand | 978.5 | 266.6 | 3.67× faster |
| linspace: endpoint=False | 512 samples | 5,400.0 | 1,470.0 | 3.67× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,150.0 | 1,400.0 | 3.68× faster |
| Output reuse: greater | 8 × 3, float64 | 700.0 | 190.0 | 3.68× faster |
| fliplr | 1,024 elements | 438.5 | 119.0 | 3.68× faster |
| moveaxis | 1 × 3 | 2,489.5 | 675.5 | 3.69× faster |
| Array method: sum | 1,024 elements | 978.9 | 264.8 | 3.70× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,480.0 | 940.0 | 3.70× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 13,700.0 | 3,700.0 | 3.70× faster |
| diag | 32 elements | 1,730.0 | 467.0 | 3.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,400.0 | 3.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,300.0 | 350.0 | 3.71× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 985.1 | 264.9 | 3.72× faster |
| ix  | 1,024 elements | 2,187.1 | 587.8 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 958.4 | 257.4 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 980.8 | 263.0 | 3.73× faster |
| flatnonzero | 3 elements | 1,109.5 | 297.5 | 3.73× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,700.0 | 3.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 12,700.0 | 3,400.0 | 3.74× faster |
| cumsum | 1,024 elements | 4,011.5 | 1,071.5 | 3.74× faster |
| allclose | 1,024 elements | 21,968.5 | 5,865.5 | 3.75× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 750.0 | 200.0 | 3.75× faster |
| outer | 1,024 elements | 16,920.0 | 4,511.5 | 3.75× faster |
| 2D vector addition | indexed row, tuple as left operand | 980.6 | 261.4 | 3.75× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 12,650.0 | 3,370.0 | 3.75× faster |
| trace | 32 × 32 | 1,220.0 | 324.5 | 3.76× faster |
| intp | scalar 1,024 | 328.5 | 87.0 | 3.78× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,600.0 | 3,600.0 | 3.78× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 450.0 | 3.78× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 995.5 | 263.5 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,300.0 | 3,250.0 | 3.78× faster |
| 3D vector negation | pre-existing rows | 445.9 | 117.8 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,016.2 | 268.3 | 3.79× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,730.0 | 720.0 | 3.79× faster |
| 2D vector negation | pre-existing rows | 442.3 | 116.5 | 3.80× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,850.0 | 750.0 | 3.80× faster |
| int64 | scalar 3 | 325.5 | 85.5 | 3.81× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 996.6 | 261.1 | 3.82× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,500.0 | 1,700.0 | 3.82× faster |
| intp | scalar 3 | 325.0 | 85.0 | 3.82× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,640.0 | 690.0 | 3.83× faster |
| unique: return index | 512 elements | 15,940.0 | 4,165.0 | 3.83× faster |
| eye | 2 × 2 | 1,431.0 | 373.5 | 3.83× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,018.0 | 265.7 | 3.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,450.0 | 900.0 | 3.83× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,400.0 | 3,750.0 | 3.84× faster |
| amin | 1,024 elements | 1,601.5 | 417.0 | 3.84× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,500.0 | 650.0 | 3.85× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,027.2 | 266.8 | 3.85× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,029.3 | 267.3 | 3.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,700.0 | 700.0 | 3.86× faster |
| int64 | scalar 1,024 | 328.0 | 85.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,012.5 | 261.5 | 3.87× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,035.2 | 266.7 | 3.88× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,700.0 | 3.88× faster |
| ptp | 1,024 elements | 2,765.5 | 710.0 | 3.90× faster |
| Output reuse: hypot | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| Output reuse: right shift | 8 × 3, int64 | 780.0 | 200.0 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,100.0 | 3,100.0 | 3.90× faster |
| ix  | 3 elements | 2,223.2 | 569.0 | 3.91× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,650.0 | 1,700.0 | 3.91× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,740.0 | 700.0 | 3.91× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,605.0 | 410.0 | 3.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 978.5 | 249.1 | 3.93× faster |
| distance | 1,024 elements | 2,955.0 | 752.1 | 3.93× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,044.0 | 265.2 | 3.94× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,700.0 | 1,700.0 | 3.94× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,600.0 | 3,700.0 | 3.95× faster |
| Array protocol: iter | 3 int64 elements | 588.8 | 149.2 | 3.95× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,000.0 | 3,800.0 | 3.95× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,345.0 | 1,090.0 | 3.99× faster |
| amax | 1,024 elements | 1,626.2 | 407.8 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 750.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,200.0 | 3,300.0 | 4.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,600.0 | 650.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,800.0 | 450.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,200.0 | 300.0 | 4.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,200.0 | 300.0 | 4.00× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,600.0 | 400.0 | 4.00× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,450.0 | 1,110.0 | 4.01× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,023.0 | 254.9 | 4.01× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 760.4 | 189.0 | 4.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,500.0 | 3,600.0 | 4.03× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,250.0 | 310.0 | 4.03× faster |
| positive | 1,024 elements | 831.8 | 206.0 | 4.04× faster |
| 2D vector addition | existing row, tuple as right operand | 760.4 | 187.9 | 4.05× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,645.0 | 900.0 | 4.05× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 24,300.0 | 6,000.0 | 4.05× faster |
| clip | 1,024 elements | 3,019.3 | 745.2 | 4.05× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,700.0 | 4.06× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,790.0 | 440.0 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,800.0 | 2,900.0 | 4.07× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 700.0 | 4.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 700.0 | 4.07× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 5,700.0 | 1,400.0 | 4.07× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,850.0 | 700.0 | 4.07× faster |
| determinant | 32 × 32 | 11,269.0 | 2,766.9 | 4.07× faster |
| 2D vector subtraction | existing row, tuple as right operand | 777.2 | 190.8 | 4.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,050.0 | 3,200.0 | 4.08× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 6,610.0 | 1,620.0 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 769.8 | 188.6 | 4.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 764.1 | 187.2 | 4.08× faster |
| take | 3 elements | 1,126.0 | 275.0 | 4.09× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,720.0 | 420.0 | 4.10× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,270.0 | 310.0 | 4.10× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,300.0 | 3,000.0 | 4.10× faster |
| stack | 1,024 elements | 3,204.1 | 779.1 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| searchsorted | 1,024 elements | 15,562.0 | 3,777.5 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,650.0 | 400.0 | 4.12× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,650.0 | 400.0 | 4.12× faster |
| Arguments: searchsorted right | 8 elements | 1,155.0 | 280.0 | 4.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 3,000.0 | 4.13× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,850.0 | 1,650.0 | 4.15× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 650.0 | 4.15× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 5,400.0 | 1,300.0 | 4.15× faster |
| trace | 1 × 3 | 1,246.5 | 300.0 | 4.16× faster |
| 2D vector addition | existing row, tuple as left operand | 779.5 | 187.3 | 4.16× faster |
| linalg.det | 32 × 32 | 10,711.0 | 2,573.2 | 4.16× faster |
| identity | 2 × 2 | 1,716.5 | 412.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,500.0 | 600.0 | 4.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,000.0 | 3,600.0 | 4.17× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 8,750.0 | 2,100.0 | 4.17× faster |
| diff | 1,024 elements | 2,921.0 | 701.0 | 4.17× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 795.2 | 190.7 | 4.17× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 765.7 | 183.6 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as right operand | 805.5 | 192.9 | 4.18× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 1,700.0 | 4.18× faster |
| Arguments: take wrap | 512 × 3, float64 | 5,960.0 | 1,425.0 | 4.18× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,450.0 | 3,450.0 | 4.19× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 858.6 | 204.9 | 4.19× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,145.0 | 750.0 | 4.19× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,300.0 | 310.0 | 4.19× faster |
| 3D vector addition | existing row, tuple as right operand | 798.5 | 190.4 | 4.19× faster |
| Arguments: take clip | 512 × 3, float64 | 5,880.0 | 1,400.0 | 4.20× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,950.0 | 700.0 | 4.21× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,680.0 | 1,110.0 | 4.22× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,500.0 | 3,200.0 | 4.22× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 22,400.0 | 5,300.0 | 4.23× faster |
| identity | 32 × 32 | 2,259.5 | 534.5 | 4.23× faster |
| 3D vector subtraction | existing row, tuple as left operand | 811.3 | 191.3 | 4.24× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,950.0 | 3,050.0 | 4.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,650.0 | 3,450.0 | 4.25× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 814.0 | 191.6 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 400.0 | 4.25× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 400.0 | 4.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,550.0 | 600.0 | 4.25× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| ravel multi index | 3 elements | 1,140.0 | 267.5 | 4.26× faster |
| Output reuse: left shift | 8 × 3, int64 | 810.0 | 190.0 | 4.26× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 10,200.0 | 2,390.0 | 4.27× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,570.0 | 1,070.0 | 4.27× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,330.0 | 310.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,800.0 | 650.0 | 4.31× faster |
| 3D vector addition | existing row, tuple as left operand | 812.5 | 188.6 | 4.31× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 22,950.0 | 5,300.0 | 4.33× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 808.8 | 186.7 | 4.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 24,300.0 | 5,600.0 | 4.34× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 20,450.0 | 4,700.0 | 4.35× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,050.0 | 700.0 | 4.36× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,700.0 | 4,750.0 | 4.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,270.0 | 520.0 | 4.37× faster |
| rollaxis | 1 × 3 | 813.5 | 186.0 | 4.37× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,250.0 | 1,200.0 | 4.38× faster |
| broadcast arrays | 3 elements | 1,471.5 | 336.0 | 4.38× faster |
| rollaxis | 16 × 64 | 827.0 | 188.5 | 4.39× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,450.0 | 330.0 | 4.39× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 21,100.0 | 4,800.0 | 4.40× faster |
| cross | 1,024 × 3 | 27,625.5 | 6,247.9 | 4.42× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 766.7 | 173.1 | 4.43× faster |
| rad2deg | 1,024 elements | 2,009.1 | 453.2 | 4.43× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 8,960.0 | 2,020.0 | 4.44× faster |
| degrees | 1,024 elements | 2,010.8 | 453.3 | 4.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| broadcast arrays | 1,024 elements | 1,496.0 | 336.5 | 4.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,250.0 | 3,200.0 | 4.45× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,300.0 | 3,200.0 | 4.47× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 4,600.0 | 4.48× faster |
| Output reuse: stack | 8 × 3, float64 | 2,870.0 | 640.0 | 4.48× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,840.0 | 410.0 | 4.49× faster |
| integer positive | 1,024 elements, int64 | 948.5 | 210.9 | 4.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,150.0 | 700.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 15,300.0 | 3,400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,800.0 | 400.0 | 4.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,800.0 | 400.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| in-place left shift | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 795.6 | 176.5 | 4.51× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,450.0 | 320.0 | 4.53× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,720.0 | 600.0 | 4.53× faster |
| Arguments: take clip | 8 × 3, float64 | 1,360.0 | 300.0 | 4.53× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 19,950.0 | 4,400.0 | 4.53× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 2,050.0 | 4.54× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,860.0 | 410.0 | 4.54× faster |
| around | 1,024 elements | 1,734.0 | 382.0 | 4.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,100.0 | 900.0 | 4.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,050.0 | 4,400.0 | 4.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 7,300.0 | 1,600.0 | 4.56× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,330.0 | 510.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,550.0 | 3,400.0 | 4.57× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,600.0 | 4,500.0 | 4.58× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 20,150.0 | 4,400.0 | 4.58× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,750.0 | 600.0 | 4.58× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,100.0 | 5,250.0 | 4.59× faster |
| right shift | 1,024 elements | 1,916.9 | 417.1 | 4.60× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,100.0 | 4.62× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,290.0 | 2,010.0 | 4.62× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,890.0 | 1,700.0 | 4.64× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,000.0 | 2,800.0 | 4.64× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,440.0 | 310.0 | 4.65× faster |
| full like | 3 elements | 1,202.5 | 258.0 | 4.66× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| integer true divide | 3 elements, int64 | 1,012.5 | 216.5 | 4.68× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,550.0 | 1,400.0 | 4.68× faster |
| integer divide | 3 elements, int64 | 990.1 | 211.5 | 4.68× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 20,900.0 | 4,450.0 | 4.70× faster |
| interp.unordered | 3 elements | 970.5 | 206.5 | 4.70× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,650.0 | 1,400.0 | 4.75× faster |
| expand dims | 1,024 elements | 1,555.0 | 327.0 | 4.76× faster |
| dot | 3 elements | 766.7 | 161.2 | 4.76× faster |
| left shift | 1,024 elements | 1,631.9 | 342.5 | 4.76× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 20,250.0 | 4,250.0 | 4.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,400.0 | 2,600.0 | 4.77× faster |
| vecdot | 3 elements | 853.0 | 178.5 | 4.78× faster |
| full | 3 elements | 937.5 | 196.0 | 4.78× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,400.0 | 4.79× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,400.0 | 500.0 | 4.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,300.0 | 1,100.0 | 4.82× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,750.0 | 1,400.0 | 4.82× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,335.0 | 1,520.0 | 4.83× faster |
| meshgrid | two 32-element vectors | 14,340.0 | 2,971.5 | 4.83× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| interp | 3 elements | 1,063.5 | 220.0 | 4.83× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 22,250.0 | 4,600.0 | 4.84× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,130.0 | 440.0 | 4.84× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| matmul | 3 elements | 937.6 | 192.7 | 4.87× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,950.0 | 400.0 | 4.88× faster |
| broadcast shapes | 1,024 elements | 1,365.0 | 280.0 | 4.88× faster |
| nonzero | 1,024 elements | 4,538.5 | 928.5 | 4.89× faster |
| stack | 3 elements | 2,419.1 | 493.6 | 4.90× faster |
| full like | 1,024 elements | 1,526.0 | 310.5 | 4.91× faster |
| flatnonzero | 1,024 elements | 5,099.0 | 1,037.0 | 4.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| all | 1,024 elements | 3,487.3 | 707.0 | 4.93× faster |
| broadcast shapes | 3 elements | 1,374.0 | 278.5 | 4.93× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 20,750.0 | 4,200.0 | 4.94× faster |
| integer operator.positive | 1,024 elements, int64 | 999.6 | 202.2 | 4.94× faster |
| round | 1,024 elements | 1,663.2 | 336.3 | 4.95× faster |
| Output reuse: radians | 512 × 3, float64 | 2,600.0 | 525.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 1,300.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,450.0 | 1,300.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,700.0 | 1,350.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,700.0 | 1,350.0 | 4.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,390.0 | 680.0 | 4.99× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,345.0 | 4,270.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 700.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,400.0 | 5.00× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,250.0 | 650.0 | 5.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,110.0 | 420.0 | 5.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 21,150.0 | 4,200.0 | 5.04× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,550.0 | 1,300.0 | 5.04× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,410.0 | 1,470.0 | 5.04× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,200.0 | 4,200.0 | 5.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,250.0 | 4,200.0 | 5.06× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,650.0 | 2,300.0 | 5.07× faster |
| Output reuse: std | 512 × 3, float64 | 29,350.0 | 5,790.0 | 5.07× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,530.0 | 1,880.0 | 5.07× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,600.0 | 1,300.0 | 5.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 900.0 | 5.11× faster |
| Output reuse: mean | 512 × 3, float64 | 10,325.0 | 2,015.0 | 5.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,080.0 | 405.0 | 5.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,700.0 | 1,300.0 | 5.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 20,650.0 | 4,000.0 | 5.16× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| where | 3 elements | 956.5 | 185.1 | 5.17× faster |
| Output reuse: var | 512 × 3, float64 | 27,855.0 | 5,390.0 | 5.17× faster |
| isposinf | 1,024 elements | 3,311.5 | 640.5 | 5.17× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,900.0 | 2,100.0 | 5.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 28,575.0 | 5,500.0 | 5.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 20,800.0 | 4,000.0 | 5.20× faster |
| Arguments: var ddof | 512 × 3, float64 | 27,690.0 | 5,320.0 | 5.20× faster |
| Arguments: std correction | 512 × 3, float64 | 28,440.0 | 5,460.0 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,800.0 | 1,300.0 | 5.23× faster |
| full | 1,024 elements | 1,248.0 | 238.5 | 5.23× faster |
| Array protocol: repr | 1,024 int64 elements | 32,111.0 | 6,118.7 | 5.25× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 14,250.0 | 2,700.0 | 5.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,600.0 | 1,250.0 | 5.28× faster |
| broadcast to | 1,024 elements | 2,508.0 | 474.5 | 5.29× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,335.0 | 630.0 | 5.29× faster |
| broadcast to | 3 elements | 2,456.5 | 464.0 | 5.29× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,400.0 | 640.0 | 5.31× faster |
| Arguments: std dtype | 512 × 3, float64 | 29,235.0 | 5,485.0 | 5.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| hypot | 1,024 elements | 5,342.9 | 1,001.7 | 5.33× faster |
| Arguments: var dtype | 512 × 3, float64 | 28,010.0 | 5,250.0 | 5.34× faster |
| operator.left shift | 1,024 elements | 1,672.3 | 312.6 | 5.35× faster |
| operator.right shift | 1,024 elements | 1,994.1 | 371.4 | 5.37× faster |
| searchsorted | 3 elements | 1,101.5 | 204.5 | 5.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,000.0 | 5.40× faster |
| integer operator.true divide | 3 elements, int64 | 1,084.5 | 200.4 | 5.41× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,280.0 | 790.0 | 5.42× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 17,835.0 | 3,290.0 | 5.42× faster |
| hstack | 1,024 elements | 2,499.0 | 460.7 | 5.42× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,900.0 | 350.0 | 5.43× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 2,900.0 | 5.45× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,090.0 | 200.0 | 5.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,200.0 | 950.0 | 5.47× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,600.0 | 2,300.0 | 5.48× faster |
| Arguments: var correction | 512 × 3, float64 | 28,410.0 | 5,175.0 | 5.49× faster |
| Output reuse: stack | 512 × 3, float64 | 7,585.0 | 1,380.0 | 5.50× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,300.0 | 2,600.0 | 5.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,880.0 | 520.0 | 5.54× faster |
| integer operator.matmul | 3 elements, int64 | 933.3 | 168.4 | 5.54× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 71,990.0 | 12,975.0 | 5.55× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 450.0 | 5.56× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 15,000.0 | 2,700.0 | 5.56× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| Array method: mean | 1,024 elements | 2,952.5 | 527.0 | 5.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,205.0 | 750.0 | 5.61× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,540.0 | 630.0 | 5.62× faster |
| argsort | 3 elements, non-monotonic | 1,234.0 | 219.5 | 5.62× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,800.0 | 5.64× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,255.0 | 2,170.0 | 5.65× faster |
| argmax | 3 elements | 1,042.5 | 184.5 | 5.65× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,727.5 | 4,545.0 | 5.66× faster |
| fabs | 1,024 elements | 2,629.5 | 463.0 | 5.68× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 14,900.0 | 2,600.0 | 5.73× faster |
| random.randint | 1,024 elements | 12,084.5 | 2,108.0 | 5.73× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 2,700.0 | 5.74× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,200.0 | 900.0 | 5.78× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| sum | 1,024 elements | 1,656.5 | 284.8 | 5.82× faster |
| argmin | 3 elements | 1,097.0 | 188.0 | 5.84× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,210.0 | 720.0 | 5.85× faster |
| Arguments: unique equal nan | 512 elements | 14,050.0 | 2,400.0 | 5.85× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,695.0 | 460.0 | 5.86× faster |
| Array method: sum | 3 elements | 646.7 | 110.2 | 5.87× faster |
| interp | 1,024 elements | 8,099.5 | 1,379.5 | 5.87× faster |
| 2D vector cross product | pre-existing rows | 485.8 | 82.7 | 5.87× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 72,935.0 | 12,415.0 | 5.87× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 900.0 | 5.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 950.0 | 5.89× faster |
| repeat | 3 elements | 1,179.0 | 199.0 | 5.92× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 17,200.0 | 2,900.0 | 5.93× faster |
| Output reuse: nanmin | 512 × 3, float64 | 18,960.0 | 3,190.0 | 5.94× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 15,800.0 | 2,650.0 | 5.96× faster |
| repeat | 1,024 elements | 6,981.0 | 1,164.5 | 5.99× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,062.0 | 3,507.5 | 6.00× faster |
| std | 1,024 elements | 12,680.5 | 2,100.5 | 6.04× faster |
| zeros like: dtype=bool | 8 elements | 1,210.0 | 200.0 | 6.05× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,900.0 | 4,100.0 | 6.07× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,420.0 | 1,220.0 | 6.08× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,210.0 | 1,020.0 | 6.09× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,150.0 | 1,500.0 | 6.10× faster |
| meshgrid | two 3-element vectors | 12,714.0 | 2,081.0 | 6.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 900.0 | 6.11× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,500.0 | 900.0 | 6.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,200.0 | 1,500.0 | 6.13× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 67,905.0 | 11,065.0 | 6.14× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,540.0 | 250.0 | 6.16× faster |
| around | 3 elements | 1,205.5 | 194.5 | 6.20× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,410.0 | 710.0 | 6.21× faster |
| array | 1,024 elements | 36,742.5 | 5,902.1 | 6.23× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,500.0 | 400.0 | 6.25× faster |
| zeros like: dtype=bool | 512 elements | 1,250.0 | 200.0 | 6.25× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,500.0 | 400.0 | 6.25× faster |
| deg2rad | 1,024 elements | 2,005.5 | 320.1 | 6.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,100.0 | 1,450.0 | 6.28× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 10,100.0 | 1,600.0 | 6.31× faster |
| Array method: any | 1,024 elements | 2,445.0 | 387.0 | 6.32× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: nanmax | 512 × 3, float64 | 18,825.0 | 2,970.0 | 6.34× faster |
| Output reuse: amax | 8 × 3, float64 | 2,160.0 | 340.0 | 6.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 8,900.0 | 1,400.0 | 6.36× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,550.0 | 400.0 | 6.38× faster |
| radians | 1,024 elements | 1,998.0 | 312.6 | 6.39× faster |
| Output reuse: amin | 8 × 3, float64 | 2,115.0 | 330.0 | 6.41× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,450.0 | 850.0 | 6.41× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,900.0 | 6.41× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,255.0 | 975.0 | 6.42× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 190.0 | 6.42× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 68,695.0 | 10,655.0 | 6.45× faster |
| array split | 1,024 elements | 7,327.5 | 1,134.5 | 6.46× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,100.0 | 2,800.0 | 6.46× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,795.0 | 1,050.0 | 6.47× faster |
| split | 3 elements | 7,103.5 | 1,097.5 | 6.47× faster |
| zeros like: dtype=int | 8 elements | 1,230.0 | 190.0 | 6.47× faster |
| Output reuse: greater equal | 8 × 3, float64 | 1,230.0 | 190.0 | 6.47× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 17,500.0 | 2,700.0 | 6.48× faster |
| split | 1,024 elements | 8,105.5 | 1,249.5 | 6.49× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,310.0 | 510.0 | 6.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 400.0 | 6.50× faster |
| Output reuse: prod | 512 × 3, float64 | 6,245.0 | 960.0 | 6.51× faster |
| zeros like: dtype=int | 512 elements | 1,400.0 | 215.0 | 6.51× faster |
| unique with inverse indices | 512 elements, int64, reversed | 26,800.0 | 4,100.0 | 6.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,000.0 | 2,600.0 | 6.54× faster |
| expand dims | 3 elements | 2,111.0 | 322.5 | 6.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,300.0 | 800.0 | 6.62× faster |
| Array method: all | 3 elements | 1,323.1 | 198.6 | 6.66× faster |
| ravel multi index | 1,024 elements | 6,177.0 | 925.0 | 6.68× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| zeros like: dtype=float | 512 elements | 1,425.0 | 210.0 | 6.79× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,400.0 | 3,000.0 | 6.80× faster |
| array split | 3 elements | 6,472.5 | 945.5 | 6.85× faster |
| argwhere | 1,024 elements | 7,671.8 | 1,113.8 | 6.89× faster |
| operator.matmul | 3 elements | 944.0 | 136.5 | 6.92× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,000.0 | 2,600.0 | 6.92× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,150.0 | 455.0 | 6.92× faster |
| nansum | 1,024 elements, finite/NaN | 9,702.0 | 1,395.0 | 6.95× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 400.0 | 7.00× faster |
| ones | 1,024 elements | 1,284.6 | 183.1 | 7.02× faster |
| round | 3 elements | 1,073.7 | 152.8 | 7.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,400.0 | 2,900.0 | 7.03× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,730.0 | 530.0 | 7.04× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,190.0 | 450.0 | 7.09× faster |
| Arguments: unique options | 512 elements | 33,020.0 | 4,640.0 | 7.12× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 400.0 | 7.12× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,130.0 | 860.0 | 7.13× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,870.0 | 820.0 | 7.16× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,305.0 | 880.0 | 7.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,300.0 | 600.0 | 7.17× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,455.0 | 340.0 | 7.22× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 400.0 | 7.25× faster |
| unique: return index, return counts, return inverse | 512 elements | 33,540.0 | 4,610.0 | 7.28× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,130.0 | 430.0 | 7.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,400.0 | 600.0 | 7.33× faster |
| Output reuse: sum | 8 × 3, float64 | 1,980.0 | 270.0 | 7.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,910.0 | 260.0 | 7.35× faster |
| Array method: mean | 3 elements | 2,598.5 | 349.5 | 7.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 306,065.0 | 40,985.0 | 7.47× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,200.0 | 1,900.0 | 7.47× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 400.0 | 7.50× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 24,000.0 | 3,200.0 | 7.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,000.0 | 400.0 | 7.50× faster |
| prod | 3 elements | 1,394.0 | 185.5 | 7.51× faster |
| sin | 1,024 elements | 4,165.4 | 553.6 | 7.52× faster |
| ones like | 3 elements | 1,403.5 | 186.5 | 7.53× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 430.0 | 7.56× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,130.0 | 810.0 | 7.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,320.0 | 965.0 | 7.59× faster |
| cos | 1,024 elements | 4,206.1 | 552.9 | 7.61× faster |
| ones like | 1,024 elements | 1,788.0 | 235.0 | 7.61× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 24,100.0 | 3,150.0 | 7.65× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,160.0 | 670.0 | 7.70× faster |
| inner | 3 elements | 990.0 | 128.5 | 7.70× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,860.0 | 240.0 | 7.75× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,710.0 | 220.0 | 7.77× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,410.0 | 180.0 | 7.83× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 25,150.0 | 3,200.0 | 7.86× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,200.0 | 1,800.0 | 7.89× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 25,300.0 | 3,200.0 | 7.91× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 4,910.0 | 620.0 | 7.92× faster |
| isneginf | 3 elements | 1,443.0 | 181.0 | 7.97× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,200.0 | 400.0 | 8.00× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,040.0 | 620.0 | 8.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| ones | 3 elements | 983.4 | 120.6 | 8.15× faster |
| cumsum | 3 elements | 1,467.0 | 179.5 | 8.17× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,370.0 | 410.0 | 8.22× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,140.0 | 260.0 | 8.23× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 4,870.0 | 580.0 | 8.40× faster |
| zeros like | 1,024 elements | 1,459.2 | 172.3 | 8.47× faster |
| Arguments: interp period | 8 elements | 11,280.0 | 1,330.0 | 8.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,250.0 | 500.0 | 8.50× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,940.0 | 2,810.0 | 8.52× faster |
| outer | 3 elements | 2,204.0 | 253.5 | 8.69× faster |
| hstack | 3 elements | 1,724.8 | 198.0 | 8.71× faster |
| mean | 1,024 elements | 3,362.0 | 385.5 | 8.72× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,100.0 | 240.0 | 8.75× faster |
| indices | 2 × 2 | 2,963.0 | 338.5 | 8.75× faster |
| clip | 3 elements | 2,179.8 | 248.3 | 8.78× faster |
| Output reuse: all | 8 × 3, float64 | 2,120.0 | 240.0 | 8.83× faster |
| unique: return index | 8 elements | 5,590.0 | 630.0 | 8.87× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,620.0 | 520.0 | 8.88× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 5,385.0 | 600.0 | 8.97× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,500.0 | 500.0 | 9.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 500.0 | 9.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 500.0 | 9.00× faster |
| zeros like | 3 elements | 1,175.3 | 130.0 | 9.04× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,900.0 | 210.0 | 9.05× faster |
| any | 3 elements | 2,190.5 | 239.5 | 9.15× faster |
| Output reuse: take | 8 × 3, float64 | 1,830.0 | 200.0 | 9.15× faster |
| random.uniform | 3 elements | 2,043.0 | 223.0 | 9.16× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,650.0 | 180.0 | 9.17× faster |
| Arguments: diff order axis | 8 × 3, float64 | 5,270.0 | 570.0 | 9.25× faster |
| linspace | 1,024 elements | 6,843.1 | 736.5 | 9.29× faster |
| Output reuse: all | 512 × 3, float64 | 9,250.0 | 980.0 | 9.44× faster |
| 3D vector dot product | pre-existing rows | 778.8 | 82.2 | 9.47× faster |
| amin | 3 elements | 1,319.4 | 139.1 | 9.49× faster |
| Output reuse: any | 8 × 3, float64 | 2,190.0 | 230.0 | 9.52× faster |
| interp.periodic | 3 elements | 10,601.5 | 1,107.5 | 9.57× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,605.0 | 585.0 | 9.58× faster |
| diagflat | 32 elements | 5,198.5 | 540.0 | 9.63× faster |
| 2D vector dot product | pre-existing rows | 784.6 | 81.5 | 9.63× faster |
| amax | 3 elements | 1,356.1 | 140.4 | 9.66× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,750.0 | 180.0 | 9.72× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 3,900.0 | 400.0 | 9.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 5,570.0 | 570.0 | 9.77× faster |
| linspace: dtype=int64 | 8 samples | 6,940.0 | 710.0 | 9.77× faster |
| ptp | 3 elements | 2,458.0 | 244.5 | 10.05× faster |
| Output reuse: take | 512 × 3, float64 | 6,050.0 | 600.0 | 10.08× faster |
| cumprod | 3 elements | 1,437.7 | 141.7 | 10.15× faster |
| diagflat | 3 elements | 4,625.0 | 451.0 | 10.25× faster |
| linspace: dtype=float64 | 8 samples | 6,090.0 | 590.0 | 10.32× faster |
| tile | 1,024 elements | 3,580.5 | 346.5 | 10.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 21,010.0 | 2,030.0 | 10.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,600.0 | 1,600.0 | 10.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 16,300.0 | 1,550.0 | 10.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,800.0 | 170.0 | 10.59× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,070.0 | 195.0 | 10.62× faster |
| sum | 3 elements | 1,347.9 | 126.7 | 10.64× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,600.0 | 10.69× faster |
| arccos | 1,024 elements | 6,402.2 | 597.9 | 10.71× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 20,475.0 | 1,900.0 | 10.78× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,210.0 | 205.0 | 10.78× faster |
| isposinf | 3 elements | 1,886.5 | 173.5 | 10.87× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 5,560.0 | 510.0 | 10.90× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 54,885.0 | 5,030.0 | 10.91× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,565.0 | 5,625.0 | 10.94× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 20,720.0 | 1,890.0 | 10.96× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 55,095.0 | 5,000.0 | 11.02× faster |
| tan | 1,024 elements | 6,759.1 | 612.3 | 11.04× faster |
| squared length | 3 elements | 771.8 | 69.8 | 11.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 57,845.0 | 5,210.0 | 11.10× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 51,800.0 | 4,650.0 | 11.14× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 58,130.0 | 5,205.0 | 11.17× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,000.0 | 2,400.0 | 11.25× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,670.0 | 590.0 | 11.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,100.0 | 1,500.0 | 11.40× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,100.0 | 2,200.0 | 11.41× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 53,400.0 | 4,600.0 | 11.61× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 58,890.0 | 5,060.0 | 11.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 58,595.0 | 4,985.0 | 11.75× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,470.0 | 380.0 | 11.76× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,960.0 | 5,060.0 | 11.85× faster |
| linspace: dtype=bool | 8 samples | 6,225.0 | 520.0 | 11.97× faster |
| nansum | 3 elements, finite/NaN | 4,054.5 | 338.0 | 12.00× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 3,600.0 | 300.0 | 12.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,560.0 | 380.0 | 12.00× faster |
| unique: axis=0, return counts | 512 × 2 | 231,495.0 | 19,230.0 | 12.04× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,390.0 | 280.0 | 12.11× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,420.0 | 280.0 | 12.21× faster |
| 3D vector squared length | pre-existing rows | 858.7 | 69.6 | 12.34× faster |
| 2D vector squared length | pre-existing rows | 850.8 | 68.8 | 12.37× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,600.0 | 210.0 | 12.38× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,750.0 | 1,100.0 | 12.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 17,955.0 | 1,415.0 | 12.69× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 7,240.0 | 570.0 | 12.70× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,050.0 | 1,100.0 | 12.77× faster |
| unique: axis=0, return index | 512 × 2 | 248,710.0 | 19,345.0 | 12.86× faster |
| mean | 3 elements | 2,824.0 | 219.0 | 12.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,300.0 | 400.0 | 13.25× faster |
| linspace: endpoint=False | 8 samples | 4,940.0 | 370.0 | 13.35× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 270,870.0 | 20,050.0 | 13.51× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,050.0 | 1,100.0 | 13.68× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,700.0 | 1,000.0 | 13.70× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,500.0 | 400.0 | 13.75× faster |
| unravel index | 1,024 elements | 15,406.5 | 1,101.5 | 13.99× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 14,000.0 | 1,000.0 | 14.00× faster |
| linspace: retstep=True | 8 samples | 5,625.0 | 400.0 | 14.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,200.0 | 1,000.0 | 14.20× faster |
| any | 1,024 elements | 3,443.0 | 240.0 | 14.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,550.0 | 1,000.0 | 14.55× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,805.0 | 260.0 | 14.63× faster |
| all | 3 elements | 2,130.7 | 144.6 | 14.74× faster |
| tile | 3 elements | 2,981.5 | 198.0 | 15.06× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 58,690.0 | 3,880.0 | 15.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 15,250.0 | 1,000.0 | 15.25× faster |
| mean method: out | 512 × 4 × 3, float64 | 58,375.0 | 3,810.0 | 15.32× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 59,055.0 | 3,830.0 | 15.42× faster |
| 3D vector distance | pre-existing rows | 2,204.1 | 141.1 | 15.62× faster |
| random.seed | seed value | 1,438.0 | 92.0 | 15.63× faster |
| distance | 3 elements | 2,213.8 | 141.6 | 15.63× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,650.0 | 800.0 | 15.81× faster |
| 2D vector distance | pre-existing rows | 2,203.0 | 139.0 | 15.85× faster |
| Output reuse: mean | 8 × 3, float64 | 4,455.0 | 280.0 | 15.91× faster |
| mean function: out | 512 × 4 × 3, float64 | 59,355.0 | 3,730.0 | 15.91× faster |
| linalg.norm | 3 elements | 1,482.1 | 93.1 | 15.92× faster |
| determinant | 3 × 3 | 2,883.2 | 179.7 | 16.04× faster |
| linalg.det | 3 × 3 | 2,868.5 | 176.2 | 16.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,200.0 | 800.0 | 16.50× faster |
| argwhere | 3 elements | 2,552.7 | 154.7 | 16.50× faster |
| 2D vector length (norm) | pre-existing rows | 1,522.1 | 91.4 | 16.65× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,000.0 | 180.0 | 16.67× faster |
| squared distance | 3 elements | 1,502.2 | 88.6 | 16.95× faster |
| random.randint | 3 elements | 4,926.5 | 289.0 | 17.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,800.0 | 800.0 | 17.25× faster |
| 3D vector length (norm) | pre-existing rows | 1,537.9 | 88.1 | 17.46× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,510.0 | 940.0 | 17.56× faster |
| roll | 1,024 elements | 8,760.0 | 497.5 | 17.61× faster |
| Output reuse: var | 8 × 3, float64 | 10,935.0 | 620.0 | 17.64× faster |
| 3D vector squared distance | pre-existing rows | 1,513.8 | 85.1 | 17.79× faster |
| 2D vector squared distance | pre-existing rows | 1,484.0 | 82.8 | 17.92× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,770.0 | 210.0 | 17.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,600.0 | 800.0 | 18.25× faster |
| Output reuse: any | 512 × 3, float64 | 9,000.0 | 490.0 | 18.37× faster |
| nanmax | 3 elements, finite/NaN | 2,968.5 | 159.0 | 18.67× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 72,035.0 | 3,850.0 | 18.71× faster |
| nanmin | 3 elements, finite/NaN | 2,956.5 | 158.0 | 18.71× faster |
| normalize | 3 elements | 2,506.1 | 131.7 | 19.03× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,500.0 | 700.0 | 19.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 55,275.0 | 2,850.0 | 19.39× faster |
| unique: return counts | 8 elements | 10,590.0 | 540.0 | 19.61× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 53,350.0 | 2,700.0 | 19.76× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,000.0 | 700.0 | 20.00× faster |
| sum method: out | 512 × 4 × 3, float64 | 54,045.0 | 2,690.0 | 20.09× faster |
| Output reuse: std | 8 × 3, float64 | 11,520.0 | 570.0 | 20.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,250.0 | 700.0 | 20.36× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,250.0 | 600.0 | 20.42× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,495.0 | 220.0 | 20.43× faster |
| roll | 3 elements | 7,716.5 | 374.5 | 20.60× faster |
| 3D vector normalization | pre-existing rows | 2,565.8 | 124.3 | 20.64× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,450.0 | 600.0 | 20.75× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,600.0 | 700.0 | 20.86× faster |
| 2D vector normalization | pre-existing rows | 2,596.2 | 123.1 | 21.09× faster |
| unique with inverse indices | 8 elements, int64, reversed | 12,700.0 | 600.0 | 21.17× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,820.0 | 270.0 | 21.56× faster |
| unique: return index, return counts, return inverse | 8 elements | 19,325.0 | 890.0 | 21.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 15,400.0 | 700.0 | 22.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 79,825.0 | 3,620.0 | 22.05× faster |
| linspace | 3 elements | 5,521.9 | 248.5 | 22.22× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 74,200.0 | 3,260.0 | 22.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 11,600.0 | 500.0 | 23.20× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 56,355.0 | 2,410.0 | 23.38× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 80,220.0 | 3,410.0 | 23.52× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,250.0 | 600.0 | 23.75× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,300.0 | 600.0 | 23.83× faster |
| Arguments: unique equal nan | 8 elements | 10,390.0 | 430.0 | 24.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,250.0 | 500.0 | 24.50× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,280.0 | 460.0 | 24.52× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,340.0 | 460.0 | 24.65× faster |
| Arguments: unique options | 8 elements | 19,680.0 | 780.0 | 25.23× faster |
| Arguments: var correction | 8 × 3, float64 | 10,655.0 | 420.0 | 25.37× faster |
| Array protocol: contains | 3 int64 elements | 1,747.3 | 68.5 | 25.51× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,950.0 | 500.0 | 25.90× faster |
| Arguments: std correction | 8 × 3, float64 | 11,070.0 | 410.0 | 27.00× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,350.0 | 395.0 | 28.73× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,070.0 | 420.0 | 28.74× faster |
| unique | 3 elements | 7,900.0 | 265.5 | 29.76× faster |
| std | 3 elements | 10,748.5 | 297.0 | 36.19× faster |
| isclose | 3 elements | 15,871.0 | 423.0 | 37.52× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,790.0 | 960.0 | 46.66× faster |
| unique: axis=0, return index | 8 × 2 | 33,685.0 | 640.0 | 52.63× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 50,665.0 | 890.0 | 56.93× faster |
| unique: axis=0, return counts | 8 × 2 | 39,720.0 | 630.0 | 63.05× faster |
| allclose | 3 elements | 17,520.0 | 258.5 | 67.78× faster |
| cross | 3 elements | 18,638.0 | 140.3 | 132.84× faster |
| 3D vector cross product | pre-existing rows | 18,224.0 | 134.6 | 135.39× faster |
| Array protocol: repr | 3 int64 elements | 21,571.0 | 101.6 | 212.31× faster |
| coplanar | 4 points | 23,274.5 | 67.5 | 344.81× faster |
| coplanar | 1,024 points | 1,492,150.5 | 2,072.0 | 720.15× faster |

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
