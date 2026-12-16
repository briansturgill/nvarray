# nvarray full benchmark (aarch64, linux)

**2026-12-16 07:27 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1992/1997**
Median nvarray vs NumPy: **2.74× faster** · Average nvarray vs NumPy: **4.29× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: tolist.rows **NumPy wins** | 1,024 × 3 float64 | 87,550.0 | 94,038.5 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 65.5 | 69.5 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 70.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 69.5 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| Array protocol: len | 1,024 int64 elements | 54.3 | 53.9 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 54.8 | 53.8 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 221.3 | 215.3 | 1.03× faster |
| Array method: tolist | 1,024 elements | 16,557.5 | 15,565.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 98.6 | 92.3 | 1.07× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 75,542.0 | 70,429.5 | 1.07× faster |
| Array method: tolist | 3 elements | 135.4 | 126.0 | 1.07× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,945.5 | 53,195.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,037.5 | 64,788.5 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,425.0 | 1,264.9 | 1.13× faster |
| Array method: reshape | 1,024 elements | 167.6 | 147.6 | 1.14× faster |
| Array method: transpose | 3 elements | 199.5 | 175.0 | 1.14× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 231.5 | 200.0 | 1.16× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,249.9 | 1,078.0 | 1.16× faster |
| Array protocol: reversed | 3 int64 elements | 273.0 | 231.9 | 1.18× faster |
| Array method: transpose | 1,024 elements | 203.0 | 168.5 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.5 | 125.0 | 1.21× faster |
| zeros | 1,024 elements | 204.5 | 167.8 | 1.22× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Array method: ravel | 1,024 elements | 114.4 | 87.7 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,050.0 | 800.0 | 1.31× faster |
| Array method: ravel | 3 elements | 115.3 | 87.7 | 1.31× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,255.0 | 9,855.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| Array method: reshape | 3 elements | 167.8 | 121.9 | 1.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,025.0 | 9,380.0 | 1.39× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,250.0 | 900.0 | 1.39× faster |
| Output reuse: sqrt | 512 × 3, float64 | 850.0 | 610.0 | 1.39× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| random.seed | seed value | 1,335.0 | 951.5 | 1.40× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,085.0 | 9,275.0 | 1.41× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 7,000.0 | 1.41× faster |
| empty | 1,024 elements | 149.3 | 105.1 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,500.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,050.0 | 7,000.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,925.0 | 1.45× faster |
| sqrt | 1,024 elements | 612.5 | 421.5 | 1.45× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,120.0 | 1.46× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,400.0 | 1.46× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| empty | 3 elements | 126.0 | 85.2 | 1.48× faster |
| nvarray | 3 elements | 131.6 | 88.9 | 1.48× faster |
| multiply | 1,024 elements | 448.5 | 301.4 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| arcsin | 1,024 elements | 4,108.0 | 2,740.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| nvarray | 1,024 elements | 214.3 | 141.8 | 1.51× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 270.0 | 1.52× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| random.rand | 1,024 elements | 3,824.0 | 2,501.5 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,805.6 | 1,829.6 | 1.53× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 550.0 | 1.55× faster |
| float64 | scalar 1,024 | 124.5 | 80.5 | 1.55× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 450.0 | 1.56× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,835.0 | 3,750.0 | 1.56× faster |
| isinf | 1,024 elements | 382.5 | 245.5 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 404.0 | 259.1 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 410.0 | 1.56× faster |
| sqrt out | 512 elements | 500.0 | 320.0 | 1.56× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.0 | 460.0 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 404.1 | 258.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| floor divide | 1,024 elements | 4,922.5 | 3,130.5 | 1.57× faster |
| isnan | 1,024 elements | 385.0 | 244.5 | 1.57× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,150.0 | 1.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| iterable | 1,024 elements | 112.0 | 70.5 | 1.59× faster |
| arctan | 1,024 elements | 3,449.0 | 2,159.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| iterable | 3 elements | 113.0 | 70.5 | 1.60× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,550.0 | 9,700.0 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 428.9 | 267.5 | 1.60× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 580.0 | 1.60× faster |
| zeros | 3 elements | 137.1 | 85.3 | 1.61× faster |
| less | 1,024 elements | 415.1 | 257.7 | 1.61× faster |
| greater equal | 1,024 elements | 413.6 | 256.7 | 1.61× faster |
| Array method: all | 1,024 elements | 834.3 | 517.2 | 1.61× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 520.0 | 1.62× faster |
| integer subtract | 1,024 elements, int64 | 482.9 | 298.7 | 1.62× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.7 | 263.2 | 1.62× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,860.0 | 3,610.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 400.0 | 1.62× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 550.0 | 1.64× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 3,990.0 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 627.4 | 382.7 | 1.64× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| bincount | 3 elements | 242.0 | 147.5 | 1.64× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 5,900.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,493.5 | 1,514.0 | 1.65× faster |
| Array method: copy | 1,024 elements | 317.7 | 192.8 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 520.0 | 1.65× faster |
| array | 3 elements | 229.8 | 138.9 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 415.7 | 250.9 | 1.66× faster |
| less equal | 1,024 elements | 412.6 | 248.9 | 1.66× faster |
| equal | 1,024 elements | 410.6 | 247.4 | 1.66× faster |
| Array method: copy | 3 elements | 180.3 | 108.6 | 1.66× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 5,900.0 | 1.66× faster |
| integer operator.subtract | 1,024 elements, int64 | 481.5 | 289.7 | 1.66× faster |
| integer operator.less equal | 1,024 elements, int64 | 436.7 | 262.7 | 1.66× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| fmax | 1,024 elements | 446.5 | 267.5 | 1.67× faster |
| fmin | 1,024 elements | 459.5 | 274.5 | 1.67× faster |
| Array method: flatten | 1,024 elements | 328.7 | 196.1 | 1.68× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 5,900.0 | 1.68× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,915.0 | 4,110.0 | 1.68× faster |
| deg2rad | 3 elements | 219.3 | 130.2 | 1.68× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,950.0 | 5,900.0 | 1.69× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 800.0 | 1.69× faster |
| integer less | 1,024 elements, int64 | 420.9 | 249.4 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,900.0 | 2,900.0 | 1.69× faster |
| Array method: flatten | 3 elements | 176.0 | 104.1 | 1.69× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| bitwise and | 1,024 elements | 473.9 | 279.9 | 1.69× faster |
| remainder | 3 elements | 262.7 | 154.8 | 1.70× faster |
| bitwise or | 1,024 elements | 485.8 | 285.8 | 1.70× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 500.0 | 1.70× faster |
| sin out | 8 elements | 340.0 | 200.0 | 1.70× faster |
| arcsinh | 1,024 elements | 6,888.0 | 4,046.0 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 205.0 | 1.71× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,650.0 | 5,650.0 | 1.71× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 275.0 | 1.71× faster |
| bitwise xor | 1,024 elements | 479.1 | 280.1 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 350.0 | 1.71× faster |
| fabs | 3 elements | 246.0 | 143.5 | 1.71× faster |
| integer operator.greater | 1,024 elements, int64 | 426.1 | 248.2 | 1.72× faster |
| greater | 1,024 elements | 430.6 | 250.6 | 1.72× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,850.5 | 1.72× faster |
| mod | 3 elements | 256.9 | 148.8 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 437.0 | 252.0 | 1.73× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,285.0 | 4,200.0 | 1.73× faster |
| fmin.different | 1,024 elements | 419.0 | 241.5 | 1.73× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 190.0 | 1.74× faster |
| radians | 3 elements | 229.6 | 131.9 | 1.74× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 270.0 | 1.74× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 400.0 | 1.75× faster |
| integer operator.equal | 1,024 elements, int64 | 433.3 | 247.6 | 1.75× faster |
| take | 1,024 elements | 1,400.0 | 799.0 | 1.75× faster |
| not equal | 1,024 elements | 446.9 | 254.9 | 1.75× faster |
| indices | 32 × 32 | 2,367.0 | 1,348.5 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 641.7 | 364.9 | 1.76× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,500.0 | 1.76× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 730.0 | 1.77× faster |
| trunc | 3 elements | 243.5 | 137.5 | 1.77× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 5,950.0 | 1.77× faster |
| trunc | 1,024 elements | 385.5 | 217.0 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,210.7 | 2,369.6 | 1.78× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 900.0 | 1.78× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 700.0 | 1.79× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 280.0 | 1.79× faster |
| integer not equal | 1,024 elements, int64 | 443.3 | 248.0 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 335.0 | 1.79× faster |
| integer add | 1,024 elements, int64 | 478.1 | 266.3 | 1.80× faster |
| operator.xor | 1,024 elements | 494.9 | 275.3 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 500.0 | 1.80× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 500.0 | 1.80× faster |
| in-place power | 1,024 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| true divide | 3 elements | 250.4 | 138.6 | 1.81× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 260.0 | 1.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,980.0 | 1,090.0 | 1.82× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 550.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| logical not | 1,024 elements | 677.1 | 372.4 | 1.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 531.6 | 291.6 | 1.82× faster |
| fmax | 3 elements | 266.5 | 146.0 | 1.83× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 460.0 | 1.83× faster |
| concatenate | 1,024 elements | 692.0 | 378.5 | 1.83× faster |
| logical and | 1,024 elements | 796.0 | 435.2 | 1.83× faster |
| isfinite | 1,024 elements | 379.0 | 207.0 | 1.83× faster |
| divide | 1,024 elements | 459.6 | 250.9 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,226.9 | 666.2 | 1.84× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| integer add | 3 elements, int64 | 245.8 | 133.2 | 1.85× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 325.0 | 1.85× faster |
| fmin | 3 elements | 272.5 | 147.5 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| arcsinh | 3 elements | 252.5 | 136.5 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,005.0 | 1.85× faster |
| exp | 1,024 elements | 3,197.5 | 1,724.5 | 1.85× faster |
| true divide | 1,024 elements | 465.8 | 251.1 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| logical or | 1,024 elements | 786.4 | 422.8 | 1.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,050.0 | 5,400.0 | 1.86× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.5 | 246.8 | 1.87× faster |
| Output reuse: divmod | 8 × 3, float64 | 840.0 | 450.0 | 1.87× faster |
| random.uniform | 1,024 elements | 4,712.5 | 2,521.5 | 1.87× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 5,400.0 | 1.87× faster |
| ndim | 3 elements | 160.0 | 85.5 | 1.87× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,450.0 | 1.87× faster |
| integer maximum | 1,024 elements, int64 | 428.3 | 228.8 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| integer minimum | 1,024 elements, int64 | 438.4 | 233.7 | 1.88× faster |
| empty like | 3 elements | 205.5 | 109.5 | 1.88× faster |
| sinh | 3 elements | 256.5 | 136.5 | 1.88× faster |
| divide | 3 elements | 249.1 | 132.5 | 1.88× faster |
| subtract | 1,024 elements | 440.3 | 234.1 | 1.88× faster |
| sqrt out | 8 elements | 320.0 | 170.0 | 1.88× faster |
| ndim | 1,024 elements | 160.0 | 85.0 | 1.88× faster |
| signbit | 1,024 elements | 352.5 | 187.0 | 1.89× faster |
| degrees | 3 elements | 231.5 | 122.7 | 1.89× faster |
| rad2deg | 3 elements | 225.9 | 119.7 | 1.89× faster |
| rint | 3 elements | 243.5 | 129.0 | 1.89× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 5,400.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 500.0 | 1.90× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 500.0 | 1.90× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,220.0 | 1.90× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,540.0 | 810.0 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 1,211.4 | 636.9 | 1.90× faster |
| fromiter | 3 elements | 436.0 | 229.0 | 1.90× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| Output reuse: logical not | 8 × 3, float64 | 305.0 | 160.0 | 1.91× faster |
| rint | 1,024 elements | 419.5 | 220.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| integer true divide | 1,024 elements, int64 | 1,224.5 | 640.0 | 1.91× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| integer multiply | 3 elements, int64 | 242.5 | 126.4 | 1.92× faster |
| copy | 1,024 elements | 458.0 | 238.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| unique: return counts | 512 elements | 7,240.0 | 3,760.0 | 1.93× faster |
| Output reuse: negative | 512 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 310.0 | 1.94× faster |
| add | 1,024 elements | 438.7 | 226.6 | 1.94× faster |
| Output reuse: concatenate | 8 × 3, float64 | 610.0 | 315.0 | 1.94× faster |
| integer operator.add | 1,024 elements, int64 | 486.5 | 251.2 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| where(condition): 1d | 8 elements | 310.0 | 160.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| minimum | 1,024 elements | 445.0 | 229.5 | 1.94× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 500.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 335.0 | 1.94× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 855.0 | 440.0 | 1.94× faster |
| arcsin | 3 elements | 241.0 | 124.0 | 1.94× faster |
| Array method: astype | 3 elements | 234.9 | 120.7 | 1.95× faster |
| logical xor | 3 elements | 246.6 | 126.7 | 1.95× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 190.0 | 1.95× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 580.3 | 297.8 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| log1p | 3 elements | 255.5 | 131.0 | 1.95× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 460.0 | 1.96× faster |
| Output reuse: clip | 512 × 3, float64 | 1,920.0 | 980.0 | 1.96× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 243.3 | 124.1 | 1.96× faster |
| concatenate | 3 elements | 405.0 | 206.5 | 1.96× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 855.0 | 435.0 | 1.97× faster |
| Output reuse: vecdot | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 400.0 | 1.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 8,100.0 | 1.98× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,450.0 | 1.98× faster |
| operator.divmod | 3 elements | 562.0 | 283.3 | 1.98× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 5,100.0 | 1.98× faster |
| log10 | 3 elements | 262.0 | 132.0 | 1.98× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 695.0 | 350.0 | 1.99× faster |
| integer divmod | 3 elements, int64 | 542.0 | 272.0 | 1.99× faster |
| arctan | 3 elements | 240.5 | 120.5 | 2.00× faster |
| floor divide | 3 elements | 253.9 | 127.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 550.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 500.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 570.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 800.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place mod | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 180.0 | 2.00× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 190.0 | 2.00× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 150.0 | 2.00× faster |
| abs | 1,024 elements | 377.5 | 188.5 | 2.00× faster |
| log1p | 1,024 elements | 5,236.5 | 2,612.5 | 2.00× faster |
| sign | 1,024 elements | 726.3 | 362.0 | 2.01× faster |
| Array method: max | 1,024 elements | 454.3 | 226.3 | 2.01× faster |
| log2 | 3 elements | 254.0 | 126.5 | 2.01× faster |
| expm1 | 1,024 elements | 3,854.5 | 1,915.5 | 2.01× faster |
| arctan2 | 3 elements | 266.7 | 132.5 | 2.01× faster |
| logical or | 3 elements | 253.5 | 125.7 | 2.02× faster |
| expm1 | 3 elements | 248.5 | 123.0 | 2.02× faster |
| negative | 1,024 elements | 386.3 | 190.9 | 2.02× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,135.0 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| Output reuse: positive | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| Output reuse: rint | 8 × 3, float64 | 305.0 | 150.0 | 2.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,700.0 | 2,800.0 | 2.04× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,400.0 | 2.04× faster |
| integer subtract | 3 elements, int64 | 255.5 | 125.5 | 2.04× faster |
| square | 1,024 elements | 418.5 | 205.5 | 2.04× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,600.0 | 2.04× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 10,200.0 | 2.04× faster |
| log | 3 elements | 257.0 | 126.0 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 375.9 | 184.1 | 2.04× faster |
| absolute | 1,024 elements | 378.6 | 185.2 | 2.04× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,100.0 | 2.05× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 210.0 | 2.05× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 200.0 | 2.05× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 390.0 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| fmin.different | 3 elements | 238.0 | 115.5 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| exp | 3 elements | 244.5 | 118.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 1,550.0 | 2.06× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 150.0 | 2.07× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 150.0 | 2.07× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 590.0 | 2.07× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 145.0 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 242.7 | 117.3 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| integer pow | 3 elements, int64 | 245.1 | 117.6 | 2.08× faster |
| maximum | 1,024 elements | 469.6 | 225.1 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| right shift | 1,024 elements | 556.2 | 265.4 | 2.10× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 500.0 | 2.10× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,730.0 | 3,680.0 | 2.10× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 379.5 | 180.5 | 2.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,800.0 | 2.10× faster |
| copy | 3 elements | 302.0 | 143.5 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 3,859.7 | 1,833.7 | 2.10× faster |
| right shift | 3 elements | 244.2 | 116.0 | 2.11× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 450.0 | 2.11× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 270.0 | 2.11× faster |
| integer operator.negative | 1,024 elements, int64 | 402.5 | 190.6 | 2.11× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,550.0 | 6,400.0 | 2.12× faster |
| integer power | 3 elements, int64 | 259.0 | 122.2 | 2.12× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 800.0 | 2.12× faster |
| in-place bitwise or | 3 elements | 850.0 | 400.0 | 2.12× faster |
| logical and | 3 elements | 260.2 | 122.4 | 2.13× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 6,300.0 | 2.13× faster |
| empty like | 1,024 elements | 231.0 | 108.5 | 2.13× faster |
| bitwise or | 3 elements | 255.6 | 119.9 | 2.13× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 5,300.0 | 2.13× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 150.0 | 2.13× faster |
| column stack | 1,024 elements | 1,676.0 | 785.5 | 2.13× faster |
| integer operator.add | 3 elements, int64 | 270.4 | 126.7 | 2.13× faster |
| Array method: astype | 1,024 elements | 475.8 | 222.9 | 2.13× faster |
| Output reuse: sin | 8 × 3, float64 | 385.0 | 180.0 | 2.14× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 600.0 | 280.0 | 2.14× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 140.0 | 2.14× faster |
| Output reuse: remainder | 8 × 3, float64 | 515.0 | 240.0 | 2.15× faster |
| left shift | 3 elements | 245.2 | 114.1 | 2.15× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 265.0 | 2.15× faster |
| bitwise xor | 3 elements | 243.0 | 112.9 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Array method: min | 1,024 elements | 485.4 | 224.8 | 2.16× faster |
| integer operator.multiply | 3 elements, int64 | 267.1 | 123.6 | 2.16× faster |
| integer remainder | 3 elements, int64 | 243.2 | 112.3 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| Arguments: transpose axes | 8 × 3, float64 | 455.0 | 210.0 | 2.17× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 9,700.0 | 2.18× faster |
| interp.periodic | 1,024 elements | 25,790.0 | 11,856.0 | 2.18× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| hypot | 3 elements | 250.2 | 114.8 | 2.18× faster |
| squeeze | 1 × 16 × 64 | 235.5 | 108.0 | 2.18× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 220.0 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 274.3 | 125.7 | 2.18× faster |
| size | 3 elements | 199.0 | 91.0 | 2.19× faster |
| bitwise and | 3 elements | 246.3 | 112.6 | 2.19× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 930.0 | 425.0 | 2.19× faster |
| signbit | 3 elements | 246.5 | 112.5 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,550.0 | 2.19× faster |
| integer maximum | 3 elements, int64 | 242.4 | 110.4 | 2.20× faster |
| integer positive | 3 elements, int64 | 218.5 | 99.5 | 2.20× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 2,800.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D vector component-wise division | pre-existing rows | 271.2 | 123.1 | 2.20× faster |
| frombuffer.writable | 3 elements | 194.0 | 88.0 | 2.20× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,205.0 | 1,000.0 | 2.21× faster |
| frombuffer.writable | 1,024 elements | 194.5 | 88.0 | 2.21× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| integer operator.subtract | 3 elements, int64 | 268.5 | 121.4 | 2.21× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 140.0 | 2.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,130.0 | 510.0 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,485.0 | 670.0 | 2.22× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 4,970.0 | 2.22× faster |
| isscalar | 3 elements | 533.5 | 240.5 | 2.22× faster |
| integer less | 3 elements, int64 | 253.4 | 114.1 | 2.22× faster |
| logical not | 3 elements | 222.1 | 100.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| size | 1,024 elements | 199.0 | 89.5 | 2.22× faster |
| ceil | 1,024 elements | 398.6 | 179.2 | 2.22× faster |
| minimum | 3 elements | 248.4 | 111.4 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| arccos | 3 elements | 225.3 | 100.8 | 2.24× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,250.0 | 2.24× faster |
| isscalar | 1,024 elements | 533.5 | 238.0 | 2.24× faster |
| integer greater equal | 3 elements, int64 | 257.0 | 114.6 | 2.24× faster |
| left shift | 1,024 elements | 523.6 | 233.2 | 2.25× faster |
| integer equal | 3 elements, int64 | 247.0 | 109.8 | 2.25× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| cos | 3 elements | 237.5 | 105.5 | 2.25× faster |
| bitwise invert | 3 elements | 218.7 | 97.0 | 2.25× faster |
| floor | 1,024 elements | 390.8 | 173.3 | 2.26× faster |
| isinf | 3 elements | 256.5 | 113.5 | 2.26× faster |
| positive | 3 elements | 224.2 | 99.2 | 2.26× faster |
| bitwise not | 3 elements | 217.8 | 96.3 | 2.26× faster |
| invert | 3 elements | 218.6 | 96.6 | 2.26× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| copysign | 1,024 elements | 714.5 | 315.5 | 2.26× faster |
| square | 3 elements | 258.5 | 114.0 | 2.27× faster |
| maximum | 3 elements | 270.8 | 119.4 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,300.0 | 2.27× faster |
| sin | 3 elements | 241.0 | 106.2 | 2.27× faster |
| integer less equal | 3 elements, int64 | 244.1 | 107.4 | 2.27× faster |
| integer mod | 3 elements, int64 | 253.8 | 111.6 | 2.27× faster |
| integer operator.power | 3 elements, int64 | 275.1 | 120.9 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,700.0 | 4,700.0 | 2.28× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 4,700.0 | 2.28× faster |
| integer greater | 3 elements, int64 | 245.2 | 107.6 | 2.28× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,280.0 | 2.28× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,600.0 | 700.0 | 2.29× faster |
| integer minimum | 3 elements, int64 | 254.4 | 111.1 | 2.29× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,700.0 | 2.29× faster |
| integer not equal | 3 elements, int64 | 244.7 | 106.6 | 2.30× faster |
| sign | 3 elements | 235.6 | 102.6 | 2.30× faster |
| atleast 1d | 3 elements | 204.5 | 89.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,150.0 | 500.0 | 2.30× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,000.0 | 2.30× faster |
| integer negative | 3 elements, int64 | 222.2 | 96.4 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 490.0 | 2.31× faster |
| tan | 3 elements | 235.7 | 102.2 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 4,500.0 | 2.31× faster |
| integer positive | 1,024 elements, int64 | 440.2 | 190.4 | 2.31× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,800.0 | 2.31× faster |
| 3D vector absolute value | pre-existing rows | 218.1 | 94.3 | 2.31× faster |
| operator.right shift | 1,024 elements | 576.3 | 249.1 | 2.31× faster |
| greater equal | 3 elements | 254.2 | 109.8 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| not equal | 3 elements | 250.1 | 107.9 | 2.32× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 440.0 | 2.32× faster |
| equal | 3 elements | 251.2 | 108.3 | 2.32× faster |
| 2D vector absolute value | pre-existing rows | 216.9 | 93.5 | 2.32× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 340.0 | 2.32× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 2,500.0 | 2.32× faster |
| atleast 1d | 1,024 elements | 208.0 | 89.5 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| atleast 2d | 1,024 elements | 418.5 | 180.0 | 2.33× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 215.0 | 2.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 550.0 | 2.33× faster |
| less | 3 elements | 256.6 | 110.2 | 2.33× faster |
| operator.right shift | 3 elements | 266.7 | 114.4 | 2.33× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| sqrt | 3 elements | 225.5 | 96.3 | 2.34× faster |
| 2D vector unary plus | pre-existing rows | 233.0 | 99.5 | 2.34× faster |
| copysign | 3 elements | 260.5 | 111.0 | 2.35× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,010.0 | 430.0 | 2.35× faster |
| isnan | 3 elements | 267.0 | 113.5 | 2.35× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 8,200.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,400.0 | 2.36× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 250.0 | 2.36× faster |
| isfinite | 3 elements | 268.0 | 113.5 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 231.2 | 97.8 | 2.36× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 4,650.0 | 2.37× faster |
| operator.left shift | 3 elements | 271.1 | 114.5 | 2.37× faster |
| integer operator.not equal | 3 elements, int64 | 267.3 | 112.8 | 2.37× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| operator.floordiv | 3 elements | 276.7 | 116.3 | 2.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 430.0 | 180.0 | 2.39× faster |
| pow | 1,024 elements | 6,838.1 | 2,861.2 | 2.39× faster |
| less equal | 3 elements | 258.1 | 107.8 | 2.39× faster |
| operator.left shift | 1,024 elements | 544.8 | 227.2 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 500.0 | 2.40× faster |
| vstack | 1,024 elements | 1,584.0 | 660.0 | 2.40× faster |
| arccos | 1,024 elements | 4,383.0 | 1,824.8 | 2.40× faster |
| operator.xor | 3 elements | 267.5 | 111.0 | 2.41× faster |
| result type | 3 elements | 173.5 | 71.9 | 2.41× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 435.0 | 2.41× faster |
| power | 1,024 elements | 6,847.6 | 2,836.6 | 2.41× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.9 | 111.5 | 2.42× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.2 | 111.4 | 2.43× faster |
| result type | 1,024 elements | 170.6 | 70.3 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| divmod | 1,024 elements | 5,227.3 | 2,152.3 | 2.43× faster |
| integer abs | 1,024 elements, int64 | 443.9 | 182.7 | 2.43× faster |
| bitwise invert | 1,024 elements | 454.9 | 187.1 | 2.43× faster |
| searchsorted | 1,024 elements | 9,172.5 | 3,768.5 | 2.43× faster |
| integer abs | 3 elements, int64 | 229.6 | 94.3 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,100.0 | 2.45× faster |
| Array method: min | 3 elements | 362.0 | 147.7 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 1,100.0 | 2.45× faster |
| hypot | 1,024 elements | 4,340.9 | 1,765.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| integer operator.absolute | 1,024 elements, int64 | 462.8 | 188.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 4,100.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 4,500.0 | 2.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,500.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| reshape | 1,024 elements | 503.5 | 203.5 | 2.47× faster |
| integer absolute | 1,024 elements, int64 | 456.3 | 184.1 | 2.48× faster |
| integer operator.greater | 3 elements, int64 | 266.3 | 107.4 | 2.48× faster |
| floor | 3 elements | 234.4 | 94.5 | 2.48× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 7,700.0 | 2.48× faster |
| abs | 3 elements | 224.0 | 90.3 | 2.48× faster |
| greater | 3 elements | 270.8 | 109.1 | 2.48× faster |
| integer operator.greater equal | 3 elements, int64 | 266.8 | 107.4 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 273.8 | 110.2 | 2.48× faster |
| integer operator.less equal | 3 elements, int64 | 269.1 | 108.3 | 2.48× faster |
| negative | 3 elements | 234.8 | 94.1 | 2.50× faster |
| integer operator.positive | 1,024 elements, int64 | 479.2 | 192.0 | 2.50× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,250.0 | 500.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| atleast 2d | 3 elements | 414.0 | 165.5 | 2.50× faster |
| transpose | 1 × 3 | 311.0 | 124.0 | 2.51× faster |
| ceil | 3 elements | 222.0 | 88.5 | 2.51× faster |
| operator.divmod | 1,024 elements | 1,910.6 | 761.2 | 2.51× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 2,700.0 | 2.51× faster |
| integer floor divide | 1,024 elements, int64 | 1,257.6 | 500.5 | 2.51× faster |
| absolute | 3 elements | 224.9 | 89.5 | 2.51× faster |
| integer operator.less | 3 elements, int64 | 286.5 | 113.7 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 950.0 | 2.53× faster |
| invert | 1,024 elements | 450.2 | 177.9 | 2.53× faster |
| integer operator.invert | 1,024 elements, int64 | 454.8 | 179.7 | 2.53× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,400.0 | 2.54× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,300.0 | 2.54× faster |
| integer operator.invert | 3 elements, int64 | 236.4 | 93.0 | 2.54× faster |
| Output reuse: add | 8 × 3, float64 | 445.0 | 175.0 | 2.54× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 4,400.0 | 2.55× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,100.0 | 2.55× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 8,150.0 | 3,200.0 | 2.55× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 4,000.0 | 2.55× faster |
| bitwise not | 1,024 elements | 452.0 | 177.2 | 2.55× faster |
| integer operator.equal | 3 elements, int64 | 281.0 | 110.1 | 2.55× faster |
| around.decimals | 1,024 elements | 2,238.5 | 877.0 | 2.55× faster |
| Array method: max | 3 elements | 368.5 | 144.2 | 2.56× faster |
| integer divmod | 1,024 elements, int64 | 1,898.9 | 741.8 | 2.56× faster |
| bool | scalar 1,024 | 182.0 | 71.0 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 3,900.5 | 2.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| arange | 3 elements | 274.9 | 107.2 | 2.56× faster |
| column stack | 3 elements | 1,137.0 | 442.5 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,080.0 | 420.0 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 250.0 | 97.0 | 2.58× faster |
| array equiv | 1,024 elements | 1,305.0 | 505.5 | 2.58× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,200.0 | 2.58× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,680.0 | 650.0 | 2.58× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 4,400.0 | 2.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 4,400.0 | 2.59× faster |
| operator.floordiv | 1,024 elements | 1,219.5 | 470.5 | 2.59× faster |
| round.decimals | 1,024 elements | 2,288.5 | 881.5 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,000.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 500.0 | 2.60× faster |
| shape | 1,024 elements | 182.0 | 70.0 | 2.60× faster |
| power | 3 elements | 270.3 | 103.9 | 2.60× faster |
| integer operator.negative | 3 elements, int64 | 242.8 | 93.3 | 2.60× faster |
| 3D vector unary plus | pre-existing rows | 247.5 | 95.1 | 2.60× faster |
| 3D vector negation | pre-existing rows | 240.4 | 92.3 | 2.60× faster |
| diag | 32 elements | 951.5 | 365.0 | 2.61× faster |
| add | 3 elements | 246.8 | 94.4 | 2.61× faster |
| bool | scalar 3 | 187.0 | 71.5 | 2.62× faster |
| Arguments: unique equal nan | 512 elements | 6,960.0 | 2,660.0 | 2.62× faster |
| Output reuse: left shift | 512 × 3, int64 | 785.0 | 300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,950.0 | 3,800.0 | 2.62× faster |
| nonzero | 3 elements | 409.0 | 156.0 | 2.62× faster |
| integer operator.absolute | 3 elements, int64 | 236.3 | 90.1 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,050.0 | 400.0 | 2.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 800.0 | 2.62× faster |
| full | 1,024 elements | 703.5 | 268.0 | 2.62× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 2,120.0 | 2.63× faster |
| where(condition): 2d | 512 × 2 | 4,140.0 | 1,575.0 | 2.63× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.0 | 4,000.0 | 2.64× faster |
| sinh | 1,024 elements | 6,429.0 | 2,436.0 | 2.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,250.0 | 2.64× faster |
| shape | 3 elements | 183.5 | 69.5 | 2.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| pow | 3 elements | 273.6 | 103.4 | 2.65× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,650.0 | 4,400.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,917.0 | 723.0 | 2.65× faster |
| log2 | 1,024 elements | 3,841.5 | 1,448.5 | 2.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,300.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 1,300.0 | 2.65× faster |
| log | 1,024 elements | 3,863.5 | 1,454.5 | 2.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 3,800.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 900.0 | 2.67× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,150.0 | 3,800.0 | 2.67× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,800.0 | 4,400.0 | 2.68× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 3,800.0 | 2.68× faster |
| Output reuse: greater equal | 8 × 3, float64 | 430.0 | 160.0 | 2.69× faster |
| unravel index | 3 elements | 560.0 | 208.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,045.0 | 6,330.0 | 2.69× faster |
| around.decimals | 3 elements | 1,717.5 | 636.5 | 2.70× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,000.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D vector negation | pre-existing rows | 236.2 | 86.8 | 2.72× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,450.0 | 900.0 | 2.72× faster |
| arctan2 | 1,024 elements | 8,442.9 | 3,098.9 | 2.72× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,180.0 | 800.0 | 2.72× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,990.0 | 730.0 | 2.73× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,650.0 | 1,700.0 | 2.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 950.0 | 2.74× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 285.0 | 2.74× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 880.0 | 2.74× faster |
| outer | 1,024 elements | 6,704.5 | 2,446.5 | 2.74× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 2,030.0 | 2.74× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 160.0 | 2.75× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 4,100.0 | 2.76× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,540.0 | 2.76× faster |
| multiply | 3 elements | 247.8 | 89.7 | 2.76× faster |
| round.decimals | 3 elements | 1,760.0 | 637.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| sin out | 512 elements | 2,380.0 | 860.0 | 2.77× faster |
| Array method: prod | 3 elements | 465.0 | 168.0 | 2.77× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,300.0 | 2.77× faster |
| Output reuse: sin | 512 × 3, float64 | 6,180.0 | 2,230.0 | 2.77× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 1,800.0 | 2.78× faster |
| ones | 1,024 elements | 775.3 | 279.1 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 283.5 | 102.0 | 2.78× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 8,200.0 | 2,950.0 | 2.78× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,000.0 | 2.78× faster |
| frombuffer | 1,024 elements | 231.0 | 83.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,700.0 | 4,200.0 | 2.79× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 660.0 | 2.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 1,900.0 | 2.79× faster |
| frombuffer | 3 elements | 233.0 | 83.5 | 2.79× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,415.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.0 | 410.0 | 2.80× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,150.0 | 410.0 | 2.80× faster |
| array equal | 1,024 elements | 1,170.5 | 416.5 | 2.81× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 160.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,800.0 | 4,550.0 | 2.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,100.0 | 2.82× faster |
| nanmin | 1,024 elements, finite/NaN | 1,805.5 | 639.5 | 2.82× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,205.0 | 780.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,450.0 | 4,050.0 | 2.83× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,640.0 | 580.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,600.0 | 4,100.0 | 2.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 4,100.0 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,160.0 | 410.0 | 2.83× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.0 | 440.0 | 2.83× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,200.0 | 2.83× faster |
| reshape | 3 elements | 526.5 | 185.5 | 2.84× faster |
| subtract | 3 elements | 257.3 | 90.6 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,200.0 | 6,050.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,800.0 | 4,500.0 | 2.84× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,300.0 | 2.85× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 4,000.0 | 2.85× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 4,350.0 | 2.85× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 800.0 | 2.88× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,400.0 | 4,300.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,300.0 | 2.88× faster |
| full like | 1,024 elements | 862.0 | 298.5 | 2.89× faster |
| vstack | 3 elements | 1,284.0 | 444.5 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 900.0 | 2.89× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 270.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| count nonzero | 3 elements | 224.5 | 77.5 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| transpose | 16 × 64 | 310.5 | 107.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,650.0 | 1,600.0 | 2.91× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 4,300.0 | 2.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,100.0 | 2.91× faster |
| normalize | 1,024 elements | 1,906.1 | 654.8 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 4,500.0 | 2.91× faster |
| diag | 3 elements | 763.0 | 262.0 | 2.91× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 325.0 | 2.92× faster |
| logical xor | 1,024 elements | 903.3 | 308.7 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 4,300.0 | 2.93× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,600.0 | 1,550.0 | 2.97× faster |
| array equiv | 3 elements | 1,081.0 | 364.0 | 2.97× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,500.0 | 4,200.0 | 2.98× faster |
| stack | 1,024 elements | 1,780.4 | 597.4 | 2.98× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,255.0 | 420.0 | 2.99× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,850.0 | 4,300.0 | 2.99× faster |
| eye | 32 × 32 | 1,019.0 | 340.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 4,300.0 | 3.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 1,200.0 | 3.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 600.0 | 3.00× faster |
| broadcast to | 1,024 elements | 1,894.5 | 631.5 | 3.00× faster |
| all | 1,024 elements | 1,435.7 | 476.7 | 3.01× faster |
| nanmax | 1,024 elements, finite/NaN | 1,845.0 | 612.0 | 3.01× faster |
| 3D vector addition | pre-existing rows | 269.8 | 89.3 | 3.02× faster |
| flip | 3 elements | 344.5 | 114.0 | 3.02× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 4,000.0 | 3.02× faster |
| Arguments: take clip | 8 × 3, float64 | 820.0 | 270.0 | 3.04× faster |
| divmod | 3 elements | 557.4 | 183.2 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.4 | 87.1 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D vector addition | pre-existing rows | 267.5 | 87.7 | 3.05× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,418.7 | 464.9 | 3.05× faster |
| diagonal | 1 × 3 | 528.0 | 172.5 | 3.06× faster |
| Array method: any | 3 elements | 785.5 | 256.5 | 3.06× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 1,400.0 | 3.07× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 280.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| sort | 3 elements, non-monotonic | 574.0 | 186.5 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D vector component-wise multiplication | pre-existing rows | 265.0 | 85.9 | 3.08× faster |
| intp | scalar 3 | 217.5 | 70.5 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: take wrap | 8 × 3, float64 | 835.0 | 270.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 730.0 | 3.10× faster |
| Arguments: interp period | 512 elements | 9,570.0 | 3,090.0 | 3.10× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| diagonal | 32 × 32 | 533.5 | 172.0 | 3.10× faster |
| flip | 1,024 elements | 351.0 | 113.0 | 3.11× faster |
| int64 | scalar 1,024 | 217.5 | 70.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Array method: sum | 1,024 elements | 545.3 | 175.2 | 3.11× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| integer pow | 1,024 elements, int64 | 1,504.2 | 482.1 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,050.0 | 3.12× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 1,500.0 | 3.13× faster |
| intp | scalar 1,024 | 218.5 | 69.5 | 3.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,900.0 | 4,100.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,750.0 | 5,000.0 | 3.15× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,240.0 | 710.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| int64 | scalar 3 | 222.0 | 70.0 | 3.17× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 390.7 | 123.1 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| trace | 32 × 32 | 813.5 | 255.5 | 3.18× faster |
| random.randint | 1,024 elements | 8,824.0 | 2,767.0 | 3.19× faster |
| integer power | 1,024 elements, int64 | 1,562.4 | 489.2 | 3.19× faster |
| isneginf | 1,024 elements | 1,151.5 | 360.5 | 3.19× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,095.0 | 2,220.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,700.0 | 4,900.0 | 3.20× faster |
| trace | 1 × 3 | 747.0 | 233.0 | 3.21× faster |
| random.rand | 3 elements | 413.0 | 128.5 | 3.21× faster |
| positive | 1,024 elements | 619.4 | 192.3 | 3.22× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| count nonzero | 1,024 elements | 505.0 | 156.5 | 3.23× faster |
| arange | 1,024 elements | 636.5 | 197.1 | 3.23× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 390.0 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,550.0 | 4,800.0 | 3.24× faster |
| array equal | 3 elements | 893.5 | 275.5 | 3.24× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 370.0 | 3.24× faster |
| integer operator.power | 1,024 elements, int64 | 1,519.4 | 468.2 | 3.25× faster |
| Array protocol: iter | 3 int64 elements | 448.5 | 138.1 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 1,200.0 | 3.25× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,145.0 | 660.0 | 3.25× faster |
| 3D vector subtraction | pre-existing rows | 284.3 | 87.4 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,700.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,350.0 | 2,250.0 | 3.27× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,400.0 | 4,100.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,765.0 | 5,432.7 | 3.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 1,100.0 | 3.27× faster |
| Output reuse: sum | 512 × 3, float64 | 5,895.0 | 1,800.0 | 3.27× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,400.0 | 4,700.0 | 3.28× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 900.0 | 3.28× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 1,250.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| Output reuse: clip | 8 × 3, float64 | 1,480.0 | 450.0 | 3.29× faster |
| Output reuse: round | 512 × 3, float64 | 955.0 | 290.0 | 3.29× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 850.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 4,900.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D vector subtraction | pre-existing rows | 284.5 | 86.1 | 3.30× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 160.0 | 3.31× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 190.0 | 3.32× faster |
| eye | 2 × 2 | 814.5 | 245.5 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| argmax | 1,024 elements | 1,051.5 | 316.5 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| squeeze | 1 × 3 | 232.0 | 69.5 | 3.34× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,050.0 | 4,800.0 | 3.34× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 535.0 | 160.0 | 3.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 1,400.0 | 3.36× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,657.8 | 493.4 | 3.36× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 8,400.0 | 2,500.0 | 3.36× faster |
| matmul | 3 elements | 451.6 | 134.3 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,200.0 | 3.36× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,850.0 | 4,700.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: stack | 8 × 3, float64 | 1,755.0 | 520.0 | 3.38× faster |
| linspace: dtype=float64 | 512 samples | 3,320.0 | 980.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 500.8 | 147.6 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,450.0 | 1,900.0 | 3.39× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,150.0 | 3.40× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 1,000.0 | 3.40× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.0 | 600.0 | 3.41× faster |
| integer remainder | 1,024 elements, int64 | 1,634.4 | 479.2 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| cumprod | 1,024 elements | 4,736.4 | 1,379.9 | 3.43× faster |
| moveaxis | 1 × 3 | 1,995.0 | 580.0 | 3.44× faster |
| ones like | 1,024 elements | 1,013.0 | 294.5 | 3.44× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 900.0 | 3.44× faster |
| Array method: sum | 3 elements | 380.8 | 110.3 | 3.45× faster |
| frombuffer.offset | 1,024 elements | 432.0 | 125.0 | 3.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,150.0 | 1,200.0 | 3.46× faster |
| integer mod | 1,024 elements, int64 | 1,641.3 | 473.2 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,150.0 | 3.48× faster |
| Array method: prod | 1,024 elements | 1,803.0 | 518.0 | 3.48× faster |
| frombuffer.offset | 3 elements | 431.0 | 123.5 | 3.49× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.1 | 145.0 | 3.49× faster |
| fliplr | 3 elements | 284.5 | 81.5 | 3.49× faster |
| log10 | 1,024 elements | 5,553.0 | 1,590.5 | 3.49× faster |
| fliplr | 1,024 elements | 283.0 | 81.0 | 3.49× faster |
| ix  | 1,024 elements | 1,663.3 | 475.8 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 900.0 | 3.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,785.0 | 510.0 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,800.0 | 800.0 | 3.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 1,000.0 | 3.50× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.9 | 144.8 | 3.51× faster |
| Arguments: index range | 8 × 3, float64 | 1,510.0 | 430.0 | 3.51× faster |
| 3D vector addition | indexed row, tuple as right operand | 523.0 | 148.9 | 3.51× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,020.0 | 290.0 | 3.52× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 290.0 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,050.0 | 580.0 | 3.53× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,450.0 | 2,100.0 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 510.0 | 3.55× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,975.0 | 2,245.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 900.0 | 3.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 800.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 490.1 | 137.3 | 3.57× faster |
| mod | 1,024 elements | 4,920.4 | 1,376.6 | 3.57× faster |
| Array method: any | 1,024 elements | 908.0 | 254.0 | 3.57× faster |
| flatnonzero | 3 elements | 749.0 | 209.5 | 3.58× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,905.0 | 4,720.0 | 3.58× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 1,940.0 | 3.58× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 522.5 | 145.7 | 3.59× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.0 | 570.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: std correction | 512 × 3, float64 | 16,945.0 | 4,720.0 | 3.59× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 4,700.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: std ddof | 512 × 3, float64 | 17,035.0 | 4,710.0 | 3.62× faster |
| broadcast arrays | 1,024 elements | 919.5 | 254.0 | 3.62× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 501.7 | 138.5 | 3.62× faster |
| moveaxis | 16 × 64 | 2,020.0 | 557.5 | 3.62× faster |
| linalg.norm | 1,024 elements | 1,193.9 | 329.5 | 3.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 800.0 | 3.62× faster |
| ix  | 3 elements | 1,650.6 | 454.5 | 3.63× faster |
| diff | 1,024 elements | 1,637.0 | 450.5 | 3.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 855.0 | 235.0 | 3.64× faster |
| remainder | 1,024 elements | 5,148.2 | 1,411.2 | 3.65× faster |
| Output reuse: std | 512 × 3, float64 | 18,040.0 | 4,930.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,200.0 | 3.67× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,760.0 | 480.0 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 513.8 | 140.1 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 810.0 | 220.0 | 3.68× faster |
| meshgrid | two 32-element vectors | 7,918.5 | 2,150.0 | 3.68× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,450.0 | 1,750.0 | 3.69× faster |
| identity | 32 × 32 | 1,372.0 | 372.0 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 850.0 | 3.71× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,080.0 | 290.0 | 3.72× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,590.0 | 1,500.0 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 750.0 | 3.73× faster |
| fromiter | 1,024 elements | 13,546.5 | 3,626.5 | 3.74× faster |
| stack | 3 elements | 1,393.6 | 372.8 | 3.74× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 512.8 | 137.1 | 3.74× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 523.1 | 139.8 | 3.74× faster |
| diff | 3 elements | 1,349.5 | 360.5 | 3.74× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| vecdot | 3 elements | 419.0 | 111.5 | 3.76× faster |
| integer operator.matmul | 3 elements, int64 | 464.7 | 123.4 | 3.77× faster |
| squared distance | 1,024 elements | 1,265.2 | 335.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 900.0 | 3.78× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 900.0 | 3.78× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 522.2 | 138.2 | 3.78× faster |
| 2D vector addition | indexed row, tuple as left operand | 526.6 | 139.1 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 521.8 | 137.8 | 3.79× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 506.5 | 133.6 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,130.0 | 560.0 | 3.80× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 205.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| ravel multi index | 3 elements | 655.0 | 171.5 | 3.82× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,760.0 | 460.0 | 3.83× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.7 | 134.9 | 3.84× faster |
| where | 3 elements | 530.0 | 138.1 | 3.84× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 430.0 | 112.0 | 3.84× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,230.0 | 580.0 | 3.84× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 270.0 | 3.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| deg2rad | 1,024 elements | 1,191.3 | 308.5 | 3.86× faster |
| matmul | 1,024 elements | 887.9 | 229.8 | 3.86× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,740.0 | 450.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Array method: all | 3 elements | 618.0 | 159.3 | 3.88× faster |
| broadcast shapes | 3 elements | 894.5 | 230.5 | 3.88× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| degrees | 1,024 elements | 1,188.5 | 305.5 | 3.89× faster |
| linspace: retstep=True | 512 samples | 3,075.0 | 790.0 | 3.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 200.0 | 3.90× faster |
| linspace: dtype=int64 | 512 samples | 4,000.0 | 1,025.0 | 3.90× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,100.0 | 3.91× faster |
| 2D vector addition | existing row, tuple as right operand | 454.5 | 116.2 | 3.91× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 900.0 | 230.0 | 3.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,115.0 | 540.0 | 3.92× faster |
| linspace: dtype=bool | 512 samples | 3,625.0 | 925.0 | 3.92× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.2 | 139.7 | 3.92× faster |
| hstack | 1,024 elements | 1,362.3 | 346.6 | 3.93× faster |
| take | 3 elements | 739.0 | 188.0 | 3.93× faster |
| 2D vector subtraction | existing row, tuple as left operand | 423.3 | 107.3 | 3.95× faster |
| broadcast shapes | 1,024 elements | 905.5 | 229.5 | 3.95× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 380.0 | 3.95× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,990.0 | 1,770.0 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,700.0 | 430.0 | 3.95× faster |
| integer true divide | 3 elements, int64 | 523.3 | 132.2 | 3.96× faster |
| where | 1,024 elements | 1,120.3 | 281.2 | 3.98× faster |
| 3D vector addition | existing row, tuple as right operand | 453.4 | 113.5 | 3.99× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 210.0 | 4.00× faster |
| 3D vector addition | existing row, tuple as left operand | 449.7 | 112.3 | 4.00× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 420.0 | 4.02× faster |
| radians | 1,024 elements | 1,196.0 | 296.3 | 4.04× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 428.2 | 106.0 | 4.04× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,850.0 | 1,200.0 | 4.04× faster |
| Arguments: ones like shape | 8 × 3, float64 | 890.0 | 220.0 | 4.05× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,020.0 | 1,240.0 | 4.05× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 1,000.0 | 4.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,005.0 | 1,235.0 | 4.05× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,240.0 | 4.06× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,315.0 | 570.0 | 4.06× faster |
| integer divide | 3 elements, int64 | 537.1 | 132.1 | 4.07× faster |
| 2D vector addition | existing row, tuple as left operand | 437.9 | 107.7 | 4.07× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 1,300.0 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 447.0 | 109.6 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as right operand | 435.9 | 106.7 | 4.09× faster |
| isposinf | 1,024 elements | 1,471.0 | 360.0 | 4.09× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,070.0 | 1,240.0 | 4.09× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 3,000.0 | 4.10× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,500.0 | 2,310.0 | 4.11× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 3,000.0 | 4.13× faster |
| rad2deg | 1,024 elements | 1,251.1 | 302.6 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,885.0 | 6,985.0 | 4.14× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.0 | 107.8 | 4.14× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 700.0 | 4.14× faster |
| rollaxis | 1 × 3 | 505.5 | 122.0 | 4.14× faster |
| Output reuse: mean | 512 × 3, float64 | 7,070.0 | 1,700.0 | 4.16× faster |
| identity | 2 × 2 | 1,101.0 | 264.5 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,625.0 | 630.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,000.0 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 3,000.0 | 4.20× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 500.0 | 4.20× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.9 | 106.6 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 1,400.0 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 453.2 | 107.5 | 4.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 2,300.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| cumsum | 1,024 elements | 4,555.0 | 1,070.0 | 4.26× faster |
| Output reuse: amax | 512 × 3, float64 | 8,530.0 | 2,000.0 | 4.26× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 3,000.0 | 4.27× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 1,100.0 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.1 | 108.8 | 4.27× faster |
| integer operator.true divide | 3 elements, int64 | 537.8 | 125.6 | 4.28× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,670.0 | 390.0 | 4.28× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 700.0 | 4.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,150.0 | 1,200.0 | 4.29× faster |
| repeat | 1,024 elements | 1,910.0 | 442.5 | 4.32× faster |
| Array protocol: iter | 1,024 int64 elements | 22,468.0 | 5,202.8 | 4.32× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 560.0 | 4.32× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,340.0 | 310.0 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 2,300.0 | 4.35× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,375.0 | 1,005.0 | 4.35× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 1,100.0 | 4.36× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 330.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,227.5 | 5,072.8 | 4.38× faster |
| isclose | 1,024 elements | 10,301.0 | 2,341.5 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| in-place mod | 1,024 elements | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 477.3 | 108.4 | 4.40× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,655.0 | 830.0 | 4.40× faster |
| broadcast arrays | 3 elements | 1,115.0 | 252.5 | 4.42× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 1,200.0 | 4.42× faster |
| zeros like: dtype=bool | 8 elements | 795.0 | 180.0 | 4.42× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,460.0 | 330.0 | 4.42× faster |
| expand dims | 1,024 elements | 1,183.5 | 267.5 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,395.0 | 5,945.0 | 4.44× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,190.0 | 940.0 | 4.46× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,980.0 | 6,930.0 | 4.47× faster |
| ptp | 1,024 elements | 1,583.5 | 353.0 | 4.49× faster |
| unique: return index | 512 elements | 8,620.0 | 1,920.0 | 4.49× faster |
| around | 1,024 elements | 961.0 | 214.0 | 4.49× faster |
| operator.matmul | 3 elements | 433.5 | 96.5 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 800.0 | 4.50× faster |
| round | 1,024 elements | 832.5 | 184.1 | 4.52× faster |
| expand dims | 3 elements | 1,219.5 | 269.0 | 4.53× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 484.4 | 106.5 | 4.55× faster |
| full like | 3 elements | 614.5 | 135.0 | 4.55× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 630.0 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,405.0 | 6,210.0 | 4.57× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 170.0 | 4.59× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 170.0 | 4.59× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,285.0 | 280.0 | 4.59× faster |
| vecdot | 1,024 elements | 851.5 | 185.5 | 4.59× faster |
| dot | 3 elements | 351.0 | 76.4 | 4.59× faster |
| bincount | 1,024 elements | 1,255.0 | 272.0 | 4.61× faster |
| Output reuse: prod | 512 × 3, float64 | 4,385.0 | 950.0 | 4.62× faster |
| interp.unordered | 3 elements | 547.5 | 118.5 | 4.62× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 800.0 | 4.62× faster |
| linspace: endpoint=False | 512 samples | 2,870.0 | 620.0 | 4.63× faster |
| Arguments: var correction | 512 × 3, float64 | 16,355.0 | 3,530.0 | 4.63× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,320.0 | 500.0 | 4.64× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,090.0 | 450.0 | 4.64× faster |
| Output reuse: stack | 512 × 3, float64 | 4,770.0 | 1,025.0 | 4.65× faster |
| full | 3 elements | 480.5 | 103.0 | 4.67× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 180.0 | 4.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| Arguments: var ddof | 512 × 3, float64 | 16,475.0 | 3,520.0 | 4.68× faster |
| argwhere | 1,024 elements | 3,445.3 | 736.1 | 4.68× faster |
| Arguments: var dtype | 512 × 3, float64 | 16,375.0 | 3,490.0 | 4.69× faster |
| interp | 3 elements | 542.0 | 115.5 | 4.69× faster |
| meshgrid | two 3-element vectors | 7,220.0 | 1,538.0 | 4.69× faster |
| interp | 1,024 elements | 3,311.0 | 705.0 | 4.70× faster |
| 2D vector dot product | pre-existing rows | 354.7 | 75.5 | 4.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 1,000.0 | 4.70× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,190.0 | 890.0 | 4.71× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.0 | 400.0 | 4.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 10,900.0 | 2,300.0 | 4.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 499.7 | 105.3 | 4.75× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| broadcast to | 3 elements | 1,654.5 | 347.5 | 4.76× faster |
| 3D vector dot product | pre-existing rows | 349.5 | 73.4 | 4.76× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 380.0 | 4.79× faster |
| array split | 1,024 elements | 4,412.5 | 921.0 | 4.79× faster |
| clip | 1,024 elements | 1,722.2 | 356.7 | 4.83× faster |
| operator.matmul | 1,024 elements | 886.0 | 183.5 | 4.83× faster |
| distance | 1,024 elements | 1,756.2 | 363.1 | 4.84× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 970.0 | 4.86× faster |
| Output reuse: take | 512 × 3, float64 | 2,040.0 | 420.0 | 4.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| repeat | 3 elements | 646.0 | 132.5 | 4.88× faster |
| array | 1,024 elements | 18,573.0 | 3,803.7 | 4.88× faster |
| Array method: mean | 1,024 elements | 1,639.0 | 334.5 | 4.90× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 200.0 | 4.90× faster |
| inner | 3 elements | 478.5 | 97.5 | 4.91× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 1,200.0 | 4.92× faster |
| inner | 1,024 elements | 930.5 | 188.5 | 4.94× faster |
| prod | 1,024 elements | 2,215.0 | 447.0 | 4.96× faster |
| 2D vector cross product | pre-existing rows | 355.9 | 71.7 | 4.96× faster |
| Output reuse: var | 512 × 3, float64 | 17,655.0 | 3,555.0 | 4.97× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,450.0 | 2,300.0 | 4.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| split | 1,024 elements | 5,011.5 | 999.0 | 5.02× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 205.0 | 5.02× faster |
| array split | 3 elements | 3,871.0 | 770.0 | 5.03× faster |
| dot | 1,024 elements | 827.7 | 164.4 | 5.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,650.0 | 1,900.0 | 5.08× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 2,400.0 | 5.08× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,585.0 | 310.0 | 5.11× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 480.0 | 5.12× faster |
| zeros like: dtype=int | 512 elements | 975.0 | 190.0 | 5.13× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 455.0 | 5.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 1,800.0 | 5.17× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,725.0 | 910.0 | 5.19× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 150.0 | 5.20× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 440.0 | 5.23× faster |
| split | 3 elements | 4,494.0 | 859.5 | 5.23× faster |
| squared length | 3 elements | 391.1 | 74.5 | 5.25× faster |
| squared length | 1,024 elements | 862.9 | 164.1 | 5.26× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 2,300.0 | 5.26× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 360.0 | 5.31× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,515.0 | 1,785.0 | 5.33× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,425.0 | 640.0 | 5.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 800.0 | 5.38× faster |
| nonzero | 1,024 elements | 2,285.0 | 425.0 | 5.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 500.0 | 5.40× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,350.0 | 800.0 | 5.44× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,580.0 | 290.0 | 5.45× faster |
| amax | 1,024 elements | 1,034.7 | 188.3 | 5.49× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,400.0 | 800.0 | 5.50× faster |
| Output reuse: logical and | 8 × 3, float64 | 995.0 | 180.0 | 5.53× faster |
| amin | 1,024 elements | 1,039.2 | 187.5 | 5.54× faster |
| flatnonzero | 1,024 elements | 2,701.5 | 486.5 | 5.55× faster |
| 2D vector squared length | pre-existing rows | 387.3 | 69.4 | 5.58× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,695.0 | 660.0 | 5.60× faster |
| determinant | 32 × 32 | 6,967.7 | 1,238.0 | 5.63× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,720.0 | 480.0 | 5.67× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Array protocol: contains | 1,024 int64 elements | 1,245.0 | 216.5 | 5.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 170.0 | 5.76× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| argmin | 1,024 elements | 1,052.5 | 181.5 | 5.80× faster |
| Output reuse: sum | 8 × 3, float64 | 1,335.0 | 230.0 | 5.80× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 320.0 | 5.81× faster |
| Array method: mean | 3 elements | 1,485.5 | 255.5 | 5.81× faster |
| Arguments: unique options | 512 elements | 16,470.0 | 2,830.0 | 5.82× faster |
| linalg.det | 32 × 32 | 6,908.2 | 1,181.4 | 5.85× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,750.0 | 470.0 | 5.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,055.0 | 180.0 | 5.86× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 170.0 | 5.88× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,885.0 | 320.0 | 5.89× faster |
| ravel multi index | 1,024 elements | 3,929.0 | 666.5 | 5.89× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 500.0 | 5.90× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,185.0 | 530.0 | 6.01× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,980.0 | 2,990.0 | 6.01× faster |
| Output reuse: prod | 8 × 3, float64 | 1,265.0 | 210.0 | 6.02× faster |
| diagflat | 32 elements | 2,618.5 | 434.5 | 6.03× faster |
| hstack | 3 elements | 906.8 | 150.0 | 6.05× faster |
| Output reuse: amin | 512 × 3, float64 | 8,540.0 | 1,410.0 | 6.06× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 2,000.0 | 6.08× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 1,850.0 | 6.11× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,150.0 | 1,660.0 | 6.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,360.0 | 1,690.0 | 6.13× faster |
| ones | 3 elements | 541.4 | 88.2 | 6.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,135.0 | 1,650.0 | 6.14× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 1,800.0 | 6.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 1,900.0 | 6.21× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,880.0 | 460.0 | 6.26× faster |
| Output reuse: take | 8 × 3, float64 | 1,130.0 | 180.0 | 6.28× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| zeros like | 1,024 elements | 930.6 | 147.2 | 6.32× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,215.0 | 820.0 | 6.36× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,970.0 | 1,250.0 | 6.38× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 700.0 | 6.43× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,700.0 | 420.0 | 6.43× faster |
| argmax | 3 elements | 768.5 | 119.5 | 6.43× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 450.0 | 6.47× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,955.0 | 920.0 | 6.47× faster |
| around | 3 elements | 801.0 | 123.5 | 6.49× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 200.0 | 6.50× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,670.1 | 410.0 | 6.51× faster |
| sum | 1,024 elements | 1,179.0 | 180.4 | 6.54× faster |
| Output reuse: isneginf | 8 × 3, float64 | 920.0 | 140.0 | 6.57× faster |
| argmin | 3 elements | 781.0 | 118.5 | 6.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,250.0 | 1,100.0 | 6.59× faster |
| linspace | 1,024 elements | 3,138.0 | 475.4 | 6.60× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 1,800.0 | 6.61× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 200.0 | 6.65× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,305.0 | 1,095.0 | 6.67× faster |
| rollaxis | 16 × 64 | 832.0 | 122.0 | 6.82× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,810.0 | 265.0 | 6.83× faster |
| nansum | 1,024 elements, finite/NaN | 4,467.0 | 652.5 | 6.85× faster |
| unique: return index | 8 elements | 2,810.0 | 410.0 | 6.85× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,060.0 | 300.0 | 6.87× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 1,700.0 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| argsort | 3 elements, non-monotonic | 895.5 | 129.0 | 6.94× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,120.0 | 160.0 | 7.00× faster |
| allclose | 1,024 elements | 11,527.5 | 1,644.0 | 7.01× faster |
| tile | 1,024 elements | 2,263.5 | 322.0 | 7.03× faster |
| searchsorted | 3 elements | 659.0 | 93.5 | 7.05× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 1,700.0 | 7.06× faster |
| ones like | 3 elements | 789.0 | 111.0 | 7.11× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,530.0 | 2,320.0 | 7.12× faster |
| outer | 3 elements | 1,156.0 | 162.0 | 7.14× faster |
| linspace: dtype=float64 | 8 samples | 2,900.0 | 405.0 | 7.16× faster |
| random.uniform | 3 elements | 1,186.5 | 165.5 | 7.17× faster |
| round | 3 elements | 688.2 | 95.0 | 7.24× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| linspace: dtype=int64 | 8 samples | 3,310.0 | 450.0 | 7.36× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,000.0 | 7.40× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 330.0 | 7.42× faster |
| diagflat | 3 elements | 2,333.0 | 314.0 | 7.43× faster |
| ptp | 3 elements | 1,385.0 | 185.5 | 7.47× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 1,600.0 | 7.50× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,425.0 | 190.0 | 7.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,710.0 | 3,625.0 | 7.64× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,635.0 | 3,605.0 | 7.67× faster |
| zeros like | 3 elements | 718.8 | 93.4 | 7.70× faster |
| linspace: retstep=True | 8 samples | 2,660.0 | 345.0 | 7.71× faster |
| 3D vector squared length | pre-existing rows | 567.7 | 73.5 | 7.72× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,785.0 | 230.0 | 7.76× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 395.0 | 7.80× faster |
| isneginf | 3 elements | 864.0 | 110.5 | 7.82× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 420.0 | 7.83× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,880.0 | 240.0 | 7.83× faster |
| prod | 3 elements | 951.5 | 121.0 | 7.86× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,095.0 | 3,390.0 | 7.99× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,790.0 | 3,470.0 | 8.01× faster |
| cumsum | 3 elements | 1,085.5 | 135.0 | 8.04× faster |
| Arguments: interp period | 8 elements | 6,050.0 | 750.0 | 8.07× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 140.0 | 8.07× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,845.0 | 3,440.0 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 3D vector squared distance | pre-existing rows | 601.4 | 73.2 | 8.22× faster |
| 2D vector squared distance | pre-existing rows | 602.0 | 73.2 | 8.22× faster |
| any | 3 elements | 1,273.5 | 154.5 | 8.24× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,370.0 | 3,440.0 | 8.25× faster |
| mean | 1,024 elements | 1,850.0 | 224.0 | 8.26× faster |
| squared distance | 3 elements | 609.8 | 73.7 | 8.27× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,485.0 | 3,420.0 | 8.33× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,580.0 | 3,410.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| interp.unordered | 1,024 elements | 44,891.5 | 5,244.5 | 8.56× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,460.0 | 170.0 | 8.59× faster |
| amax | 3 elements | 922.8 | 107.2 | 8.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| cumprod | 3 elements | 993.6 | 114.4 | 8.69× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,505.0 | 1,550.0 | 8.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 700.0 | 8.71× faster |
| amin | 3 elements | 919.9 | 105.3 | 8.74× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| sum | 3 elements | 989.7 | 112.5 | 8.80× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,050.0 | 800.0 | 8.81× faster |
| indices | 2 × 2 | 1,693.5 | 189.5 | 8.94× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,890.0 | 210.0 | 9.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 210.0 | 9.00× faster |
| std | 1,024 elements | 6,410.5 | 711.5 | 9.01× faster |
| var | 1,024 elements | 5,627.0 | 624.0 | 9.02× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 200.0 | 9.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector length (norm) | pre-existing rows | 740.6 | 80.6 | 9.19× faster |
| 2D vector length (norm) | pre-existing rows | 742.1 | 80.4 | 9.23× faster |
| linalg.norm | 3 elements | 751.6 | 80.7 | 9.31× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,335.0 | 250.0 | 9.34× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,350.0 | 250.0 | 9.40× faster |
| isposinf | 3 elements | 1,056.0 | 112.0 | 9.43× faster |
| 3D vector distance | pre-existing rows | 1,024.8 | 108.0 | 9.49× faster |
| clip | 3 elements | 1,329.6 | 139.9 | 9.50× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 510.0 | 9.59× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 170.0 | 9.65× faster |
| interp.periodic | 3 elements | 5,695.0 | 583.0 | 9.77× faster |
| cross | 1,024 × 3 | 18,596.0 | 1,887.2 | 9.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 7,400.0 | 750.0 | 9.87× faster |
| all | 3 elements | 1,135.8 | 114.8 | 9.89× faster |
| 2D vector distance | pre-existing rows | 1,032.1 | 103.6 | 9.96× faster |
| sin | 1,024 elements | 4,009.5 | 400.4 | 10.01× faster |
| roll | 1,024 elements | 4,687.5 | 468.0 | 10.02× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 21,076.0 | 2,049.0 | 10.29× faster |
| Output reuse: mean | 8 × 3, float64 | 2,370.0 | 230.0 | 10.30× faster |
| tan | 1,024 elements | 4,406.3 | 426.9 | 10.32× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| distance | 3 elements | 1,085.5 | 103.1 | 10.53× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 470.0 | 10.68× faster |
| any | 1,024 elements | 1,647.0 | 153.5 | 10.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 600.0 | 10.83× faster |
| nansum | 3 elements, finite/NaN | 2,321.0 | 212.5 | 10.92× faster |
| cos | 1,024 elements | 4,423.8 | 403.5 | 10.96× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 550.0 | 11.09× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| mean | 3 elements | 1,653.0 | 148.5 | 11.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,510.0 | 760.0 | 11.20× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,140.0 | 280.0 | 11.21× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,854.5 | 1,642.5 | 11.48× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 600.0 | 11.58× faster |
| fabs | 1,024 elements | 2,735.5 | 234.5 | 11.67× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,305.0 | 1,030.0 | 11.95× faster |
| mean method: out | 512 × 4 × 3, float64 | 25,895.0 | 2,090.0 | 12.39× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 25,885.0 | 2,080.0 | 12.44× faster |
| determinant | 3 × 3 | 1,527.0 | 122.4 | 12.48× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,780.0 | 220.0 | 12.64× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 26,335.0 | 2,060.0 | 12.78× faster |
| mean function: out | 512 × 4 × 3, float64 | 26,280.0 | 2,050.0 | 12.82× faster |
| linalg.det | 3 × 3 | 1,579.5 | 122.9 | 12.85× faster |
| normalize | 3 elements | 1,206.3 | 93.6 | 12.89× faster |
| Output reuse: var | 8 × 3, float64 | 5,605.0 | 430.0 | 13.03× faster |
| 3D vector normalization | pre-existing rows | 1,173.5 | 89.7 | 13.08× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,260.0 | 2,130.0 | 13.27× faster |
| 2D vector normalization | pre-existing rows | 1,174.9 | 88.0 | 13.35× faster |
| Output reuse: std | 8 × 3, float64 | 5,900.0 | 440.0 | 13.41× faster |
| linspace | 3 elements | 2,549.5 | 185.0 | 13.78× faster |
| random.randint | 3 elements | 2,747.5 | 198.0 | 13.88× faster |
| unique: return counts | 8 elements | 5,150.0 | 370.0 | 13.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,605.0 | 2,090.0 | 14.17× faster |
| argwhere | 3 elements | 1,539.7 | 108.0 | 14.26× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,630.0 | 2,140.0 | 14.31× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,765.0 | 600.0 | 14.61× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,730.0 | 390.0 | 14.69× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,075.0 | 2,100.0 | 14.80× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,920.0 | 530.0 | 14.94× faster |
| sum method: out | 512 × 4 × 3, float64 | 24,630.0 | 1,640.0 | 15.02× faster |
| Arguments: unique equal nan | 8 elements | 5,310.0 | 350.0 | 15.17× faster |
| Array protocol: contains | 3 int64 elements | 1,013.6 | 66.5 | 15.24× faster |
| tile | 3 elements | 1,999.0 | 130.5 | 15.32× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 24,240.0 | 1,580.0 | 15.34× faster |
| nanmin | 3 elements, finite/NaN | 1,720.5 | 108.0 | 15.93× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,090.0 | 380.0 | 16.03× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,325.0 | 1,625.0 | 16.20× faster |
| sum function: out | 512 × 4 × 3, float64 | 24,845.0 | 1,530.0 | 16.24× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,130.0 | 500.0 | 16.26× faster |
| Arguments: unique options | 8 elements | 9,130.0 | 560.0 | 16.30× faster |
| roll | 3 elements | 4,819.5 | 292.0 | 16.51× faster |
| Arguments: var correction | 8 × 3, float64 | 5,715.1 | 345.0 | 16.57× faster |
| Arguments: std correction | 8 × 3, float64 | 6,040.0 | 350.0 | 17.26× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,990.0 | 340.0 | 17.62× faster |
| nanmax | 3 elements, finite/NaN | 2,680.0 | 149.5 | 17.93× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,715.0 | 310.0 | 18.44× faster |
| unique | 1,024 elements | 8,655.6 | 456.5 | 18.96× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,275.0 | 800.0 | 20.34× faster |
| unique | 3 elements | 5,000.0 | 210.4 | 23.76× faster |
| unique: axis=0, return counts | 512 × 2 | 140,330.0 | 4,300.0 | 32.63× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,920.0 | 4,530.0 | 32.65× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,590.0 | 620.0 | 33.21× faster |
| std | 3 elements | 5,680.5 | 170.5 | 33.32× faster |
| unique: axis=0, return index | 8 × 2 | 17,010.0 | 510.0 | 33.35× faster |
| isclose | 3 elements | 8,425.5 | 245.5 | 34.32× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,910.0 | 630.0 | 34.78× faster |
| unique: axis=0, return index | 512 × 2 | 147,360.0 | 4,055.0 | 36.34× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,585.0 | 4,980.0 | 37.67× faster |
| unique: axis=0, return counts | 8 × 2 | 18,435.0 | 480.0 | 38.41× faster |
| var | 3 elements | 4,916.5 | 117.5 | 41.84× faster |
| allclose | 3 elements | 9,629.5 | 143.5 | 67.10× faster |
| cross | 3 elements | 11,145.0 | 92.6 | 120.36× faster |
| 3D vector cross product | pre-existing rows | 11,358.0 | 92.3 | 123.06× faster |
| Array protocol: repr | 3 int64 elements | 13,722.0 | 103.7 | 132.32× faster |
| coplanar | 4 points | 13,625.0 | 51.0 | 267.16× faster |
| coplanar | 1,024 points | 706,106.0 | 1,063.0 | 664.26× faster |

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
