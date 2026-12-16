# nvarray full benchmark (amd64, windows)

**2026-12-16 04:29 Mountain Standard Time** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **3.27× faster** · Average nvarray vs NumPy: **5.35× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 3 elements | 91.5 | 95.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 93.5 | 97.0 | 1.04× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 5,700.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 92.5 | 95.5 | 1.03× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.3 | 54.8 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 93.0 | 94.5 | 1.02× slower |
| Array protocol: len | 1,024 int64 elements | 54.4 | 54.1 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 233.2 | 231.8 | 1.01× faster |
| Output reuse: log1p | 512 × 3, float64 | 9,780.0 | 9,515.0 | 1.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,720.0 | 7,500.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 99.4 | 95.2 | 1.04× faster |
| Output reuse: expm1 | 512 × 3, float64 | 8,750.0 | 8,350.0 | 1.05× faster |
| Output reuse: power | 512 × 3, float64 | 26,225.0 | 24,830.0 | 1.06× faster |
| Output reuse: arcsin | 512 × 3, float64 | 9,545.0 | 9,020.0 | 1.06× faster |
| Output reuse: log2 | 512 × 3, float64 | 13,020.0 | 12,170.0 | 1.07× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 26,605.0 | 24,580.0 | 1.08× faster |
| Array method: tolist | 3 elements | 133.4 | 122.9 | 1.09× faster |
| Output reuse: exp | 512 × 3, float64 | 7,510.0 | 6,890.0 | 1.09× faster |
| Output reuse: sinh | 512 × 3, float64 | 11,995.0 | 11,000.0 | 1.09× faster |
| Output reuse: log | 512 × 3, float64 | 7,670.0 | 7,010.0 | 1.09× faster |
| exp | 1,024 elements | 5,363.5 | 4,894.5 | 1.10× faster |
| log1p | 1,024 elements | 7,673.0 | 6,967.0 | 1.10× faster |
| expm1 | 1,024 elements | 6,440.5 | 5,837.0 | 1.10× faster |
| log10 | 1,024 elements | 5,910.5 | 5,346.0 | 1.11× faster |
| sinh | 1,024 elements | 8,794.0 | 7,912.5 | 1.11× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 19,300.0 | 17,295.0 | 1.12× faster |
| arcsinh | 1,024 elements | 18,802.5 | 16,840.5 | 1.12× faster |
| Output reuse: arccos | 512 × 3, float64 | 9,030.0 | 8,070.0 | 1.12× faster |
| log | 1,024 elements | 5,685.0 | 5,029.5 | 1.13× faster |
| sin out | 512 elements | 3,010.0 | 2,650.0 | 1.14× faster |
| Array method: tolist | 1,024 elements | 16,912.0 | 14,679.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 338.2 | 293.2 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: arctan | 512 × 3, float64 | 7,870.0 | 6,805.0 | 1.16× faster |
| arcsin | 1,024 elements | 7,033.5 | 5,981.0 | 1.18× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 68,964.0 | 58,367.0 | 1.18× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 2,755.5 | 2,323.9 | 1.19× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 55,513.5 | 46,318.0 | 1.20× faster |
| Output reuse: tan | 512 × 3, float64 | 6,560.0 | 5,460.0 | 1.20× faster |
| Output reuse: cos | 512 × 3, float64 | 4,425.0 | 3,680.0 | 1.20× faster |
| log2 | 1,024 elements | 9,979.0 | 8,219.0 | 1.21× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 2,200.0 | 1,800.0 | 1.22× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| arctan | 1,024 elements | 6,019.0 | 4,909.5 | 1.23× faster |
| Array method: reshape | 1,024 elements | 210.9 | 171.6 | 1.23× faster |
| Arguments: array copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: transpose | 1,024 elements | 248.5 | 200.5 | 1.24× faster |
| Output reuse: sqrt | 512 × 3, float64 | 1,520.0 | 1,220.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 1,250.0 | 1,000.0 | 1.25× faster |
| Array method: transpose | 3 elements | 255.0 | 203.5 | 1.25× faster |
| Output reuse: trunc | 512 × 3, float64 | 840.0 | 660.0 | 1.27× faster |
| vector norm: ord=3, axis=0 | 512 elements | 14,095.0 | 11,070.0 | 1.27× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 104,254.5 | 81,549.0 | 1.28× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 14,220.0 | 11,060.0 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,300.0 | 1,000.0 | 1.30× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 89,177.0 | 67,127.5 | 1.33× faster |
| fmax | 1,024 elements | 874.5 | 656.0 | 1.33× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 120.0 | 1.33× faster |
| Output reuse: sin | 512 × 3, float64 | 4,890.0 | 3,590.0 | 1.36× faster |
| sign | 1,024 elements | 1,581.0 | 1,155.7 | 1.37× faster |
| fmin | 1,024 elements | 906.0 | 659.5 | 1.37× faster |
| Array method: reshape | 3 elements | 212.1 | 154.3 | 1.37× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,600.0 | 2,600.0 | 1.38× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 790.0 | 570.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 2,500.0 | 1,800.0 | 1.39× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 2,500.0 | 1,800.0 | 1.39× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 3,331.9 | 2,391.7 | 1.39× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 2,800.0 | 2,000.0 | 1.40× faster |
| frombuffer.writable | 1,024 elements | 257.5 | 182.5 | 1.41× faster |
| minimum | 1,024 elements | 774.3 | 546.5 | 1.42× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 2,600.0 | 1.42× faster |
| fmin.different | 1,024 elements | 866.0 | 608.0 | 1.42× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 2,300.0 | 1,600.0 | 1.44× faster |
| logical not | 1,024 elements | 1,207.7 | 834.0 | 1.45× faster |
| Output reuse: floor | 512 × 3, float64 | 830.0 | 570.0 | 1.46× faster |
| divide | 1,024 elements | 1,041.4 | 714.1 | 1.46× faster |
| iterable | 3 elements | 127.0 | 87.0 | 1.46× faster |
| maximum | 1,024 elements | 929.7 | 634.3 | 1.47× faster |
| iterable | 1,024 elements | 128.5 | 87.5 | 1.47× faster |
| pow | 3 elements | 506.2 | 343.8 | 1.47× faster |
| vector norm: ord=1, axis=0 | 512 elements | 2,405.0 | 1,630.0 | 1.48× faster |
| add | 3 elements | 424.3 | 287.3 | 1.48× faster |
| Output reuse: signbit | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| trunc | 1,024 elements | 794.0 | 532.0 | 1.49× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 3,000.0 | 1.50× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 3,900.0 | 2,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 3,750.0 | 2,500.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 7,300.0 | 4,850.0 | 1.51× faster |
| sqrt | 1,024 elements | 1,305.7 | 867.0 | 1.51× faster |
| float64 | scalar 3 | 139.5 | 92.5 | 1.51× faster |
| Array method: tolist.rows | 3 × 3 float64 | 268.0 | 177.5 | 1.51× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 194.5 | 128.5 | 1.51× faster |
| Arguments: round decimals | 512 × 3, float64 | 4,320.0 | 2,850.0 | 1.52× faster |
| multiply | 3 elements | 473.6 | 312.2 | 1.52× faster |
| vector norm: ord=2, axis=0 | 512 elements | 2,870.0 | 1,890.0 | 1.52× faster |
| linspace: array endpoints, axis=1 | 512 samples | 27,375.0 | 17,940.0 | 1.53× faster |
| Output reuse: ceil | 512 × 3, float64 | 810.0 | 530.0 | 1.53× faster |
| Arguments: tobytes order | 512 × 3, float64 | 1,270.0 | 830.0 | 1.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,600.0 | 3,000.0 | 1.53× faster |
| Output reuse: log | 8 × 3, float64 | 500.0 | 325.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 3,150.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 3,000.0 | 1.57× faster |
| mod | 3 elements | 437.1 | 279.0 | 1.57× faster |
| power | 1,024 elements | 17,334.0 | 11,035.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| integer minimum | 1,024 elements, int64 | 814.3 | 515.8 | 1.58× faster |
| Output reuse: sinh | 8 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| integer maximum | 1,024 elements, int64 | 823.5 | 517.1 | 1.59× faster |
| Arguments: bincount weights | 512 elements | 1,230.0 | 770.0 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,600.0 | 1,000.0 | 1.60× faster |
| Array method: ravel | 3 elements | 145.8 | 91.1 | 1.60× faster |
| Array method: ravel | 1,024 elements | 145.9 | 91.0 | 1.60× faster |
| float64 | scalar 1,024 | 148.5 | 92.5 | 1.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 30,610.0 | 19,060.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| atleast 1d | 1,024 elements | 300.5 | 185.5 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,550.0 | 2,800.0 | 1.62× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,200.0 | 3,200.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 5,200.0 | 3,200.0 | 1.62× faster |
| Output reuse: expm1 | 8 × 3, float64 | 520.0 | 320.0 | 1.62× faster |
| atleast 1d | 3 elements | 301.5 | 185.5 | 1.63× faster |
| remainder | 3 elements | 488.3 | 300.1 | 1.63× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| Output reuse: arcsin | 8 × 3, float64 | 540.0 | 330.0 | 1.64× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 4,100.0 | 2,500.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 545.0 | 330.0 | 1.65× faster |
| sqrt out | 512 elements | 830.0 | 500.0 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 2,100.0 | 1.67× faster |
| in-place floor divide | 1,024 elements | 2,500.0 | 1,500.0 | 1.67× faster |
| Output reuse: arctan | 8 × 3, float64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 1,450.0 | 870.0 | 1.67× faster |
| subtract | 3 elements | 417.8 | 250.4 | 1.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,220.0 | 730.0 | 1.67× faster |
| logical xor | 1,024 elements | 2,680.5 | 1,600.8 | 1.67× faster |
| not equal | 3 elements | 463.5 | 276.3 | 1.68× faster |
| zeros | 3 elements | 182.4 | 108.7 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Arguments: empty like shape | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 5,550.0 | 3,300.0 | 1.68× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 1,500.0 | 890.0 | 1.69× faster |
| Arguments: empty like shape | 512 × 3, float64 | 440.0 | 260.0 | 1.69× faster |
| power | 3 elements | 518.8 | 306.3 | 1.69× faster |
| isnan | 1,024 elements | 774.0 | 456.0 | 1.70× faster |
| floor | 1,024 elements | 751.8 | 442.5 | 1.70× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,700.0 | 1,000.0 | 1.70× faster |
| Arguments: transpose axes | 512 × 3, float64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: square | 512 × 3, float64 | 800.0 | 470.0 | 1.70× faster |
| nvarray | 3 elements | 183.7 | 107.8 | 1.70× faster |
| true divide | 1,024 elements | 1,160.8 | 680.8 | 1.71× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,800.0 | 3,400.0 | 1.71× faster |
| frombuffer.writable | 3 elements | 260.5 | 152.5 | 1.71× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 3,100.0 | 1.71× faster |
| Output reuse: divmod | 8 × 3, float64 | 1,630.0 | 950.0 | 1.72× faster |
| Output reuse: clip | 512 × 3, float64 | 2,750.0 | 1,600.0 | 1.72× faster |
| true divide | 3 elements | 435.5 | 253.3 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 1,098.1 | 637.1 | 1.72× faster |
| ceil | 1,024 elements | 759.5 | 440.4 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,700.0 | 3,300.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 1,111.0 | 642.5 | 1.73× faster |
| Array protocol: unpickle | 1,024 int64 elements | 4,338.2 | 2,508.1 | 1.73× faster |
| isfinite | 1,024 elements | 673.0 | 388.0 | 1.73× faster |
| round.decimals | 1,024 elements | 4,126.5 | 2,379.0 | 1.73× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| trunc | 3 elements | 412.0 | 237.0 | 1.74× faster |
| Output reuse: round | 512 × 3, float64 | 1,530.0 | 880.0 | 1.74× faster |
| divide | 3 elements | 411.5 | 236.6 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,600.0 | 3,200.0 | 1.75× faster |
| where(condition): 1d | 8 elements | 420.0 | 240.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| empty | 3 elements | 181.4 | 103.5 | 1.75× faster |
| Output reuse: negative | 512 × 3, float64 | 720.0 | 410.0 | 1.76× faster |
| Output reuse: log10 | 8 × 3, float64 | 510.0 | 290.0 | 1.76× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 4,050.0 | 2,300.0 | 1.76× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 23,450.0 | 13,300.0 | 1.76× faster |
| flip | 1,024 elements | 496.5 | 281.5 | 1.76× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 24,350.0 | 13,800.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 6,000.0 | 3,400.0 | 1.76× faster |
| Output reuse: exp | 8 × 3, float64 | 495.0 | 280.0 | 1.77× faster |
| logical or | 1,024 elements | 1,484.0 | 837.3 | 1.77× faster |
| around.decimals | 1,024 elements | 4,200.0 | 2,368.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,250.0 | 13,100.0 | 1.77× faster |
| subtract | 1,024 elements | 766.7 | 431.3 | 1.78× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,650.0 | 13,300.0 | 1.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,700.0 | 3,200.0 | 1.78× faster |
| Output reuse: degrees | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 23,750.0 | 13,300.0 | 1.79× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 27,295.0 | 15,270.0 | 1.79× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 6,100.0 | 3,400.0 | 1.79× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 22,700.0 | 12,650.0 | 1.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 27,445.0 | 15,290.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,850.0 | 2,700.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 9,900.0 | 5,500.0 | 1.80× faster |
| flip | 3 elements | 521.0 | 289.0 | 1.80× faster |
| 3D vector addition | pre-existing rows | 472.1 | 261.3 | 1.81× faster |
| 2D vector addition | pre-existing rows | 466.7 | 258.3 | 1.81× faster |
| fmin | 3 elements | 478.0 | 264.5 | 1.81× faster |
| Arguments: stack axis | 512 × 3, float64 | 6,525.0 | 3,610.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 1,050.0 | 580.0 | 1.81× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 28,300.0 | 15,630.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 4,900.0 | 2,700.0 | 1.81× faster |
| floor divide | 3 elements | 463.8 | 255.1 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 5,650.0 | 3,100.0 | 1.82× faster |
| zeros | 1,024 elements | 324.9 | 177.9 | 1.83× faster |
| integer divide | 1,024 elements, int64 | 2,556.0 | 1,397.9 | 1.83× faster |
| integer true divide | 1,024 elements, int64 | 2,589.3 | 1,414.9 | 1.83× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 9,900.0 | 5,400.0 | 1.83× faster |
| square | 3 elements | 401.5 | 219.0 | 1.83× faster |
| negative | 1,024 elements | 721.3 | 392.7 | 1.84× faster |
| empty like | 3 elements | 332.5 | 181.0 | 1.84× faster |
| fabs | 3 elements | 411.0 | 223.5 | 1.84× faster |
| 3D vector component-wise multiplication | pre-existing rows | 470.4 | 254.7 | 1.85× faster |
| Arguments: argsort descending | 512 × 3, float64 | 13,415.0 | 7,260.0 | 1.85× faster |
| linalg.norm | 1,024 elements | 1,570.1 | 848.0 | 1.85× faster |
| Output reuse: floor divide | 8 × 3, float64 | 1,000.0 | 540.0 | 1.85× faster |
| 3D vector subtraction | pre-existing rows | 471.2 | 253.8 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: isnan | 512 × 3, float64 | 670.0 | 360.0 | 1.86× faster |
| 2D vector subtraction | pre-existing rows | 468.1 | 251.4 | 1.86× faster |
| Array protocol: pickle | 1,024 int64 elements | 7,318.6 | 3,930.4 | 1.86× faster |
| ndim | 1,024 elements | 209.5 | 112.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,900.0 | 3,700.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,200.0 | 2,250.0 | 1.87× faster |
| signbit | 1,024 elements | 637.5 | 341.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,800.0 | 3,100.0 | 1.87× faster |
| fmax | 3 elements | 468.5 | 250.0 | 1.87× faster |
| ndim | 3 elements | 209.0 | 111.5 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,500.0 | 800.0 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 471.6 | 251.5 | 1.88× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 23,650.0 | 12,600.0 | 1.88× faster |
| logical and | 1,024 elements | 1,501.0 | 798.1 | 1.88× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,600.0 | 850.0 | 1.88× faster |
| integer operator.absolute | 1,024 elements, int64 | 1,130.5 | 599.9 | 1.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| less equal | 3 elements | 430.2 | 227.7 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 22,300.0 | 11,800.0 | 1.89× faster |
| Output reuse: arccos | 8 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| interp.periodic | 1,024 elements | 51,893.0 | 27,407.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| var | 1,024 elements | 12,201.5 | 6,432.5 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 9,900.0 | 5,200.0 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,800.0 | 12,500.0 | 1.90× faster |
| diagonal | 1 × 3 | 703.0 | 368.0 | 1.91× faster |
| size | 3 elements | 248.5 | 130.0 | 1.91× faster |
| size | 1,024 elements | 248.5 | 130.0 | 1.91× faster |
| Output reuse: isfinite | 512 × 3, float64 | 690.0 | 360.0 | 1.92× faster |
| where(condition): 2d | 8 × 2 | 710.0 | 370.0 | 1.92× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 4,800.0 | 2,500.0 | 1.92× faster |
| isscalar | 3 elements | 647.5 | 337.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 9,800.0 | 5,100.0 | 1.92× faster |
| arctan | 3 elements | 406.5 | 211.5 | 1.92× faster |
| absolute | 1,024 elements | 752.7 | 390.9 | 1.93× faster |
| isscalar | 1,024 elements | 664.5 | 345.0 | 1.93× faster |
| diagonal | 32 × 32 | 710.0 | 368.5 | 1.93× faster |
| integer operator.true divide | 1,024 elements, int64 | 2,760.3 | 1,431.6 | 1.93× faster |
| integer add | 3 elements, int64 | 405.7 | 210.3 | 1.93× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 1,780.0 | 920.0 | 1.93× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| remainder | 1,024 elements | 15,693.0 | 8,088.7 | 1.94× faster |
| Array method: min | 1,024 elements | 911.3 | 469.6 | 1.94× faster |
| Array protocol: unpickle | 3 int64 elements | 3,873.7 | 1,993.1 | 1.94× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| arcsinh | 3 elements | 461.5 | 236.5 | 1.95× faster |
| Arguments: stack dtype | 512 × 3, float64 | 5,250.0 | 2,690.0 | 1.95× faster |
| Output reuse: rint | 512 × 3, float64 | 820.0 | 420.0 | 1.95× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,900.0 | 2,500.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 22,950.0 | 11,700.0 | 1.96× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,900.0 | 3,000.0 | 1.97× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 3,000.0 | 1.97× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 5,900.0 | 3,000.0 | 1.97× faster |
| abs | 1,024 elements | 770.9 | 391.6 | 1.97× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,150.0 | 1,600.0 | 1.97× faster |
| Arguments: sort descending | 512 × 3, float64 | 13,725.0 | 6,965.0 | 1.97× faster |
| Output reuse: tan | 8 × 3, float64 | 495.0 | 250.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 22,900.0 | 11,550.0 | 1.98× faster |
| empty | 1,024 elements | 226.4 | 113.8 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 24,100.0 | 12,100.0 | 1.99× faster |
| not equal | 1,024 elements | 789.5 | 395.9 | 1.99× faster |
| Array method: max | 1,024 elements | 908.3 | 455.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,600.0 | 800.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,850.0 | 2.00× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place power | 1,024 elements | 1,400.0 | 700.0 | 2.00× faster |
| Output reuse: radians | 8 × 3, float64 | 420.0 | 210.0 | 2.00× faster |
| Output reuse: isinf | 512 × 3, float64 | 720.0 | 360.0 | 2.00× faster |
| add | 1,024 elements | 799.5 | 398.7 | 2.01× faster |
| integer multiply | 1,024 elements, int64 | 1,156.6 | 576.6 | 2.01× faster |
| nvarray | 1,024 elements | 322.0 | 160.5 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 23,300.0 | 11,600.0 | 2.01× faster |
| Array method: flatten | 3 elements | 271.1 | 134.9 | 2.01× faster |
| log1p | 3 elements | 413.0 | 204.5 | 2.02× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 29,070.0 | 14,310.0 | 2.03× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,050.0 | 1,500.0 | 2.03× faster |
| var | 3 elements | 9,945.5 | 4,886.5 | 2.04× faster |
| rint | 1,024 elements | 766.0 | 376.0 | 2.04× faster |
| expm1 | 3 elements | 420.5 | 206.0 | 2.04× faster |
| sin out | 8 elements | 430.0 | 210.0 | 2.05× faster |
| sinh | 3 elements | 428.5 | 209.0 | 2.05× faster |
| Output reuse: square | 8 × 3, float64 | 400.0 | 195.0 | 2.05× faster |
| Output reuse: abs | 512 × 3, float64 | 800.0 | 390.0 | 2.05× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| fmin.different | 3 elements | 422.5 | 205.5 | 2.06× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 5,630.0 | 2,730.0 | 2.06× faster |
| left shift | 3 elements | 412.7 | 200.1 | 2.06× faster |
| Output reuse: remainder | 512 × 3, float64 | 22,550.0 | 10,910.0 | 2.07× faster |
| Array method: copy | 3 elements | 270.3 | 130.6 | 2.07× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 441.4 | 213.2 | 2.07× faster |
| normalize | 1,024 elements | 3,282.6 | 1,585.3 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 23,200.0 | 11,200.0 | 2.07× faster |
| right shift | 3 elements | 458.7 | 219.8 | 2.09× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 480.0 | 230.0 | 2.09× faster |
| Output reuse: cos | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| less | 1,024 elements | 696.3 | 333.0 | 2.09× faster |
| exp | 3 elements | 431.0 | 206.0 | 2.09× faster |
| multiply | 1,024 elements | 895.6 | 428.0 | 2.09× faster |
| rint | 3 elements | 410.5 | 196.0 | 2.09× faster |
| pow | 1,024 elements | 19,774.0 | 9,437.9 | 2.10× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 2,600.0 | 2.10× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,350.0 | 2,550.0 | 2.10× faster |
| Output reuse: concatenate | 512 × 3, float64 | 5,340.0 | 2,545.0 | 2.10× faster |
| log2 | 3 elements | 426.0 | 202.5 | 2.10× faster |
| Output reuse: trunc | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| integer multiply | 3 elements, int64 | 425.2 | 201.8 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,900.0 | 1,850.0 | 2.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,700.0 | 2,700.0 | 2.11× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| array | 3 elements | 387.0 | 183.3 | 2.11× faster |
| log10 | 3 elements | 425.5 | 201.5 | 2.11× faster |
| fromiter | 3 elements | 688.5 | 325.5 | 2.12× faster |
| logical xor | 3 elements | 406.0 | 191.5 | 2.12× faster |
| arctan2 | 1,024 elements | 13,868.0 | 6,541.1 | 2.12× faster |
| degrees | 3 elements | 387.6 | 182.8 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 25,900.0 | 12,200.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,650.0 | 3,600.0 | 2.12× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 3,200.0 | 2.12× faster |
| greater equal | 1,024 elements | 726.7 | 341.8 | 2.13× faster |
| isinf | 1,024 elements | 699.5 | 329.0 | 2.13× faster |
| Array protocol: pickle | 3 int64 elements | 5,995.1 | 2,819.6 | 2.13× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 10,000.0 | 4,700.0 | 2.13× faster |
| rad2deg | 3 elements | 387.0 | 181.7 | 2.13× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,600.0 | 9,200.0 | 2.13× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| equal | 1,024 elements | 730.6 | 341.9 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,200.0 | 2,900.0 | 2.14× faster |
| Output reuse: less equal | 512 × 3, float64 | 920.0 | 430.0 | 2.14× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,500.0 | 700.0 | 2.14× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,500.0 | 700.0 | 2.14× faster |
| greater | 1,024 elements | 733.3 | 342.0 | 2.14× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 1,630.0 | 760.0 | 2.14× faster |
| log | 3 elements | 418.5 | 195.0 | 2.15× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 8,800.0 | 4,100.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,650.0 | 1,700.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 2,000.0 | 2.15× faster |
| integer subtract | 3 elements, int64 | 412.1 | 191.4 | 2.15× faster |
| logical or | 3 elements | 410.5 | 190.6 | 2.15× faster |
| radians | 3 elements | 385.9 | 179.0 | 2.16× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 5,400.0 | 2,500.0 | 2.16× faster |
| bitwise and | 3 elements | 419.2 | 194.0 | 2.16× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 600.0 | 2.17× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 10,200.0 | 4,700.0 | 2.17× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,750.0 | 9,100.0 | 2.17× faster |
| deg2rad | 3 elements | 388.1 | 178.8 | 2.17× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,700.0 | 2.18× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 960.0 | 440.0 | 2.18× faster |
| arctan2 | 3 elements | 462.0 | 210.5 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 437.7 | 199.4 | 2.20× faster |
| Arguments: round decimals | 8 × 3, float64 | 2,525.0 | 1,150.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,600.0 | 3,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,500.0 | 2.20× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 550.0 | 250.0 | 2.20× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 6,400.0 | 2,900.0 | 2.21× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 530.0 | 240.0 | 2.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 26,950.0 | 12,200.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 19,000.0 | 8,600.0 | 2.21× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 19,900.0 | 9,000.0 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 463.4 | 209.5 | 2.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,200.0 | 2,800.0 | 2.21× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 9,750.0 | 4,400.0 | 2.22× faster |
| Arguments: fromiter count | 8 Python integers | 820.0 | 370.0 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 7,100.0 | 3,200.0 | 2.22× faster |
| integer operator.multiply | 1,024 elements, int64 | 1,191.2 | 536.8 | 2.22× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 2,700.0 | 2.22× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 4,000.0 | 1,800.0 | 2.22× faster |
| Output reuse: logical not | 8 × 3, float64 | 400.0 | 180.0 | 2.22× faster |
| integer less | 1,024 elements, int64 | 780.7 | 350.7 | 2.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,150.0 | 3,200.0 | 2.23× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: sin | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,600.0 | 2,500.0 | 2.24× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 3,160.0 | 1,410.0 | 2.24× faster |
| integer less equal | 1,024 elements, int64 | 782.2 | 348.6 | 2.24× faster |
| square | 1,024 elements | 792.0 | 352.5 | 2.25× faster |
| integer power | 3 elements, int64 | 406.9 | 181.0 | 2.25× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| atleast 2d | 1,024 elements | 617.5 | 274.0 | 2.25× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 9,700.0 | 4,300.0 | 2.26× faster |
| atleast 2d | 3 elements | 617.0 | 273.5 | 2.26× faster |
| integer greater equal | 1,024 elements, int64 | 787.9 | 348.5 | 2.26× faster |
| integer greater | 1,024 elements, int64 | 781.4 | 345.6 | 2.26× faster |
| cumprod | 1,024 elements | 5,696.9 | 2,517.8 | 2.26× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 19,250.0 | 8,500.0 | 2.26× faster |
| 3D vector component-wise division | pre-existing rows | 468.0 | 206.4 | 2.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,610.0 | 710.0 | 2.27× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 1,520.0 | 670.0 | 2.27× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 27,050.0 | 11,900.0 | 2.27× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 20,250.0 | 8,900.0 | 2.28× faster |
| Output reuse: sign | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,650.0 | 1,600.0 | 2.28× faster |
| integer less | 3 elements, int64 | 411.1 | 180.2 | 2.28× faster |
| greater equal | 3 elements | 443.7 | 194.3 | 2.28× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 27,200.0 | 11,900.0 | 2.29× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 700.0 | 2.29× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 350.0 | 2.29× faster |
| integer mod | 1,024 elements, int64 | 7,854.6 | 3,430.7 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 4,700.0 | 2,050.0 | 2.29× faster |
| bitwise or | 3 elements | 433.1 | 188.8 | 2.29× faster |
| equal | 3 elements | 440.0 | 191.8 | 2.29× faster |
| integer remainder | 1,024 elements, int64 | 7,887.7 | 3,435.9 | 2.30× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 6,200.0 | 2,700.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 1,150.0 | 500.0 | 2.30× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,150.0 | 500.0 | 2.30× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 4,600.0 | 2,000.0 | 2.30× faster |
| isnan | 3 elements | 443.0 | 192.5 | 2.30× faster |
| in-place mod | 1,024 elements | 9,900.0 | 4,300.0 | 2.30× faster |
| integer operator.remainder | 1,024 elements, int64 | 8,250.0 | 3,576.7 | 2.31× faster |
| integer less equal | 3 elements, int64 | 415.6 | 180.1 | 2.31× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 25,850.0 | 11,200.0 | 2.31× faster |
| integer not equal | 3 elements, int64 | 408.6 | 177.0 | 2.31× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 3,700.0 | 1,600.0 | 2.31× faster |
| bitwise xor | 3 elements | 431.0 | 186.3 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 19,900.0 | 8,600.0 | 2.31× faster |
| signbit | 3 elements | 386.5 | 167.0 | 2.31× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 4,400.0 | 1,900.0 | 2.32× faster |
| where(condition): 1d | 512 elements | 1,970.0 | 850.0 | 2.32× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 1,370.0 | 590.0 | 2.32× faster |
| integer pow | 3 elements, int64 | 418.4 | 180.1 | 2.32× faster |
| Output reuse: greater equal | 512 × 3, float64 | 930.0 | 400.0 | 2.33× faster |
| copy | 3 elements | 508.5 | 218.5 | 2.33× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 26,550.0 | 11,400.0 | 2.33× faster |
| floor | 3 elements | 394.3 | 169.2 | 2.33× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,500.0 | 2.33× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 600.0 | 2.33× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 600.0 | 2.33× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| sqrt out | 8 elements | 420.0 | 180.0 | 2.33× faster |
| frombuffer | 3 elements | 275.5 | 118.0 | 2.33× faster |
| less equal | 1,024 elements | 776.4 | 332.4 | 2.34× faster |
| integer greater | 3 elements, int64 | 413.1 | 176.7 | 2.34× faster |
| isfinite | 3 elements | 386.0 | 165.0 | 2.34× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 6,200.0 | 2,650.0 | 2.34× faster |
| integer greater equal | 3 elements, int64 | 414.4 | 177.0 | 2.34× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,900.0 | 2.34× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,750.0 | 1,600.0 | 2.34× faster |
| frombuffer | 1,024 elements | 273.5 | 116.5 | 2.35× faster |
| matmul | 1,024 elements | 1,080.6 | 460.2 | 2.35× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 1,550.0 | 660.0 | 2.35× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 4,700.0 | 2,000.0 | 2.35× faster |
| nanmax | 1,024 elements, finite/NaN | 3,363.0 | 1,430.5 | 2.35× faster |
| floor divide | 1,024 elements | 15,098.0 | 6,418.2 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 27,100.0 | 11,500.0 | 2.36× faster |
| integer remainder | 3 elements, int64 | 434.6 | 184.4 | 2.36× faster |
| integer mod | 3 elements, int64 | 434.1 | 184.1 | 2.36× faster |
| hypot | 3 elements | 429.5 | 182.0 | 2.36× faster |
| integer equal | 3 elements, int64 | 415.4 | 176.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 1,500.0 | 2.37× faster |
| Arguments: astype dtype | 512 × 3, float64 | 1,470.0 | 620.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 800.0 | 2.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 800.0 | 2.38× faster |
| Output reuse: rint | 8 × 3, float64 | 380.0 | 160.0 | 2.38× faster |
| ceil | 3 elements | 398.3 | 167.7 | 2.38× faster |
| integer power | 1,024 elements, int64 | 2,097.7 | 882.3 | 2.38× faster |
| nanmin | 1,024 elements, finite/NaN | 3,415.5 | 1,435.0 | 2.38× faster |
| Output reuse: right shift | 512 × 3, int64 | 1,690.0 | 710.0 | 2.38× faster |
| isinf | 3 elements | 413.0 | 173.5 | 2.38× faster |
| greater | 3 elements | 439.9 | 184.7 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,700.0 | 2.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 1,550.0 | 2.39× faster |
| integer pow | 1,024 elements, int64 | 2,105.5 | 881.4 | 2.39× faster |
| Array method: astype | 1,024 elements | 1,031.3 | 431.2 | 2.39× faster |
| less | 3 elements | 426.9 | 178.4 | 2.39× faster |
| Output reuse: ptp | 512 × 3, float64 | 30,515.0 | 12,715.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 2,400.0 | 1,000.0 | 2.40× faster |
| Output reuse: subtract | 512 × 3, float64 | 1,080.0 | 450.0 | 2.40× faster |
| dot | 1,024 elements | 845.8 | 352.1 | 2.40× faster |
| around.decimals | 3 elements | 2,632.0 | 1,095.5 | 2.40× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 625.0 | 260.0 | 2.40× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,600.0 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 3,850.0 | 1,600.0 | 2.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 27,250.0 | 11,300.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 21,550.0 | 8,900.0 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 459.9 | 189.7 | 2.42× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| logical and | 3 elements | 405.9 | 166.7 | 2.43× faster |
| Output reuse: greater | 512 × 3, float64 | 950.0 | 390.0 | 2.44× faster |
| Output reuse: sqrt | 8 × 3, float64 | 390.0 | 160.0 | 2.44× faster |
| Output reuse: amax | 512 × 3, float64 | 15,225.0 | 6,235.0 | 2.44× faster |
| argmax | 1,024 elements | 1,307.5 | 535.0 | 2.44× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 900.0 | 2.44× faster |
| squeeze | 1 × 16 × 64 | 387.5 | 158.5 | 2.44× faster |
| sin | 3 elements | 390.7 | 159.8 | 2.44× faster |
| bincount | 3 elements | 506.5 | 207.0 | 2.45× faster |
| Output reuse: multiply | 512 × 3, float64 | 1,090.0 | 445.0 | 2.45× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 2,970.0 | 1,210.0 | 2.45× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 650.0 | 2.46× faster |
| reshape | 1,024 elements | 713.5 | 289.5 | 2.46× faster |
| column stack | 1,024 elements | 3,562.5 | 1,444.0 | 2.47× faster |
| Output reuse: abs | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| integer equal | 1,024 elements, int64 | 734.1 | 296.3 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 19,500.0 | 7,850.0 | 2.48× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 1,000.0 | 400.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 8,000.0 | 3,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 800.0 | 2.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,500.0 | 600.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,500.0 | 600.0 | 2.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: positive | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: floor | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| Output reuse: ceil | 8 × 3, float64 | 400.0 | 160.0 | 2.50× faster |
| operator.matmul | 1,024 elements | 1,036.5 | 414.5 | 2.50× faster |
| integer negative | 1,024 elements, int64 | 705.5 | 281.0 | 2.51× faster |
| integer operator.less | 1,024 elements, int64 | 861.2 | 343.0 | 2.51× faster |
| copysign | 3 elements | 451.0 | 179.5 | 2.51× faster |
| integer negative | 3 elements, int64 | 362.1 | 144.0 | 2.51× faster |
| arcsin | 3 elements | 514.5 | 204.5 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 27,300.0 | 10,850.0 | 2.52× faster |
| squared length | 1,024 elements | 886.2 | 350.8 | 2.53× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 21,500.0 | 8,500.0 | 2.53× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,600.0 | 2.53× faster |
| integer operator.power | 1,024 elements, int64 | 2,310.9 | 912.8 | 2.53× faster |
| Output reuse: add | 512 × 3, float64 | 1,140.0 | 450.0 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 6,600.0 | 2,600.0 | 2.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 6,600.0 | 2,600.0 | 2.54× faster |
| transpose | 1 × 3 | 405.5 | 159.5 | 2.54× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 5,010.0 | 1,970.0 | 2.54× faster |
| Array method: astype | 3 elements | 370.9 | 145.6 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 7,400.0 | 2,900.0 | 2.55× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 7,400.0 | 2,900.0 | 2.55× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 3,880.0 | 1,520.0 | 2.55× faster |
| arccos | 3 elements | 403.1 | 157.8 | 2.55× faster |
| integer not equal | 1,024 elements, int64 | 760.0 | 297.4 | 2.56× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,800.0 | 2.56× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 1,100.0 | 430.0 | 2.56× faster |
| maximum | 3 elements | 442.3 | 172.7 | 2.56× faster |
| integer operator.multiply | 3 elements, int64 | 462.3 | 180.5 | 2.56× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,600.0 | 2.56× faster |
| Arguments: astype dtype | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: negative | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Output reuse: isnan | 8 × 3, float64 | 410.0 | 160.0 | 2.56× faster |
| Array method: copy | 1,024 elements | 506.8 | 197.6 | 2.56× faster |
| minimum | 3 elements | 464.0 | 180.9 | 2.56× faster |
| Array method: flatten | 1,024 elements | 507.9 | 197.9 | 2.57× faster |
| Output reuse: concatenate | 8 × 3, float64 | 1,015.0 | 395.0 | 2.57× faster |
| integer divmod | 3 elements, int64 | 1,065.0 | 414.3 | 2.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,800.0 | 700.0 | 2.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,800.0 | 700.0 | 2.57× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,750.0 | 2.57× faster |
| Output reuse: less | 512 × 3, float64 | 900.0 | 350.0 | 2.57× faster |
| round.decimals | 3 elements | 2,775.5 | 1,078.5 | 2.57× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 26,000.0 | 10,100.0 | 2.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 19,850.0 | 7,700.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,900.0 | 1,900.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| tan | 3 elements | 388.2 | 150.5 | 2.58× faster |
| operator.divmod | 3 elements | 1,131.8 | 438.2 | 2.58× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,550.0 | 600.0 | 2.58× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 12,700.0 | 4,900.0 | 2.59× faster |
| Output reuse: amin | 512 × 3, float64 | 15,600.0 | 6,010.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 25,700.0 | 9,900.0 | 2.60× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,300.0 | 500.0 | 2.60× faster |
| count nonzero | 3 elements | 311.0 | 119.5 | 2.60× faster |
| operator.left shift | 3 elements | 464.2 | 178.2 | 2.60× faster |
| cos | 3 elements | 389.5 | 149.5 | 2.61× faster |
| invert | 3 elements | 386.1 | 147.8 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 6,505.0 | 2,490.0 | 2.61× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,650.0 | 10,200.0 | 2.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 899.4 | 344.2 | 2.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 21,450.0 | 8,200.0 | 2.62× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,450.0 | 1,700.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 1,700.0 | 2.62× faster |
| logical not | 3 elements | 394.6 | 150.7 | 2.62× faster |
| operator.right shift | 3 elements | 464.3 | 177.1 | 2.62× faster |
| bitwise not | 3 elements | 389.0 | 148.2 | 2.62× faster |
| Arguments: tobytes order | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| Output reuse: fabs | 8 × 3, float64 | 420.0 | 160.0 | 2.62× faster |
| integer positive | 3 elements, int64 | 388.1 | 147.8 | 2.63× faster |
| Output reuse: sign | 512 × 3, float64 | 1,500.0 | 570.0 | 2.63× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 950.0 | 360.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 26,600.0 | 10,050.0 | 2.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 26,750.0 | 10,100.0 | 2.65× faster |
| bitwise invert | 3 elements | 392.0 | 148.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 20,400.0 | 7,700.0 | 2.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 5,300.0 | 2,000.0 | 2.65× faster |
| integer minimum | 3 elements, int64 | 412.6 | 155.6 | 2.65× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 610.0 | 230.0 | 2.65× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 26,800.0 | 10,100.0 | 2.65× faster |
| integer operator.greater | 1,024 elements, int64 | 899.7 | 338.6 | 2.66× faster |
| positive | 3 elements | 392.6 | 147.7 | 2.66× faster |
| shape | 3 elements | 234.0 | 88.0 | 2.66× faster |
| nonzero | 3 elements | 589.0 | 221.5 | 2.66× faster |
| sign | 3 elements | 400.0 | 150.2 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,600.0 | 2,100.0 | 2.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,600.0 | 600.0 | 2.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 300.0 | 2.67× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 300.0 | 2.67× faster |
| Output reuse: signbit | 8 × 3, float64 | 400.0 | 150.0 | 2.67× faster |
| Output reuse: invert | 8 × 3, int64 | 400.0 | 150.0 | 2.67× faster |
| integer maximum | 3 elements, int64 | 416.9 | 156.2 | 2.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 5,350.0 | 2,000.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 2,500.0 | 2.68× faster |
| shape | 1,024 elements | 234.5 | 87.5 | 2.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 5,100.0 | 1,900.0 | 2.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 914.4 | 340.5 | 2.69× faster |
| Output reuse: equal | 512 × 3, float64 | 940.0 | 350.0 | 2.69× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 1,600.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,600.0 | 2.69× faster |
| Output reuse: round | 8 × 3, float64 | 1,050.0 | 390.0 | 2.69× faster |
| integer operator.subtract | 3 elements, int64 | 486.1 | 180.4 | 2.69× faster |
| integer absolute | 3 elements, int64 | 392.0 | 145.4 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 27,500.0 | 10,200.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,350.0 | 500.0 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 2,000.0 | 2.70× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,350.0 | 500.0 | 2.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 5,400.0 | 2,000.0 | 2.70× faster |
| Output reuse: remainder | 8 × 3, float64 | 1,000.0 | 370.0 | 2.70× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,600.0 | 1,700.0 | 2.71× faster |
| integer operator.negative | 1,024 elements, int64 | 744.0 | 274.9 | 2.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 20,850.0 | 7,700.0 | 2.71× faster |
| result type | 3 elements | 209.9 | 77.5 | 2.71× faster |
| indices | 32 × 32 | 4,268.0 | 1,575.5 | 2.71× faster |
| bitwise not | 1,024 elements | 1,050.1 | 387.4 | 2.71× faster |
| result type | 1,024 elements | 210.0 | 77.4 | 2.71× faster |
| unravel index | 3 elements | 891.5 | 328.5 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: not equal | 512 × 3, float64 | 950.0 | 350.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| reshape | 3 elements | 744.0 | 273.5 | 2.72× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 438.0 | 161.0 | 2.72× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 18,250.0 | 6,700.0 | 2.72× faster |
| Output reuse: vecdot | 8 × 3, float64 | 1,090.0 | 400.0 | 2.72× faster |
| concatenate | 3 elements | 808.5 | 296.5 | 2.73× faster |
| Arguments: bincount weights | 8 elements | 710.0 | 260.0 | 2.73× faster |
| inner | 1,024 elements | 1,154.5 | 422.5 | 2.73× faster |
| Output reuse: isinf | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| Output reuse: isfinite | 8 × 3, float64 | 410.0 | 150.0 | 2.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,400.0 | 2,700.0 | 2.74× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 1,100.0 | 400.0 | 2.75× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,500.0 | 2,000.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,600.0 | 2.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,200.0 | 800.0 | 2.75× faster |
| integer operator.bitwise and | 3 elements, int64 | 473.6 | 172.1 | 2.75× faster |
| integer operator.remainder | 3 elements, int64 | 492.0 | 178.7 | 2.75× faster |
| integer abs | 3 elements, int64 | 391.8 | 141.9 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,700.0 | 1,700.0 | 2.76× faster |
| bitwise invert | 1,024 elements | 1,047.9 | 379.0 | 2.76× faster |
| invert | 1,024 elements | 1,049.5 | 379.1 | 2.77× faster |
| integer operator.power | 3 elements, int64 | 473.6 | 171.0 | 2.77× faster |
| interp.unordered | 1,024 elements | 42,169.5 | 15,204.0 | 2.77× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 17,900.0 | 6,450.0 | 2.78× faster |
| integer operator.bitwise or | 3 elements, int64 | 480.5 | 172.5 | 2.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,400.0 | 500.0 | 2.80× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 500.0 | 2.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,400.0 | 500.0 | 2.80× faster |
| vector norm: ord=0, axis=0 | 512 elements | 4,175.0 | 1,490.0 | 2.80× faster |
| operator.floordiv | 3 elements | 499.7 | 178.3 | 2.80× faster |
| operator.xor | 3 elements | 464.1 | 165.5 | 2.80× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,800.0 | 1,700.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,100.0 | 1,800.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,700.0 | 600.0 | 2.83× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 2,610.0 | 920.0 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 5,400.0 | 1,900.0 | 2.84× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,400.0 | 1,900.0 | 2.84× faster |
| integer operator.less | 3 elements, int64 | 477.2 | 167.7 | 2.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 3,700.0 | 1,300.0 | 2.85× faster |
| Arguments: interp period | 512 elements | 21,545.0 | 7,565.0 | 2.85× faster |
| empty like | 1,024 elements | 496.5 | 174.0 | 2.85× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 2,000.0 | 700.0 | 2.86× faster |
| variable-count repeat | 512 elements, int64, reversed | 16,300.0 | 5,700.0 | 2.86× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,428.5 | 498.1 | 2.87× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 5,450.0 | 1,900.0 | 2.87× faster |
| concatenate | 1,024 elements | 1,361.5 | 474.0 | 2.87× faster |
| integer operator.not equal | 3 elements, int64 | 473.7 | 164.8 | 2.87× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,600.0 | 1,600.0 | 2.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 2,300.0 | 800.0 | 2.88× faster |
| integer operator.greater | 3 elements, int64 | 470.8 | 163.7 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 4,900.0 | 1,700.0 | 2.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 849.3 | 294.4 | 2.88× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,800.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| in-place floor divide | 3 elements | 1,300.0 | 450.0 | 2.89× faster |
| Arguments: clip aliases | 512 × 3, float64 | 3,270.0 | 1,130.0 | 2.89× faster |
| variable-count repeat | 512 elements, int64, contiguous | 15,200.0 | 5,250.0 | 2.90× faster |
| transpose | 16 × 64 | 467.5 | 161.0 | 2.90× faster |
| Arguments: searchsorted right | 512 elements | 1,220.0 | 420.0 | 2.90× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,750.0 | 600.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, contiguous | 15,200.0 | 5,200.0 | 2.92× faster |
| diff | 3 elements | 2,263.5 | 774.0 | 2.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 5,850.0 | 2,000.0 | 2.92× faster |
| variable-count repeat | 512 elements, float64, reversed | 16,100.0 | 5,500.0 | 2.93× faster |
| 2D vector absolute value | pre-existing rows | 399.2 | 136.3 | 2.93× faster |
| integer operator.equal | 3 elements, int64 | 478.3 | 163.3 | 2.93× faster |
| 3D vector absolute value | pre-existing rows | 402.5 | 137.2 | 2.93× faster |
| integer operator.greater equal | 3 elements, int64 | 481.1 | 163.9 | 2.94× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 4,700.0 | 1,600.0 | 2.94× faster |
| random.rand | 1,024 elements | 7,196.5 | 2,447.5 | 2.94× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 1,700.0 | 2.94× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,800.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 1,900.0 | 2.95× faster |
| Output reuse: invert | 512 × 3, int64 | 1,180.0 | 400.0 | 2.95× faster |
| integer operator.invert | 1,024 elements, int64 | 1,113.1 | 376.8 | 2.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 13,300.0 | 4,500.0 | 2.96× faster |
| sqrt | 3 elements | 390.0 | 131.7 | 2.96× faster |
| Array protocol: contains | 1,024 int64 elements | 2,386.5 | 804.4 | 2.97× faster |
| absolute | 3 elements | 406.1 | 136.8 | 2.97× faster |
| integer operator.equal | 1,024 elements, int64 | 859.5 | 289.5 | 2.97× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 7,450.0 | 2,500.0 | 2.98× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,500.0 | 3.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 5,400.0 | 1,800.0 | 3.00× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,500.0 | 500.0 | 3.00× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,500.0 | 500.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 1,400.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 200.0 | 3.00× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 200.0 | 3.00× faster |
| in-place mod | 3 elements | 1,200.0 | 400.0 | 3.00× faster |
| in-place power | 3 elements | 600.0 | 200.0 | 3.00× faster |
| Output reuse: argmin | 8 × 3, float64 | 960.0 | 320.0 | 3.00× faster |
| Output reuse: positive | 512 × 3, float64 | 930.0 | 310.0 | 3.00× faster |
| integer operator.invert | 3 elements, int64 | 418.4 | 139.4 | 3.00× faster |
| abs | 3 elements | 419.7 | 139.7 | 3.00× faster |
| argmin | 1,024 elements | 1,320.5 | 437.5 | 3.02× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 7,550.0 | 2,500.0 | 3.02× faster |
| Output reuse: isneginf | 512 × 3, float64 | 2,420.0 | 800.0 | 3.02× faster |
| Array method: prod | 3 elements | 695.0 | 229.5 | 3.03× faster |
| integer subtract | 1,024 elements, int64 | 1,131.7 | 372.8 | 3.04× faster |
| negative | 3 elements | 406.5 | 133.8 | 3.04× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 6,690.0 | 2,200.0 | 3.04× faster |
| integer operator.less equal | 3 elements, int64 | 499.5 | 163.7 | 3.05× faster |
| where | 1,024 elements | 2,132.6 | 698.7 | 3.05× faster |
| copy | 1,024 elements | 897.5 | 293.5 | 3.06× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,700.0 | 3.06× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 4,900.0 | 1,600.0 | 3.06× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,500.0 | 3.07× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 13,500.0 | 4,400.0 | 3.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 4,300.0 | 1,400.0 | 3.07× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 2,460.0 | 800.0 | 3.08× faster |
| Arguments: clip bounds | 512 × 3, float64 | 3,075.0 | 1,000.0 | 3.08× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 3,700.0 | 1,200.0 | 3.08× faster |
| 2D vector unary plus | pre-existing rows | 414.4 | 134.2 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 550.0 | 3.09× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 450.0 | 3.11× faster |
| squared distance | 1,024 elements | 2,054.3 | 659.0 | 3.12× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,300.0 | 1,700.0 | 3.12× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 5,000.0 | 1,600.0 | 3.12× faster |
| Output reuse: argmax | 8 × 3, float64 | 970.0 | 310.0 | 3.13× faster |
| 3D vector unary plus | pre-existing rows | 419.2 | 133.9 | 3.13× faster |
| integer operator.positive | 3 elements, int64 | 421.6 | 134.3 | 3.14× faster |
| Output reuse: add | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| Output reuse: divide | 8 × 3, float64 | 660.0 | 210.0 | 3.14× faster |
| Output reuse: sum | 512 × 3, float64 | 6,755.0 | 2,145.0 | 3.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 5,050.0 | 1,600.0 | 3.16× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,200.0 | 3.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,750.0 | 1,500.0 | 3.17× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,200.0 | 3.17× faster |
| Output reuse: cumprod | 512 × 3, float64 | 6,950.0 | 2,190.0 | 3.17× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,400.0 | 1,700.0 | 3.18× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,400.0 | 1,700.0 | 3.18× faster |
| integer operator.negative | 3 elements, int64 | 427.0 | 134.4 | 3.18× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,600.0 | 500.0 | 3.20× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,600.0 | 500.0 | 3.20× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 5,800.0 | 1,800.0 | 3.22× faster |
| squeeze | 1 × 3 | 383.5 | 119.0 | 3.22× faster |
| Output reuse: fmin | 8 × 3, float64 | 710.0 | 220.0 | 3.23× faster |
| bitwise xor | 1,024 elements | 1,111.8 | 344.4 | 3.23× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 1,700.0 | 3.24× faster |
| bitwise and | 1,024 elements | 1,154.2 | 356.7 | 3.24× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,300.0 | 400.0 | 3.25× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,200.0 | 1,600.0 | 3.25× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,300.0 | 400.0 | 3.25× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 1,170.0 | 360.0 | 3.25× faster |
| Output reuse: fmax | 8 × 3, float64 | 715.0 | 220.0 | 3.25× faster |
| integer divmod | 1,024 elements, int64 | 8,984.8 | 2,761.1 | 3.25× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 6,200.0 | 1,900.0 | 3.26× faster |
| operator.divmod | 1,024 elements | 9,029.9 | 2,766.4 | 3.26× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,250.0 | 1,300.0 | 3.27× faster |
| sort | 3 elements, non-monotonic | 1,009.0 | 308.5 | 3.27× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 550.0 | 3.27× faster |
| take | 1,024 elements | 4,568.5 | 1,394.5 | 3.28× faster |
| Output reuse: ptp | 8 × 3, float64 | 3,510.0 | 1,070.0 | 3.28× faster |
| Output reuse: left shift | 512 × 3, int64 | 1,510.0 | 460.0 | 3.28× faster |
| frombuffer.offset | 3 elements | 574.5 | 175.0 | 3.28× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 725.0 | 220.0 | 3.30× faster |
| unique: return counts | 512 elements | 14,770.0 | 4,480.0 | 3.30× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 6,600.0 | 2,000.0 | 3.30× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,310.0 | 700.0 | 3.30× faster |
| Output reuse: fmax | 512 × 3, float64 | 1,485.0 | 450.0 | 3.30× faster |
| Arguments: diff order axis | 512 × 3, float64 | 9,970.0 | 3,020.0 | 3.30× faster |
| integer operator.subtract | 1,024 elements, int64 | 1,228.8 | 371.4 | 3.31× faster |
| bitwise or | 1,024 elements | 1,162.6 | 351.0 | 3.31× faster |
| Array method: all | 1,024 elements | 2,540.3 | 763.2 | 3.33× faster |
| bool | scalar 3 | 288.0 | 86.5 | 3.33× faster |
| linspace: dtype=float64 | 512 samples | 7,600.0 | 2,280.0 | 3.33× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 300.0 | 3.33× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 1,000.0 | 300.0 | 3.33× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 750.0 | 225.0 | 3.33× faster |
| arange | 3 elements | 453.3 | 135.9 | 3.34× faster |
| Output reuse: maximum | 512 × 3, float64 | 1,470.0 | 440.0 | 3.34× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,350.0 | 1,300.0 | 3.35× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 670.0 | 200.0 | 3.35× faster |
| bincount | 1,024 elements | 1,603.0 | 478.5 | 3.35× faster |
| Output reuse: isposinf | 512 × 3, float64 | 2,985.0 | 890.0 | 3.35× faster |
| divmod | 1,024 elements | 14,423.5 | 4,296.4 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,700.0 | 1,400.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,700.0 | 1,400.0 | 3.36× faster |
| bool | scalar 1,024 | 290.5 | 86.5 | 3.36× faster |
| Array protocol: reversed | 1,024 int64 elements | 32,750.0 | 9,739.6 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 3,700.0 | 1,100.0 | 3.36× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 1,149.8 | 341.2 | 3.37× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,600.0 | 3.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 675.0 | 200.0 | 3.38× faster |
| array equiv | 3 elements | 1,919.0 | 568.5 | 3.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 1,450.0 | 3.38× faster |
| Output reuse: minimum | 512 × 3, float64 | 1,420.0 | 420.0 | 3.38× faster |
| frombuffer.offset | 1,024 elements | 585.0 | 173.0 | 3.38× faster |
| integer operator.absolute | 3 elements, int64 | 427.2 | 126.3 | 3.38× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,600.0 | 1,950.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 1,650.0 | 3.39× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,700.0 | 500.0 | 3.40× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 500.0 | 3.40× faster |
| count nonzero | 1,024 elements | 1,053.0 | 309.0 | 3.41× faster |
| Output reuse: fmin | 512 × 3, float64 | 1,500.0 | 440.0 | 3.41× faster |
| sum method: out | 8 × 4 × 3, float64 | 2,150.0 | 630.0 | 3.41× faster |
| vecdot | 1,024 elements | 1,007.0 | 295.0 | 3.41× faster |
| Arguments: reshape copy | 8 × 3, float64 | 1,195.0 | 350.0 | 3.41× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: clip | 8 × 3, float64 | 2,060.0 | 600.0 | 3.43× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 6,550.0 | 1,900.0 | 3.45× faster |
| Array method: prod | 1,024 elements | 1,860.0 | 539.5 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 364.0 | 105.5 | 3.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 2,140.0 | 620.0 | 3.45× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,520.0 | 730.0 | 3.45× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 3,800.0 | 1,100.0 | 3.45× faster |
| Array method: min | 3 elements | 682.3 | 197.3 | 3.46× faster |
| isclose | 1,024 elements | 20,163.5 | 5,818.0 | 3.47× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,900.0 | 1,700.0 | 3.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 695.0 | 200.0 | 3.48× faster |
| Output reuse: cumsum | 512 × 3, float64 | 6,930.0 | 1,990.0 | 3.48× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 14,300.0 | 4,100.0 | 3.49× faster |
| Array protocol: iter | 1,024 int64 elements | 32,888.0 | 9,423.4 | 3.49× faster |
| fliplr | 1,024 elements | 438.0 | 125.5 | 3.49× faster |
| Array method: max | 3 elements | 685.3 | 196.3 | 3.49× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 2,970.0 | 850.0 | 3.49× faster |
| operator.xor | 1,024 elements | 1,134.6 | 324.7 | 3.49× faster |
| array equal | 3 elements | 1,548.5 | 443.0 | 3.50× faster |
| fliplr | 3 elements | 442.5 | 126.5 | 3.50× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,750.0 | 500.0 | 3.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,400.0 | 400.0 | 3.50× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,400.0 | 400.0 | 3.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,750.0 | 500.0 | 3.50× faster |
| Arguments: fromiter count | 512 Python integers | 9,115.0 | 2,600.0 | 3.51× faster |
| random.rand | 3 elements | 661.0 | 188.0 | 3.52× faster |
| random.uniform | 1,024 elements | 9,344.5 | 2,657.0 | 3.52× faster |
| fromiter | 1,024 elements | 17,880.5 | 5,079.5 | 3.52× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 15,610.0 | 4,430.0 | 3.52× faster |
| eye | 32 × 32 | 1,657.0 | 469.5 | 3.53× faster |
| integer floor divide | 1,024 elements, int64 | 7,884.0 | 2,230.1 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 13,100.0 | 3,700.0 | 3.54× faster |
| array equal | 1,024 elements | 2,145.5 | 605.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,100.0 | 2,000.0 | 3.55× faster |
| Output reuse: copysign | 8 × 3, float64 | 710.0 | 200.0 | 3.55× faster |
| Arguments: index range | 512 × 3, float64 | 30,155.0 | 8,485.0 | 3.55× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,600.0 | 450.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 1,011.5 | 284.1 | 3.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 14,600.0 | 4,100.0 | 3.56× faster |
| operator.floordiv | 1,024 elements | 7,891.9 | 2,214.1 | 3.56× faster |
| 2D vector negation | pre-existing rows | 426.5 | 119.6 | 3.57× faster |
| linspace: retstep=True | 512 samples | 6,390.0 | 1,790.0 | 3.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 1,400.0 | 3.57× faster |
| column stack | 3 elements | 2,308.0 | 646.0 | 3.57× faster |
| linspace: dtype=bool | 512 samples | 8,755.0 | 2,450.0 | 3.57× faster |
| Output reuse: logical not | 512 × 3, float64 | 1,290.0 | 360.0 | 3.58× faster |
| Array method: sum | 1,024 elements | 958.9 | 267.0 | 3.59× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 13,300.0 | 3,700.0 | 3.59× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,800.0 | 500.0 | 3.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,800.0 | 500.0 | 3.60× faster |
| arange | 1,024 elements | 788.1 | 218.7 | 3.60× faster |
| Array method: any | 3 elements | 1,382.5 | 383.5 | 3.60× faster |
| 3D vector negation | pre-existing rows | 431.7 | 119.6 | 3.61× faster |
| vstack | 1,024 elements | 3,256.0 | 902.0 | 3.61× faster |
| Output reuse: equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| Output reuse: not equal | 8 × 3, float64 | 690.0 | 190.0 | 3.63× faster |
| isneginf | 1,024 elements | 2,364.5 | 650.5 | 3.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 13,100.0 | 3,600.0 | 3.64× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 14,200.0 | 3,900.0 | 3.64× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 1,044.6 | 286.6 | 3.64× faster |
| 2D vector addition | indexed row, tuple as left operand | 1,021.7 | 280.3 | 3.65× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 1,024.5 | 280.5 | 3.65× faster |
| clip | 1,024 elements | 2,738.2 | 749.3 | 3.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,300.0 | 1,450.0 | 3.66× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,300.0 | 3,900.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 1,100.0 | 300.0 | 3.67× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 1,100.0 | 300.0 | 3.67× faster |
| in-place right shift | 1,024 elements | 2,200.0 | 600.0 | 3.67× faster |
| divmod | 3 elements | 1,158.9 | 315.2 | 3.68× faster |
| array equiv | 1,024 elements | 2,664.5 | 720.0 | 3.70× faster |
| cumsum | 1,024 elements | 4,354.0 | 1,176.5 | 3.70× faster |
| ix  | 1,024 elements | 2,138.9 | 577.3 | 3.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 1,700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| diag | 32 elements | 1,710.0 | 459.5 | 3.72× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,830.0 | 490.0 | 3.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 6,350.0 | 1,700.0 | 3.74× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,500.0 | 400.0 | 3.75× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,250.0 | 1,400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,500.0 | 400.0 | 3.75× faster |
| moveaxis | 1 × 3 | 2,481.0 | 661.5 | 3.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 1,260.5 | 335.7 | 3.75× faster |
| linspace: endpoint=False | 512 samples | 5,530.0 | 1,470.0 | 3.76× faster |
| 3D vector addition | indexed row, tuple as left operand | 1,063.0 | 282.3 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,800.0 | 3.78× faster |
| copysign | 1,024 elements | 2,853.0 | 755.0 | 3.78× faster |
| Output reuse: degrees | 512 × 3, float64 | 2,570.0 | 680.0 | 3.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,650.0 | 700.0 | 3.79× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,300.0 | 1,400.0 | 3.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 13,450.0 | 3,550.0 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 1,011.0 | 266.8 | 3.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 15,200.0 | 4,000.0 | 3.80× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 5,700.0 | 1,500.0 | 3.80× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 760.0 | 200.0 | 3.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 1,180.0 | 310.0 | 3.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 3,590.0 | 940.0 | 3.82× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 13,000.0 | 3,400.0 | 3.82× faster |
| ptp | 1,024 elements | 3,099.5 | 810.0 | 3.83× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,840.0 | 480.0 | 3.83× faster |
| Output reuse: less equal | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Output reuse: greater | 8 × 3, float64 | 690.0 | 180.0 | 3.83× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,765.0 | 460.0 | 3.84× faster |
| outer | 1,024 elements | 17,678.5 | 4,607.0 | 3.84× faster |
| integer add | 1,024 elements, int64 | 1,139.2 | 296.8 | 3.84× faster |
| ix  | 3 elements | 2,145.2 | 558.6 | 3.84× faster |
| Arguments: index range | 8 × 3, float64 | 2,420.0 | 630.0 | 3.84× faster |
| Array protocol: iter | 3 int64 elements | 611.7 | 159.2 | 3.84× faster |
| int64 | scalar 3 | 329.0 | 85.5 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 12,700.0 | 3,300.0 | 3.85× faster |
| flatnonzero | 3 elements | 1,189.0 | 308.5 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 11,950.0 | 3,100.0 | 3.85× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,700.0 | 700.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 1,400.0 | 3.86× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| amin | 1,024 elements | 1,543.1 | 399.8 | 3.86× faster |
| trace | 32 × 32 | 1,289.0 | 333.5 | 3.87× faster |
| eye | 2 × 2 | 1,419.0 | 367.0 | 3.87× faster |
| Arguments: take clip | 8 × 3, float64 | 1,160.0 | 300.0 | 3.87× faster |
| int64 | scalar 1,024 | 329.0 | 85.0 | 3.87× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,405.0 | 620.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,700.0 | 3.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 15,550.0 | 4,000.0 | 3.89× faster |
| Output reuse: less | 8 × 3, float64 | 700.0 | 180.0 | 3.89× faster |
| intp | scalar 3 | 332.5 | 85.5 | 3.89× faster |
| cross | 1,024 × 3 | 26,220.5 | 6,738.7 | 3.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 1,036.5 | 266.1 | 3.90× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,950.0 | 500.0 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 12,500.0 | 3,200.0 | 3.91× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 6,250.0 | 1,600.0 | 3.91× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 1,050.2 | 268.7 | 3.91× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,460.0 | 1,140.0 | 3.91× faster |
| allclose | 1,024 elements | 22,383.5 | 5,721.0 | 3.91× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 4,680.0 | 1,195.0 | 3.92× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 4,700.0 | 1,200.0 | 3.92× faster |
| vstack | 3 elements | 2,564.0 | 654.5 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,900.0 | 3,800.0 | 3.92× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 15,100.0 | 3,850.0 | 3.92× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 12,750.0 | 3,250.0 | 3.92× faster |
| moveaxis | 16 × 64 | 2,590.0 | 658.5 | 3.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 5,900.0 | 1,500.0 | 3.93× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 3,720.0 | 945.0 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 13,800.0 | 3,500.0 | 3.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 7,100.0 | 1,800.0 | 3.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 14,200.0 | 3,600.0 | 3.94× faster |
| Output reuse: greater equal | 8 × 3, float64 | 710.0 | 180.0 | 3.94× faster |
| Arguments: stack dtype | 8 × 3, float64 | 2,880.0 | 730.0 | 3.95× faster |
| 3D vector addition | indexed row, tuple as right operand | 1,071.6 | 270.7 | 3.96× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 1,009.3 | 254.7 | 3.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,700.0 | 3,200.0 | 3.97× faster |
| unique: return index | 512 elements | 16,935.0 | 4,255.0 | 3.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 700.0 | 4.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,400.0 | 600.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 6,800.0 | 1,700.0 | 4.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,800.0 | 700.0 | 4.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 13,800.0 | 3,450.0 | 4.00× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 20,400.0 | 5,100.0 | 4.00× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,600.0 | 400.0 | 4.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,800.0 | 700.0 | 4.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 1,000.0 | 250.0 | 4.00× faster |
| amax | 1,024 elements | 1,564.6 | 390.4 | 4.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,650.0 | 5,400.0 | 4.01× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 4,580.0 | 1,140.0 | 4.02× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,570.0 | 390.0 | 4.03× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 868.8 | 215.7 | 4.03× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,850.0 | 1,700.0 | 4.03× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 13,300.0 | 3,300.0 | 4.03× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 1,065.6 | 262.9 | 4.05× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 1,500.0 | 370.0 | 4.05× faster |
| isposinf | 1,024 elements | 2,866.5 | 707.0 | 4.05× faster |
| diag | 3 elements | 1,451.0 | 357.5 | 4.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 6,900.0 | 1,700.0 | 4.06× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 6,100.0 | 1,500.0 | 4.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 5,200.0 | 4.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,200.0 | 5,200.0 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 1,030.4 | 252.6 | 4.08× faster |
| meshgrid | two 32-element vectors | 13,995.0 | 3,429.0 | 4.08× faster |
| positive | 1,024 elements | 869.6 | 213.0 | 4.08× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 1,040.8 | 254.5 | 4.09× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 4,100.0 | 1,000.0 | 4.10× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 780.0 | 190.0 | 4.11× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 1,700.0 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,650.0 | 4.12× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 6,600.0 | 1,600.0 | 4.12× faster |
| take | 3 elements | 1,103.0 | 267.0 | 4.13× faster |
| determinant | 32 × 32 | 10,677.0 | 2,583.1 | 4.13× faster |
| mod | 1,024 elements | 33,085.0 | 7,999.6 | 4.14× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,100.0 | 5,100.0 | 4.14× faster |
| linspace: dtype=int64 | 512 samples | 10,800.0 | 2,610.0 | 4.14× faster |
| stack | 1,024 elements | 3,313.1 | 800.3 | 4.14× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 700.0 | 4.14× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,900.0 | 700.0 | 4.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 14,500.0 | 3,500.0 | 4.14× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,900.0 | 700.0 | 4.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 5,800.0 | 1,400.0 | 4.14× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 1,066.5 | 257.3 | 4.14× faster |
| identity | 2 × 2 | 1,687.0 | 406.0 | 4.16× faster |
| Arguments: stack axis | 8 × 3, float64 | 2,910.0 | 700.0 | 4.16× faster |
| Output reuse: hypot | 8 × 3, float64 | 790.0 | 190.0 | 4.16× faster |
| Output reuse: left shift | 8 × 3, int64 | 790.0 | 190.0 | 4.16× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 1,088.0 | 261.6 | 4.16× faster |
| integer operator.add | 1,024 elements, int64 | 1,223.6 | 293.7 | 4.17× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,200.0 | 4.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 600.0 | 4.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 14,600.0 | 3,500.0 | 4.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 1,700.0 | 4.18× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 3,760.0 | 900.0 | 4.18× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 23,900.0 | 5,700.0 | 4.19× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.0 | 700.0 | 4.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 14,750.0 | 3,500.0 | 4.21× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,350.0 | 320.0 | 4.22× faster |
| broadcast arrays | 3 elements | 1,500.5 | 355.5 | 4.22× faster |
| Arguments: searchsorted right | 8 elements | 1,140.0 | 270.0 | 4.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 14,800.0 | 3,500.0 | 4.23× faster |
| Output reuse: cumsum | 8 × 3, float64 | 2,115.0 | 500.0 | 4.23× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 4,780.0 | 1,130.0 | 4.23× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 1,057.0 | 249.8 | 4.23× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,700.0 | 400.0 | 4.25× faster |
| trace | 1 × 3 | 1,286.5 | 302.5 | 4.25× faster |
| ravel multi index | 3 elements | 1,141.5 | 268.0 | 4.26× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,790.0 | 420.0 | 4.26× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 3,370.0 | 790.0 | 4.27× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 750.0 | 4.27× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 2,390.0 | 560.0 | 4.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 12,600.0 | 2,950.0 | 4.27× faster |
| rollaxis | 1 × 3 | 821.0 | 192.0 | 4.28× faster |
| broadcast arrays | 1,024 elements | 1,487.5 | 347.5 | 4.28× faster |
| identity | 32 × 32 | 2,204.5 | 515.0 | 4.28× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,370.0 | 320.0 | 4.28× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector addition | existing row, tuple as right operand | 774.7 | 180.3 | 4.30× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,290.0 | 300.0 | 4.30× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,800.0 | 650.0 | 4.31× faster |
| linalg.det | 32 × 32 | 10,997.0 | 2,552.8 | 4.31× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 21,550.0 | 5,000.0 | 4.31× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 13,815.0 | 3,205.0 | 4.31× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,750.0 | 1,100.0 | 4.32× faster |
| 2D vector subtraction | existing row, tuple as right operand | 786.3 | 182.0 | 4.32× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,600.0 | 600.0 | 4.33× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 2,600.0 | 600.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,300.0 | 300.0 | 4.33× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 780.0 | 180.0 | 4.33× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 780.0 | 180.0 | 4.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 12,600.0 | 2,900.0 | 4.34× faster |
| integer positive | 1,024 elements, int64 | 936.8 | 215.4 | 4.35× faster |
| 2D vector subtraction | existing row, tuple as left operand | 783.9 | 180.1 | 4.35× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,050.0 | 700.0 | 4.36× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 780.4 | 179.1 | 4.36× faster |
| Output reuse: right shift | 8 × 3, int64 | 790.0 | 180.0 | 4.39× faster |
| diff | 1,024 elements | 2,941.0 | 668.0 | 4.40× faster |
| degrees | 1,024 elements | 2,043.8 | 463.9 | 4.41× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 781.4 | 177.2 | 4.41× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,650.0 | 600.0 | 4.42× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 600.0 | 4.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 2,575.0 | 580.0 | 4.44× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 2,000.0 | 450.0 | 4.44× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 814.9 | 183.1 | 4.45× faster |
| 3D vector subtraction | existing row, tuple as right operand | 823.0 | 184.8 | 4.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,900.0 | 1,100.0 | 4.45× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 2,200.0 | 4.45× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 775.3 | 173.8 | 4.46× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,900.0 | 650.0 | 4.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 6,700.0 | 1,500.0 | 4.47× faster |
| around | 1,024 elements | 1,659.5 | 371.5 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 7,600.0 | 1,700.0 | 4.47× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 2,100.0 | 4.48× faster |
| Output reuse: cumprod | 8 × 3, float64 | 2,060.0 | 460.0 | 4.48× faster |
| 3D vector addition | existing row, tuple as right operand | 828.4 | 184.5 | 4.49× faster |
| 2D vector addition | existing row, tuple as left operand | 792.5 | 176.5 | 4.49× faster |
| integer divide | 3 elements, int64 | 947.7 | 210.8 | 4.50× faster |
| 3D vector addition | existing row, tuple as left operand | 813.2 | 180.8 | 4.50× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,400.0 | 4.50× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,700.0 | 600.0 | 4.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,150.0 | 700.0 | 4.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,700.0 | 600.0 | 4.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,700.0 | 600.0 | 4.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,350.0 | 300.0 | 4.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 800.0 | 4.50× faster |
| in-place bitwise and | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| in-place bitwise or | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| in-place bitwise xor | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| in-place left shift | 1,024 elements | 1,800.0 | 400.0 | 4.50× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 1,440.0 | 320.0 | 4.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 1,620.0 | 360.0 | 4.50× faster |
| Arguments: take wrap | 512 × 3, float64 | 6,450.0 | 1,430.0 | 4.51× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 21,200.0 | 4,700.0 | 4.51× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,760.0 | 390.0 | 4.51× faster |
| rad2deg | 1,024 elements | 2,072.5 | 458.9 | 4.52× faster |
| broadcast shapes | 3 elements | 1,349.0 | 298.5 | 4.52× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 816.7 | 180.5 | 4.52× faster |
| distance | 1,024 elements | 3,125.9 | 690.7 | 4.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 5,000.0 | 1,100.0 | 4.55× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,200.0 | 4.55× faster |
| integer true divide | 3 elements, int64 | 960.0 | 210.9 | 4.55× faster |
| 3D vector subtraction | existing row, tuple as left operand | 820.9 | 180.3 | 4.55× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 21,400.0 | 4,700.0 | 4.55× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 810.8 | 177.4 | 4.57× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 1,400.0 | 4.57× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 700.0 | 4.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 3,200.0 | 700.0 | 4.57× faster |
| full like | 3 elements | 1,170.5 | 255.0 | 4.59× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 1,700.0 | 370.0 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 6,900.0 | 1,500.0 | 4.60× faster |
| rollaxis | 16 × 64 | 817.0 | 177.5 | 4.60× faster |
| vecdot | 3 elements | 858.0 | 186.0 | 4.61× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,000.0 | 650.0 | 4.62× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 7,350.0 | 1,590.0 | 4.62× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 5,100.0 | 1,100.0 | 4.64× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 9,325.0 | 2,010.0 | 4.64× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,400.0 | 4.64× faster |
| expand dims | 1,024 elements | 1,532.0 | 329.5 | 4.65× faster |
| Arguments: prod dtype | 512 × 3, float64 | 8,140.0 | 1,750.0 | 4.65× faster |
| full | 3 elements | 898.0 | 192.5 | 4.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,600.0 | 1,200.0 | 4.67× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 900.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,800.0 | 600.0 | 4.67× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,800.0 | 600.0 | 4.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,400.0 | 300.0 | 4.67× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 2,380.0 | 510.0 | 4.67× faster |
| matmul | 3 elements | 900.4 | 192.5 | 4.68× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 814.2 | 173.5 | 4.69× faster |
| all | 1,024 elements | 3,226.6 | 686.3 | 4.70× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 797.4 | 169.5 | 4.70× faster |
| Output reuse: stack | 8 × 3, float64 | 2,920.0 | 620.0 | 4.71× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 6,600.0 | 1,400.0 | 4.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 6,600.0 | 1,400.0 | 4.71× faster |
| Arguments: take clip | 512 × 3, float64 | 6,590.0 | 1,395.0 | 4.72× faster |
| expand dims | 3 elements | 1,569.0 | 332.0 | 4.73× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 8,050.0 | 1,700.0 | 4.74× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,850.0 | 600.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,900.0 | 400.0 | 4.75× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,900.0 | 400.0 | 4.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 25,700.0 | 5,400.0 | 4.76× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 650.0 | 4.77× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 10,500.0 | 2,200.0 | 4.77× faster |
| round | 1,024 elements | 1,622.1 | 339.4 | 4.78× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 1,060.0 | 220.0 | 4.82× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,900.0 | 600.0 | 4.83× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 600.0 | 4.83× faster |
| prod | 1,024 elements | 2,573.0 | 531.5 | 4.84× faster |
| Arguments: full like shape | 8 × 3, float64 | 1,550.0 | 320.0 | 4.84× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,300.0 | 1,300.0 | 4.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,400.0 | 700.0 | 4.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 700.0 | 4.86× faster |
| interp.unordered | 3 elements | 983.0 | 202.0 | 4.87× faster |
| Output reuse: mean | 512 × 3, float64 | 10,420.0 | 2,135.0 | 4.88× faster |
| integer operator.positive | 1,024 elements, int64 | 981.0 | 200.5 | 4.89× faster |
| broadcast shapes | 1,024 elements | 1,385.0 | 282.0 | 4.91× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 600.0 | 4.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,950.0 | 600.0 | 4.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 5,900.0 | 1,200.0 | 4.92× faster |
| interp | 3 elements | 1,064.5 | 216.5 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,400.0 | 1,300.0 | 4.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 650.0 | 4.92× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,400.0 | 4.93× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,230.0 | 655.0 | 4.93× faster |
| nonzero | 1,024 elements | 4,603.5 | 931.0 | 4.94× faster |
| flatnonzero | 1,024 elements | 5,064.0 | 1,022.5 | 4.95× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 9,860.0 | 1,990.0 | 4.95× faster |
| broadcast to | 3 elements | 2,418.0 | 488.0 | 4.95× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,200.0 | 1,250.0 | 4.96× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,700.0 | 1,350.0 | 4.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 3,525.0 | 710.0 | 4.96× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,540.0 | 310.0 | 4.97× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 9,815.0 | 1,970.0 | 4.98× faster |
| Output reuse: std | 512 × 3, float64 | 29,000.0 | 5,805.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,500.0 | 500.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 1,300.0 | 5.00× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,500.0 | 900.0 | 5.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,000.0 | 600.0 | 5.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 22,000.0 | 4,400.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 3,500.0 | 700.0 | 5.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 2,050.0 | 410.0 | 5.00× faster |
| where | 3 elements | 913.3 | 181.8 | 5.02× faster |
| searchsorted | 1,024 elements | 15,840.5 | 3,147.5 | 5.03× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,050.0 | 1,200.0 | 5.04× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 7,590.0 | 1,505.0 | 5.04× faster |
| full | 1,024 elements | 1,217.0 | 240.5 | 5.06× faster |
| Output reuse: var | 512 × 3, float64 | 28,205.0 | 5,570.0 | 5.06× faster |
| intp | scalar 1,024 | 425.5 | 84.0 | 5.07× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,400.0 | 5.07× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 14,200.0 | 2,800.0 | 5.07× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 9,400.0 | 1,850.0 | 5.08× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 9,150.0 | 1,800.0 | 5.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 600.0 | 5.08× faster |
| full like | 1,024 elements | 1,520.0 | 299.0 | 5.08× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 2,550.0 | 500.0 | 5.10× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,500.0 | 4,400.0 | 5.11× faster |
| stack | 3 elements | 2,575.5 | 503.0 | 5.12× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,150.0 | 1,200.0 | 5.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: var correction | 512 × 3, float64 | 29,020.0 | 5,620.0 | 5.16× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,600.0 | 500.0 | 5.20× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 7,800.0 | 1,500.0 | 5.20× faster |
| broadcast to | 1,024 elements | 2,484.5 | 476.5 | 5.21× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,300.0 | 1,200.0 | 5.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,200.0 | 800.0 | 5.25× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: radians | 512 × 3, float64 | 2,630.0 | 500.0 | 5.26× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 2,300.0 | 5.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 9,500.0 | 1,800.0 | 5.28× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 3,490.0 | 660.0 | 5.29× faster |
| Output reuse: hypot | 512 × 3, float64 | 7,255.0 | 1,370.0 | 5.30× faster |
| Arguments: var ddof | 512 × 3, float64 | 30,000.0 | 5,660.0 | 5.30× faster |
| Array protocol: repr | 1,024 int64 elements | 33,642.0 | 6,324.4 | 5.32× faster |
| Arguments: index memoryview | 512 × 3, float64 | 7,780.0 | 1,460.0 | 5.33× faster |
| integer operator.true divide | 3 elements, int64 | 1,050.6 | 197.1 | 5.33× faster |
| hstack | 1,024 elements | 2,365.1 | 443.5 | 5.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 3,525.0 | 660.0 | 5.34× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 11,190.0 | 2,090.0 | 5.35× faster |
| Arguments: var dtype | 512 × 3, float64 | 29,550.0 | 5,480.0 | 5.39× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,700.0 | 500.0 | 5.40× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 500.0 | 5.40× faster |
| fabs | 1,024 elements | 2,515.5 | 465.0 | 5.41× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 21,650.0 | 4,000.0 | 5.41× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.0 | 600.0 | 5.42× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 3,470.0 | 640.0 | 5.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 900.0 | 5.44× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 14,700.0 | 2,700.0 | 5.44× faster |
| Output reuse: prod | 512 × 3, float64 | 6,250.0 | 1,145.0 | 5.46× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,300.0 | 3,900.0 | 5.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 15,850.0 | 2,900.0 | 5.47× faster |
| Arguments: std ddof | 512 × 3, float64 | 30,975.0 | 5,655.0 | 5.48× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 22,500.0 | 4,100.0 | 5.49× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 9,900.0 | 1,800.0 | 5.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 22,000.0 | 4,000.0 | 5.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 15,400.0 | 2,800.0 | 5.50× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 15,400.0 | 2,800.0 | 5.50× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 1,100.0 | 200.0 | 5.50× faster |
| integer operator.matmul | 3 elements, int64 | 933.4 | 169.6 | 5.50× faster |
| Arguments: std dtype | 512 × 3, float64 | 30,680.0 | 5,570.0 | 5.51× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,410.0 | 800.0 | 5.51× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 4,425.0 | 800.0 | 5.53× faster |
| Array method: mean | 1,024 elements | 2,852.5 | 514.5 | 5.54× faster |
| searchsorted | 3 elements | 1,126.0 | 202.5 | 5.56× faster |
| Arguments: std correction | 512 × 3, float64 | 30,545.0 | 5,490.0 | 5.56× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 21,700.0 | 3,900.0 | 5.56× faster |
| argmin | 3 elements | 1,045.0 | 187.5 | 5.57× faster |
| 2D vector cross product | pre-existing rows | 476.6 | 85.4 | 5.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,800.0 | 500.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 5,600.0 | 1,000.0 | 5.60× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 500.0 | 5.60× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,900.0 | 2,300.0 | 5.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 2,930.0 | 520.0 | 5.63× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 21,700.0 | 3,850.0 | 5.64× faster |
| argmax | 3 elements | 1,057.5 | 187.5 | 5.64× faster |
| Output reuse: nansum | 512 × 3, float64 | 12,065.0 | 2,125.0 | 5.68× faster |
| repeat | 3 elements | 1,123.5 | 197.5 | 5.69× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 4,285.0 | 750.0 | 5.71× faster |
| meshgrid | two 3-element vectors | 12,490.0 | 2,180.0 | 5.73× faster |
| interp | 1,024 elements | 7,892.0 | 1,377.0 | 5.73× faster |
| argsort | 3 elements, non-monotonic | 1,249.0 | 217.5 | 5.74× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 15,800.0 | 2,750.0 | 5.75× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,900.0 | 500.0 | 5.80× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 77,650.0 | 13,345.0 | 5.82× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 2,800.0 | 5.82× faster |
| repeat | 1,024 elements | 6,909.0 | 1,186.5 | 5.82× faster |
| left shift | 1,024 elements | 1,600.3 | 274.5 | 5.83× faster |
| Output reuse: divmod | 512 × 3, float64 | 21,330.0 | 3,640.0 | 5.86× faster |
| Output reuse: copysign | 512 × 3, float64 | 3,595.0 | 610.0 | 5.89× faster |
| Array method: sum | 3 elements | 647.6 | 109.7 | 5.90× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 18,720.0 | 3,170.0 | 5.91× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 2,800.0 | 5.93× faster |
| around | 3 elements | 1,137.0 | 191.5 | 5.94× faster |
| sum | 1,024 elements | 1,760.6 | 296.3 | 5.94× faster |
| Output reuse: nanmin | 512 × 3, float64 | 19,025.0 | 3,190.0 | 5.96× faster |
| hypot | 1,024 elements | 5,350.8 | 893.3 | 5.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 5,400.0 | 900.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 5,400.0 | 900.0 | 6.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 450.0 | 6.00× faster |
| in-place bitwise and | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise or | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place bitwise xor | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place left shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| in-place right shift | 3 elements | 1,200.0 | 200.0 | 6.00× faster |
| array split | 1,024 elements | 7,500.5 | 1,246.0 | 6.02× faster |
| Arguments: unique equal nan | 512 elements | 14,650.0 | 2,425.0 | 6.04× faster |
| Arguments: prod dtype | 8 × 3, float64 | 2,780.0 | 460.0 | 6.04× faster |
| zeros like: dtype=bool | 8 elements | 1,270.0 | 210.0 | 6.05× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,450.0 | 900.0 | 6.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 6,100.0 | 1,000.0 | 6.10× faster |
| Output reuse: stack | 512 × 3, float64 | 8,430.0 | 1,380.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 5,500.0 | 900.0 | 6.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 73,780.0 | 11,970.0 | 6.16× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 25,664.0 | 4,159.0 | 6.17× faster |
| array | 1,024 elements | 34,869.5 | 5,647.8 | 6.17× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 4,525.0 | 730.0 | 6.20× faster |
| Output reuse: nanmax | 512 × 3, float64 | 19,000.0 | 3,060.0 | 6.21× faster |
| random.randint | 1,024 elements | 13,041.0 | 2,099.0 | 6.21× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,600.0 | 900.0 | 6.22× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 900.0 | 6.22× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 5,600.0 | 900.0 | 6.22× faster |
| sort | 1,024 elements, non-monotonic, repeated | 21,285.0 | 3,420.0 | 6.22× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,500.0 | 400.0 | 6.25× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 66,850.0 | 10,600.0 | 6.31× faster |
| ravel multi index | 1,024 elements | 6,262.5 | 991.0 | 6.32× faster |
| zeros like: dtype=bool | 512 elements | 1,330.0 | 210.0 | 6.33× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 18,700.0 | 2,950.0 | 6.34× faster |
| zeros like: dtype=int | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 18,600.0 | 2,900.0 | 6.41× faster |
| zeros like: dtype=float | 8 elements | 1,220.0 | 190.0 | 6.42× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 9,650.0 | 1,500.0 | 6.43× faster |
| right shift | 1,024 elements | 2,163.7 | 334.9 | 6.46× faster |
| Output reuse: amax | 8 × 3, float64 | 2,140.0 | 330.0 | 6.48× faster |
| operator.right shift | 1,024 elements | 2,069.7 | 318.8 | 6.49× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 18,200.0 | 2,800.0 | 6.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 2,600.0 | 400.0 | 6.50× faster |
| deg2rad | 1,024 elements | 2,061.6 | 316.9 | 6.51× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 1,570.0 | 240.0 | 6.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 69,805.0 | 10,660.0 | 6.55× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 20,300.0 | 3,100.0 | 6.55× faster |
| Output reuse: floor divide | 512 × 3, float64 | 23,520.0 | 3,590.0 | 6.55× faster |
| operator.left shift | 1,024 elements | 1,688.3 | 257.6 | 6.55× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 17,700.0 | 2,700.0 | 6.56× faster |
| radians | 1,024 elements | 2,045.3 | 311.9 | 6.56× faster |
| array split | 3 elements | 6,568.0 | 997.5 | 6.58× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 20,500.0 | 3,100.0 | 6.61× faster |
| operator.matmul | 3 elements | 949.5 | 143.5 | 6.62× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 11,250.0 | 1,700.0 | 6.62× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 9,600.0 | 1,450.0 | 6.62× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 2,000.0 | 300.0 | 6.67× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 2,000.0 | 300.0 | 6.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 18,700.0 | 2,800.0 | 6.68× faster |
| split | 1,024 elements | 8,324.5 | 1,241.0 | 6.71× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 6,775.0 | 1,010.0 | 6.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 3,370.0 | 500.0 | 6.74× faster |
| split | 3 elements | 7,358.0 | 1,091.5 | 6.74× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 400.0 | 6.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 800.0 | 6.75× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 400.0 | 6.75× faster |
| Output reuse: amin | 8 × 3, float64 | 2,160.0 | 320.0 | 6.75× faster |
| Arguments: array split axis | 8 × 3, float64 | 6,525.0 | 960.0 | 6.80× faster |
| Array method: mean | 3 elements | 2,424.0 | 356.5 | 6.80× faster |
| Output reuse: argmin | 512 × 3, float64 | 5,860.0 | 860.0 | 6.81× faster |
| argwhere | 1,024 elements | 7,242.4 | 1,061.3 | 6.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 24,650.0 | 3,600.0 | 6.85× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 18,500.0 | 2,700.0 | 6.85× faster |
| Arguments: array split axis | 512 × 3, float64 | 6,690.0 | 975.0 | 6.86× faster |
| Output reuse: vecdot | 512 × 3, float64 | 6,115.0 | 890.0 | 6.87× faster |
| zeros like: dtype=float | 512 elements | 1,450.0 | 210.0 | 6.90× faster |
| Array method: any | 1,024 elements | 2,547.5 | 368.5 | 6.91× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 4,850.0 | 700.0 | 6.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 9,700.0 | 1,400.0 | 6.93× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 9,700.0 | 1,400.0 | 6.93× faster |
| zeros like: dtype=int | 512 elements | 1,460.0 | 210.0 | 6.95× faster |
| ones | 1,024 elements | 1,238.5 | 178.1 | 6.95× faster |
| nansum | 1,024 elements, finite/NaN | 10,194.5 | 1,464.0 | 6.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 4,900.0 | 700.0 | 7.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 400.0 | 7.00× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 3,240.0 | 460.0 | 7.04× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 3,905.0 | 550.0 | 7.10× faster |
| std | 1,024 elements | 12,907.5 | 1,790.0 | 7.21× faster |
| Array method: all | 3 elements | 1,302.8 | 180.6 | 7.21× faster |
| prod | 3 elements | 1,358.0 | 188.0 | 7.22× faster |
| unique: return index, return counts, return inverse | 512 elements | 34,760.0 | 4,775.0 | 7.28× faster |
| zeros like | 1,024 elements | 1,351.0 | 185.5 | 7.28× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 3,280.0 | 450.0 | 7.29× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 4,990.0 | 680.0 | 7.34× faster |
| sin | 1,024 elements | 4,300.1 | 581.3 | 7.40× faster |
| isneginf | 3 elements | 1,357.5 | 183.0 | 7.42× faster |
| inner | 3 elements | 1,029.5 | 138.0 | 7.46× faster |
| cos | 1,024 elements | 4,333.0 | 579.7 | 7.47× faster |
| Arguments: unique options | 512 elements | 34,490.0 | 4,605.0 | 7.49× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 400.0 | 7.50× faster |
| round | 3 elements | 1,097.1 | 146.2 | 7.50× faster |
| Output reuse: argmax | 512 × 3, float64 | 6,160.0 | 820.0 | 7.51× faster |
| Arguments: clip aliases | 8 × 3, float64 | 2,640.0 | 350.0 | 7.54× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 5,000.0 | 660.0 | 7.58× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 6,555.0 | 860.0 | 7.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 27,850.0 | 3,650.0 | 7.63× faster |
| Output reuse: prod | 8 × 3, float64 | 1,910.0 | 250.0 | 7.64× faster |
| Output reuse: logical xor | 512 × 3, float64 | 3,135.0 | 410.0 | 7.65× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 25,300.0 | 3,300.0 | 7.67× faster |
| ones like | 3 elements | 1,427.0 | 185.5 | 7.69× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 26,300.0 | 3,400.0 | 7.74× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 400.0 | 7.75× faster |
| Output reuse: sum | 8 × 3, float64 | 2,030.0 | 260.0 | 7.81× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 25,100.0 | 3,200.0 | 7.84× faster |
| Arguments: sort descending | 8 × 3, float64 | 3,390.0 | 430.0 | 7.88× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 7,650.0 | 960.0 | 7.97× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 26,500.0 | 3,300.0 | 8.03× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,860.0 | 230.0 | 8.09× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 400.0 | 8.10× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 400.0 | 8.12× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 318,195.0 | 39,155.0 | 8.13× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,790.0 | 220.0 | 8.14× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 2,120.0 | 260.0 | 8.15× faster |
| Arguments: diff order axis | 8 × 3, float64 | 4,660.0 | 570.0 | 8.18× faster |
| ones | 3 elements | 945.6 | 115.5 | 8.19× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 4,100.0 | 500.0 | 8.20× faster |
| ones like | 1,024 elements | 1,918.5 | 232.5 | 8.25× faster |
| cumsum | 3 elements | 1,647.0 | 198.5 | 8.30× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,500.0 | 300.0 | 8.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 3,350.0 | 400.0 | 8.38× faster |
| Arguments: clip bounds | 8 × 3, float64 | 2,120.0 | 250.0 | 8.48× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 4,250.0 | 500.0 | 8.50× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 14,500.0 | 1,700.0 | 8.53× faster |
| zeros like | 3 elements | 1,072.1 | 125.5 | 8.54× faster |
| mean | 1,024 elements | 3,366.0 | 394.0 | 8.54× faster |
| indices | 2 × 2 | 2,952.0 | 343.5 | 8.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 5,420.0 | 630.0 | 8.60× faster |
| Arguments: interp period | 8 elements | 11,290.0 | 1,310.0 | 8.62× faster |
| clip | 3 elements | 2,071.6 | 239.7 | 8.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 300.0 | 8.67× faster |
| any | 3 elements | 2,160.5 | 248.5 | 8.69× faster |
| mean method: out | 8 × 4 × 3, float64 | 5,180.0 | 590.0 | 8.78× faster |
| hstack | 3 elements | 1,700.7 | 191.7 | 8.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 4,450.0 | 500.0 | 8.90× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 4,900.0 | 550.0 | 8.91× faster |
| Output reuse: all | 8 × 3, float64 | 2,140.0 | 240.0 | 8.92× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 5,220.0 | 580.0 | 9.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 3,600.0 | 400.0 | 9.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,710.0 | 190.0 | 9.00× faster |
| outer | 3 elements | 2,221.0 | 244.5 | 9.08× faster |
| linspace | 1,024 elements | 6,458.5 | 704.6 | 9.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 14,700.0 | 1,600.0 | 9.19× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 4,600.0 | 500.0 | 9.20× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 56,040.0 | 6,090.0 | 9.20× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,750.0 | 190.0 | 9.21× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 59,005.0 | 6,405.0 | 9.21× faster |
| Output reuse: take | 8 × 3, float64 | 1,850.0 | 200.0 | 9.25× faster |
| random.uniform | 3 elements | 2,143.5 | 231.5 | 9.26× faster |
| Output reuse: any | 8 × 3, float64 | 2,130.0 | 230.0 | 9.26× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,860.0 | 200.0 | 9.30× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 6,440.0 | 690.0 | 9.33× faster |
| dot | 3 elements | 732.0 | 78.2 | 9.36× faster |
| 2D vector dot product | pre-existing rows | 761.4 | 81.3 | 9.37× faster |
| Output reuse: isneginf | 8 × 3, float64 | 1,410.0 | 150.0 | 9.40× faster |
| 3D vector dot product | pre-existing rows | 769.3 | 81.4 | 9.45× faster |
| amax | 3 elements | 1,295.8 | 136.3 | 9.51× faster |
| amin | 3 elements | 1,296.5 | 136.1 | 9.53× faster |
| unique: return index | 8 elements | 6,010.0 | 630.0 | 9.54× faster |
| interp.periodic | 3 elements | 11,864.0 | 1,240.5 | 9.56× faster |
| ptp | 3 elements | 2,478.0 | 258.5 | 9.59× faster |
| Output reuse: take | 512 × 3, float64 | 5,760.0 | 600.0 | 9.60× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 61,595.0 | 6,400.0 | 9.62× faster |
| diagflat | 32 elements | 5,147.5 | 533.5 | 9.65× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 300.0 | 9.67× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 25,300.0 | 2,600.0 | 9.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 4,900.0 | 500.0 | 9.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,215.0 | 6,135.0 | 9.81× faster |
| linspace: dtype=int64 | 8 samples | 7,135.0 | 720.0 | 9.91× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 60,220.0 | 6,060.0 | 9.94× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 25,900.0 | 2,600.0 | 9.96× faster |
| tile | 1,024 elements | 3,663.5 | 367.0 | 9.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 4,000.0 | 400.0 | 10.00× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 59,585.0 | 5,950.0 | 10.01× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 2,145.0 | 210.0 | 10.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,400.0 | 1,700.0 | 10.24× faster |
| mean function: out | 8 × 4 × 3, float64 | 6,450.0 | 630.0 | 10.24× faster |
| Output reuse: logical and | 512 × 3, float64 | 4,540.0 | 440.0 | 10.32× faster |
| sum | 3 elements | 1,394.2 | 133.9 | 10.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 59,830.0 | 5,685.0 | 10.52× faster |
| isposinf | 3 elements | 1,879.0 | 178.5 | 10.53× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 21,145.0 | 2,000.0 | 10.57× faster |
| tan | 1,024 elements | 6,337.8 | 598.5 | 10.59× faster |
| unique: axis=0, return counts | 512 × 2 | 233,520.0 | 21,960.0 | 10.63× faster |
| cumprod | 3 elements | 1,624.9 | 152.0 | 10.69× faster |
| diagflat | 3 elements | 4,692.5 | 438.0 | 10.71× faster |
| vector norm: ord=2, axis=0 | 8 elements | 2,250.0 | 210.0 | 10.71× faster |
| Output reuse: all | 512 × 3, float64 | 9,275.0 | 860.0 | 10.78× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 17,300.0 | 1,600.0 | 10.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 17,400.0 | 1,600.0 | 10.88× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 22,145.0 | 2,030.0 | 10.91× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 17,500.0 | 1,600.0 | 10.94× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 6,475.0 | 590.0 | 10.97× faster |
| arccos | 1,024 elements | 6,676.6 | 608.3 | 10.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 21,510.0 | 1,950.0 | 11.03× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 25,400.0 | 2,300.0 | 11.04× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 18,420.0 | 1,655.0 | 11.13× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 6,685.0 | 600.0 | 11.14× faster |
| linspace: dtype=float64 | 8 samples | 6,760.0 | 600.0 | 11.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 54,200.0 | 4,800.0 | 11.29× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 54,600.0 | 4,800.0 | 11.38× faster |
| unique with inverse indices | 512 elements, float64, reversed | 27,400.0 | 2,400.0 | 11.42× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,770.0 | 155.0 | 11.42× faster |
| unique: axis=0, return index | 512 × 2 | 256,145.0 | 21,990.0 | 11.65× faster |
| vector norm: ord=3, axis=0 | 8 elements | 4,560.0 | 390.0 | 11.69× faster |
| 3D vector squared length | pre-existing rows | 849.9 | 72.6 | 11.71× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 65,195.0 | 5,535.0 | 11.78× faster |
| squared length | 3 elements | 825.0 | 69.9 | 11.80× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 4,650.0 | 390.0 | 11.92× faster |
| 2D vector squared length | pre-existing rows | 853.3 | 70.8 | 12.05× faster |
| nansum | 3 elements, finite/NaN | 4,353.5 | 359.5 | 12.11× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 2,700.0 | 220.0 | 12.27× faster |
| mean | 3 elements | 2,805.5 | 225.5 | 12.44× faster |
| Output reuse: nanmax | 8 × 3, float64 | 3,360.0 | 270.0 | 12.44× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 285,555.0 | 22,885.0 | 12.48× faster |
| linspace: dtype=bool | 8 samples | 7,320.0 | 580.0 | 12.62× faster |
| Output reuse: nanmin | 8 × 3, float64 | 3,415.0 | 270.0 | 12.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 12,850.0 | 1,000.0 | 12.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 14,400.0 | 1,100.0 | 13.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 14,450.0 | 1,100.0 | 13.14× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 23,800.0 | 1,800.0 | 13.22× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 8,360.0 | 630.0 | 13.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 14,300.0 | 1,050.0 | 13.62× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,450.0 | 400.0 | 13.62× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 24,600.0 | 1,800.0 | 13.67× faster |
| linspace: endpoint=False | 8 samples | 5,090.0 | 370.0 | 13.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 1,000.0 | 13.80× faster |
| linspace: retstep=True | 8 samples | 5,825.0 | 420.0 | 13.87× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 15,300.0 | 1,100.0 | 13.91× faster |
| unravel index | 1,024 elements | 15,368.0 | 1,098.0 | 14.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 16,850.0 | 1,200.0 | 14.04× faster |
| random.seed | seed value | 1,425.5 | 101.5 | 14.04× faster |
| all | 3 elements | 1,947.0 | 138.6 | 14.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,050.0 | 1,000.0 | 14.05× faster |
| any | 1,024 elements | 3,493.5 | 248.5 | 14.06× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 12,900.0 | 900.0 | 14.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 3,740.0 | 260.0 | 14.38× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 59,880.0 | 4,080.0 | 14.68× faster |
| tile | 3 elements | 2,983.5 | 201.0 | 14.84× faster |
| mean method: out | 512 × 4 × 3, float64 | 60,025.0 | 4,010.0 | 14.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 15,300.0 | 1,000.0 | 15.30× faster |
| mean function: out | 512 × 4 × 3, float64 | 66,360.0 | 4,320.0 | 15.36× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 66,340.0 | 4,300.0 | 15.43× faster |
| 3D vector distance | pre-existing rows | 2,163.4 | 139.8 | 15.47× faster |
| 2D vector distance | pre-existing rows | 2,135.2 | 136.6 | 15.63× faster |
| linalg.norm | 3 elements | 1,429.7 | 90.6 | 15.78× faster |
| 2D vector length (norm) | pre-existing rows | 1,505.2 | 93.0 | 16.18× faster |
| 3D vector length (norm) | pre-existing rows | 1,527.9 | 94.3 | 16.20× faster |
| roll | 1,024 elements | 9,444.5 | 578.5 | 16.33× faster |
| linspace: array endpoints, axis=1 | 8 samples | 16,175.0 | 990.0 | 16.34× faster |
| vector norm: ord=0, axis=0 | 8 elements | 3,115.0 | 190.0 | 16.39× faster |
| distance | 3 elements | 2,304.4 | 139.8 | 16.48× faster |
| squared distance | 3 elements | 1,401.1 | 84.7 | 16.54× faster |
| 3D vector squared distance | pre-existing rows | 1,474.3 | 88.9 | 16.58× faster |
| argwhere | 3 elements | 2,467.8 | 148.7 | 16.60× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 13,500.0 | 800.0 | 16.88× faster |
| Output reuse: mean | 8 × 3, float64 | 4,570.0 | 270.0 | 16.93× faster |
| 2D vector squared distance | pre-existing rows | 1,475.0 | 86.6 | 17.03× faster |
| determinant | 3 × 3 | 3,026.1 | 177.4 | 17.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 13,700.0 | 800.0 | 17.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 13,800.0 | 800.0 | 17.25× faster |
| linalg.det | 3 × 3 | 3,042.9 | 176.3 | 17.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 13,950.0 | 800.0 | 17.44× faster |
| random.randint | 3 elements | 5,134.0 | 294.0 | 17.46× faster |
| unique | 1,024 elements | 13,762.0 | 773.3 | 17.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 5,450.0 | 300.0 | 18.17× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 3,850.0 | 210.0 | 18.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 14,800.0 | 800.0 | 18.50× faster |
| nanmin | 3 elements, finite/NaN | 2,978.0 | 159.0 | 18.73× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 14,050.0 | 750.0 | 18.73× faster |
| Output reuse: any | 512 × 3, float64 | 8,830.0 | 470.0 | 18.79× faster |
| nanmax | 3 elements, finite/NaN | 2,958.0 | 156.0 | 18.96× faster |
| normalize | 3 elements | 2,377.9 | 124.5 | 19.10× faster |
| roll | 3 elements | 8,595.5 | 444.5 | 19.34× faster |
| Output reuse: var | 8 × 3, float64 | 10,850.0 | 560.0 | 19.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 14,000.0 | 700.0 | 20.00× faster |
| Output reuse: std | 8 × 3, float64 | 11,235.0 | 560.0 | 20.06× faster |
| unique with inverse indices | 8 elements, int64, reversed | 13,050.0 | 650.0 | 20.08× faster |
| 3D vector normalization | pre-existing rows | 2,580.3 | 127.0 | 20.32× faster |
| 2D vector normalization | pre-existing rows | 2,581.1 | 125.2 | 20.62× faster |
| sum function: out | 512 × 4 × 3, float64 | 57,730.0 | 2,790.0 | 20.69× faster |
| unique: return counts | 8 elements | 11,180.0 | 530.0 | 21.09× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 74,290.0 | 3,520.0 | 21.11× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 12,900.0 | 600.0 | 21.50× faster |
| Output reuse: nansum | 8 × 3, float64 | 5,825.0 | 270.0 | 21.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 13,000.0 | 600.0 | 21.67× faster |
| linspace | 3 elements | 5,225.8 | 240.3 | 21.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 4,470.0 | 200.0 | 22.35× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 81,595.0 | 3,635.0 | 22.45× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 89,500.0 | 3,960.0 | 22.60× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 75,375.0 | 3,305.0 | 22.81× faster |
| unique: return index, return counts, return inverse | 8 elements | 20,185.0 | 885.0 | 22.81× faster |
| sum method: out | 512 × 4 × 3, float64 | 55,105.0 | 2,390.0 | 23.06× faster |
| unique with inverse indices | 8 elements, float64, reversed | 14,200.0 | 600.0 | 23.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 58,390.0 | 2,455.0 | 23.78× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 56,870.0 | 2,365.0 | 24.05× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 14,550.0 | 600.0 | 24.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 12,200.0 | 500.0 | 24.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,350.0 | 500.0 | 24.70× faster |
| Arguments: var ddof | 8 × 3, float64 | 11,440.0 | 460.0 | 24.87× faster |
| Arguments: unique equal nan | 8 elements | 10,970.0 | 440.0 | 24.93× faster |
| Array protocol: contains | 3 int64 elements | 1,807.9 | 72.4 | 24.97× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 12,950.0 | 500.0 | 25.90× faster |
| Arguments: unique options | 8 elements | 19,865.0 | 750.0 | 26.49× faster |
| Arguments: var correction | 8 × 3, float64 | 11,505.0 | 430.0 | 26.76× faster |
| Arguments: std ddof | 8 × 3, float64 | 11,890.0 | 440.0 | 27.02× faster |
| Arguments: std correction | 8 × 3, float64 | 11,910.0 | 420.0 | 28.36× faster |
| Arguments: var dtype | 8 × 3, float64 | 11,435.0 | 400.0 | 28.59× faster |
| Arguments: std dtype | 8 × 3, float64 | 12,095.0 | 420.0 | 28.80× faster |
| unique | 3 elements | 8,000.0 | 262.6 | 30.46× faster |
| std | 3 elements | 10,418.0 | 299.5 | 34.78× faster |
| isclose | 3 elements | 15,844.5 | 415.0 | 38.18× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 44,470.0 | 920.0 | 48.34× faster |
| unique: axis=0, return index | 8 × 2 | 35,405.0 | 650.0 | 54.47× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 53,460.0 | 920.0 | 58.11× faster |
| unique: axis=0, return counts | 8 × 2 | 42,040.0 | 650.0 | 64.68× faster |
| allclose | 3 elements | 17,586.0 | 261.5 | 67.25× faster |
| 3D vector cross product | pre-existing rows | 16,580.0 | 139.0 | 119.28× faster |
| cross | 3 elements | 17,134.0 | 138.9 | 123.35× faster |
| Array protocol: repr | 3 int64 elements | 22,450.0 | 105.3 | 213.20× faster |
| coplanar | 4 points | 24,534.5 | 72.5 | 338.41× faster |
| coplanar | 1,024 points | 1,548,081.5 | 2,207.5 | 701.28× faster |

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
