# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 13:04 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1974/1997**
Median nvarray vs NumPy: **2.16× faster** · Average nvarray vs NumPy: **3.64× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 426.5 | 796.0 | 1.87× slower |
| Array method: min **NumPy wins** | 1,024 elements | 457.2 | 839.9 | 1.84× slower |
| fmin **NumPy wins** | 1,024 elements | 455.0 | 833.5 | 1.83× slower |
| Array method: max **NumPy wins** | 1,024 elements | 488.7 | 885.4 | 1.81× slower |
| fmax **NumPy wins** | 1,024 elements | 463.0 | 825.5 | 1.78× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,217.7 | 2,113.0 | 1.74× slower |
| maximum **NumPy wins** | 1,024 elements | 435.7 | 672.3 | 1.54× slower |
| minimum **NumPy wins** | 1,024 elements | 435.5 | 646.8 | 1.49× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,370.6 | 2,021.5 | 1.47× slower |
| divide **NumPy wins** | 1,024 elements | 463.2 | 650.2 | 1.40× slower |
| true divide **NumPy wins** | 1,024 elements | 498.2 | 680.9 | 1.37× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 800.0 | 1,090.0 | 1.36× slower |
| ptp **NumPy wins** | 1,024 elements | 1,561.0 | 2,047.5 | 1.31× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 870.0 | 1,090.0 | 1.25× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 870.0 | 1,080.0 | 1.24× slower |
| sqrt **NumPy wins** | 1,024 elements | 574.5 | 704.8 | 1.23× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 860.0 | 1,020.0 | 1.19× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 865.0 | 1,020.0 | 1.18× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.0 | 69.5 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.6 | 1.00× slower |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 959.9 | 1.00× faster |
| Array method: tolist | 3 elements | 127.2 | 127.1 | 1.00× faster |
| Array protocol: len | 1,024 int64 elements | 53.5 | 53.4 | 1.00× faster |
| sqrt out | 512 elements | 470.0 | 460.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 9,800.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,600.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 9,300.5 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 9,680.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 213.9 | 204.1 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,215.0 | 15,329.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 9,100.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 88,307.8 | 82,349.4 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,602.9 | 68,111.9 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,500.0 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 70,959.4 | 64,967.4 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 267.7 | 243.4 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,500.0 | 1.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 2,700.0 | 1.11× faster |
| Array method: transpose | 3 elements | 189.5 | 170.5 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.9 | 87.0 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,950.0 | 8,900.0 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| bincount | 1,024 elements | 1,246.0 | 1,112.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,947.4 | 51,511.9 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,450.0 | 8,400.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,110.1 | 11,620.1 | 1.13× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,290.0 | 11,750.1 | 1.13× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 380.0 | 1.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,860.0 | 1.13× faster |
| zeros | 1,024 elements | 199.7 | 174.6 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,300.0 | 1.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,650.0 | 6,679.9 | 1.15× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 8,700.0 | 1.15× faster |
| Arguments: bincount weights | 512 elements | 945.0 | 820.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 180.5 | 156.5 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| logical and | 1,024 elements | 751.6 | 648.1 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.5 | 2,400.0 | 1.17× faster |
| interp | 1,024 elements | 3,332.5 | 2,854.5 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 2,600.0 | 1.17× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,250.0 | 1.18× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 730.0 | 1.18× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 730.0 | 1.18× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 10,100.0 | 1.18× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,600.0 | 3,900.0 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,200.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.0 | 120.0 | 1.18× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Array method: tolist.rows | 3 × 3 float64 | 224.0 | 188.5 | 1.19× faster |
| sign | 1,024 elements | 753.8 | 634.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 2,600.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 2,600.0 | 1.19× faster |
| power | 1,024 elements | 6,812.5 | 5,707.2 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 2,300.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,150.0 | 10,100.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 9,120.0 | 1.21× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,750.1 | 11,370.0 | 1.21× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 380.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,850.0 | 2,350.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: ravel | 3 elements | 114.1 | 93.7 | 1.22× faster |
| pow | 1,024 elements | 6,835.6 | 5,603.8 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 5,669.9 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 390.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,682.5 | 1,360.5 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 167.8 | 135.0 | 1.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,250.0 | 1.24× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 790.0 | 1.25× faster |
| exp | 1,024 elements | 3,165.0 | 2,520.0 | 1.26× faster |
| amax | 1,024 elements | 1,022.1 | 812.3 | 1.26× faster |
| right shift | 1,024 elements | 540.8 | 428.4 | 1.26× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,050.0 | 4,000.0 | 1.26× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 2,650.0 | 1.26× faster |
| Array method: ravel | 1,024 elements | 119.4 | 94.2 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,600.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 780.0 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,695.1 | 20,225.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,080.1 | 21,310.1 | 1.27× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,200.0 | 1.27× faster |
| amin | 1,024 elements | 1,074.5 | 843.0 | 1.27× faster |
| add | 1,024 elements | 437.2 | 342.8 | 1.28× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 4,515.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| floor | 1,024 elements | 375.0 | 291.0 | 1.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.7 | 171.9 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 240.0 | 1.29× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 990.0 | 1.29× faster |
| arctan | 1,024 elements | 3,521.0 | 2,712.5 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,900.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| nvarray | 3 elements | 129.1 | 98.5 | 1.31× faster |
| multiply | 1,024 elements | 427.9 | 326.4 | 1.31× faster |
| unique | 1,024 elements | 8,639.1 | 6,571.4 | 1.31× faster |
| ceil | 1,024 elements | 381.7 | 289.8 | 1.32× faster |
| random.rand | 1,024 elements | 3,797.5 | 2,882.0 | 1.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 290.0 | 220.0 | 1.32× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,600.5 | 8,800.0 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 930.0 | 700.0 | 1.33× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,305.1 | 20,545.1 | 1.33× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 8,800.0 | 1.33× faster |
| arange | 1,024 elements | 619.7 | 464.9 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,160.2 | 20,300.1 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,110.1 | 20,245.1 | 1.34× faster |
| empty | 1,024 elements | 149.7 | 111.6 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,255.1 | 20,230.0 | 1.35× faster |
| operator.right shift | 1,024 elements | 577.3 | 428.4 | 1.35× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| hypot | 1,024 elements | 4,224.0 | 3,120.0 | 1.35× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,460.1 | 20,215.1 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,390.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,500.0 | 1.36× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,980.1 | 21,270.1 | 1.36× faster |
| integer floor divide | 1,024 elements, int64 | 1,194.5 | 869.4 | 1.37× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.5 | 2,000.0 | 1.38× faster |
| isfinite | 1,024 elements | 351.5 | 255.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 2,500.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| square | 1,024 elements | 391.5 | 283.5 | 1.38× faster |
| trunc | 1,024 elements | 401.0 | 290.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| Output reuse: round | 512 × 3, float64 | 970.0 | 700.0 | 1.39× faster |
| rint | 1,024 elements | 390.0 | 280.5 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,150.0 | 8,000.0 | 1.39× faster |
| Output reuse: divmod | 8 × 3, float64 | 795.0 | 570.0 | 1.39× faster |
| integer operator.negative | 1,024 elements, int64 | 373.0 | 266.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: invert | 512 × 3, int64 | 560.0 | 400.0 | 1.40× faster |
| random.seed | seed value | 1,335.5 | 951.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 710.0 | 505.0 | 1.41× faster |
| Output reuse: clip | 512 × 3, float64 | 1,835.0 | 1,305.0 | 1.41× faster |
| count nonzero | 1,024 elements | 535.5 | 380.5 | 1.41× faster |
| nvarray | 1,024 elements | 204.0 | 144.8 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,850.0 | 7,700.0 | 1.41× faster |
| where(condition): 1d | 8 elements | 310.0 | 220.0 | 1.41× faster |
| zeros | 3 elements | 129.0 | 91.3 | 1.41× faster |
| log2 | 1,024 elements | 3,658.5 | 2,587.0 | 1.41× faster |
| absolute | 1,024 elements | 375.4 | 265.4 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,455.0 | 5,270.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 8,400.0 | 1.42× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,235.0 | 870.0 | 1.42× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,280.0 | 1,605.0 | 1.42× faster |
| isinf | 1,024 elements | 360.5 | 253.5 | 1.42× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 400.0 | 1.43× faster |
| integer divmod | 1,024 elements, int64 | 1,895.1 | 1,329.0 | 1.43× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,453.6 | 1,018.0 | 1.43× faster |
| abs | 1,024 elements | 376.1 | 263.3 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,050.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| empty | 3 elements | 124.9 | 87.4 | 1.43× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,390.0 | 970.0 | 1.43× faster |
| flip | 3 elements | 345.5 | 241.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 7,600.0 | 1.43× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 3,845.0 | 1.44× faster |
| log | 1,024 elements | 3,615.0 | 2,515.5 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| Array method: reshape | 3 elements | 167.3 | 115.9 | 1.44× faster |
| isnan | 1,024 elements | 368.5 | 255.0 | 1.45× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,425.0 | 1.45× faster |
| integer operator.less | 1,024 elements, int64 | 415.2 | 286.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| logical xor | 1,024 elements | 903.0 | 620.0 | 1.46× faster |
| rad2deg | 3 elements | 215.2 | 147.6 | 1.46× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,400.0 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 610.0 | 1.46× faster |
| subtract | 1,024 elements | 493.1 | 337.5 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 260.0 | 1.46× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 280.0 | 1.46× faster |
| argmax | 1,024 elements | 1,057.5 | 720.0 | 1.47× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 3,790.0 | 1.47× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,295.0 | 3,600.0 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,213.9 | 825.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| concatenate | 3 elements | 391.0 | 265.0 | 1.48× faster |
| operator.divmod | 1,024 elements | 1,894.2 | 1,283.6 | 1.48× faster |
| logical not | 1,024 elements | 668.5 | 452.8 | 1.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 730.0 | 1.48× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,204.9 | 4,190.0 | 1.48× faster |
| negative | 1,024 elements | 394.0 | 265.7 | 1.48× faster |
| integer greater equal | 1,024 elements, int64 | 454.1 | 306.2 | 1.48× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 3,949.9 | 1.48× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,750.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,669.9 | 2,470.0 | 1.49× faster |
| array | 3 elements | 219.4 | 147.6 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 685.0 | 460.0 | 1.49× faster |
| divmod | 1,024 elements | 5,675.0 | 3,809.3 | 1.49× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,650.5 | 7,800.0 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,340.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 8,400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 435.0 | 290.0 | 1.50× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 200.0 | 1.50× faster |
| concatenate | 1,024 elements | 690.0 | 459.5 | 1.50× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,763.2 | 1,836.6 | 1.50× faster |
| integer operator.less equal | 1,024 elements, int64 | 420.3 | 278.8 | 1.51× faster |
| radians | 3 elements | 220.5 | 146.1 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 1,940.0 | 1.51× faster |
| integer maximum | 1,024 elements, int64 | 486.7 | 322.1 | 1.51× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 430.0 | 1.51× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,230.0 | 1.51× faster |
| integer mod | 1,024 elements, int64 | 1,726.6 | 1,141.4 | 1.51× faster |
| integer operator.greater | 1,024 elements, int64 | 416.1 | 274.5 | 1.52× faster |
| greater equal | 1,024 elements | 402.8 | 265.2 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,170.0 | 4,060.0 | 1.52× faster |
| Output reuse: log | 8 × 3, float64 | 365.0 | 240.0 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 413.0 | 271.4 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 397.5 | 261.1 | 1.52× faster |
| fromiter | 1,024 elements | 14,403.5 | 9,461.0 | 1.52× faster |
| deg2rad | 3 elements | 225.1 | 147.8 | 1.52× faster |
| integer less | 1,024 elements, int64 | 418.2 | 274.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 8,400.0 | 1.52× faster |
| pow | 3 elements | 266.6 | 174.9 | 1.52× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,235.0 | 810.0 | 1.52× faster |
| float64 | scalar 3 | 123.5 | 81.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,180.0 | 4,050.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,135.0 | 4,664.9 | 1.53× faster |
| sin out | 512 elements | 2,250.0 | 1,470.0 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 2,150.0 | 1.53× faster |
| round.decimals | 1,024 elements | 2,120.5 | 1,381.5 | 1.53× faster |
| atleast 1d | 1,024 elements | 207.5 | 135.0 | 1.54× faster |
| squeeze | 1 × 3 | 237.5 | 154.5 | 1.54× faster |
| float64 | scalar 1,024 | 123.0 | 80.0 | 1.54× faster |
| mod | 1,024 elements | 4,877.5 | 3,170.8 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| remainder | 3 elements | 258.0 | 167.6 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,600.0 | 1.54× faster |
| less equal | 1,024 elements | 405.1 | 262.7 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,200.0 | 1.55× faster |
| equal | 1,024 elements | 400.3 | 258.8 | 1.55× faster |
| degrees | 3 elements | 218.7 | 141.2 | 1.55× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 510.0 | 1.55× faster |
| Array method: astype | 1,024 elements | 453.6 | 292.8 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 2,000.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 438.8 | 282.5 | 1.55× faster |
| atleast 1d | 3 elements | 210.5 | 135.5 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| flip | 1,024 elements | 363.0 | 233.0 | 1.56× faster |
| Array method: copy | 3 elements | 178.5 | 114.5 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| mod | 3 elements | 254.4 | 162.9 | 1.56× faster |
| arcsin | 1,024 elements | 4,148.0 | 2,655.0 | 1.56× faster |
| less | 1,024 elements | 430.0 | 275.2 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,400.0 | 6,650.5 | 1.56× faster |
| indices | 32 × 32 | 2,337.0 | 1,493.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,400.0 | 6,000.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 6,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 185.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| floor divide | 1,024 elements | 4,923.0 | 3,131.9 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,750.5 | 6,200.0 | 1.57× faster |
| around.decimals | 1,024 elements | 2,129.0 | 1,352.5 | 1.57× faster |
| Array method: copy | 1,024 elements | 310.6 | 197.3 | 1.57× faster |
| add | 3 elements | 242.1 | 153.6 | 1.58× faster |
| take | 1,024 elements | 1,332.5 | 845.0 | 1.58× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| integer remainder | 1,024 elements, int64 | 1,706.8 | 1,080.9 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 4,470.0 | 1.58× faster |
| left shift | 1,024 elements | 524.5 | 331.3 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| subtract | 3 elements | 258.7 | 163.2 | 1.59× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,720.6 | 1,084.8 | 1.59× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,650.0 | 2,300.0 | 1.59× faster |
| multiply | 3 elements | 254.7 | 160.4 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| arctan2 | 1,024 elements | 8,825.9 | 5,551.3 | 1.59× faster |
| iterable | 1,024 elements | 117.0 | 73.5 | 1.59× faster |
| var | 1,024 elements | 5,573.5 | 3,498.5 | 1.59× faster |
| iterable | 3 elements | 116.5 | 73.0 | 1.60× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 2,600.0 | 1.60× faster |
| log1p | 1,024 elements | 5,004.0 | 3,128.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,250.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 225.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| Array method: flatten | 3 elements | 176.1 | 109.5 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 420.1 | 261.2 | 1.61× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,950.5 | 6,800.0 | 1.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 490.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 7,250.5 | 1.61× faster |
| greater | 1,024 elements | 429.5 | 265.8 | 1.62× faster |
| var | 3 elements | 4,739.5 | 2,932.0 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 290.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer add | 1,024 elements, int64 | 459.1 | 282.3 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 482.5 | 296.2 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 427.6 | 262.3 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,650.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,650.0 | 6,500.0 | 1.64× faster |
| Array method: flatten | 1,024 elements | 324.1 | 197.7 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| random.uniform | 1,024 elements | 4,805.5 | 2,919.5 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 6,500.0 | 1.65× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 850.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| Output reuse: rint | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| remainder | 1,024 elements | 5,132.6 | 3,111.8 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 230.0 | 1.65× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 380.0 | 230.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| integer operator.absolute | 1,024 elements, int64 | 455.3 | 274.9 | 1.66× faster |
| 2D vector addition | pre-existing rows | 264.6 | 159.7 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 4,410.0 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| operator.left shift | 1,024 elements | 526.2 | 315.6 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,395.0 | 9,219.9 | 1.67× faster |
| integer abs | 1,024 elements, int64 | 462.6 | 275.6 | 1.68× faster |
| logical or | 1,024 elements | 751.7 | 447.6 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,630.0 | 970.0 | 1.68× faster |
| Output reuse: tan | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| bincount | 3 elements | 240.5 | 143.0 | 1.68× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 482.4 | 286.8 | 1.68× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| integer not equal | 1,024 elements, int64 | 465.6 | 275.9 | 1.69× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 355.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.5 | 1.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,300.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 2,300.0 | 1.70× faster |
| integer operator.add | 1,024 elements, int64 | 501.1 | 295.5 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 3,780.0 | 1.70× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 750.0 | 1.71× faster |
| not equal | 1,024 elements | 444.0 | 260.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,130.0 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 607.2 | 355.4 | 1.71× faster |
| bitwise and | 1,024 elements | 489.6 | 286.5 | 1.71× faster |
| bitwise xor | 1,024 elements | 502.6 | 293.7 | 1.71× faster |
| fabs | 3 elements | 232.0 | 135.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 175.0 | 1.71× faster |
| integer operator.invert | 1,024 elements, int64 | 450.5 | 262.7 | 1.71× faster |
| floor divide | 3 elements | 257.1 | 149.9 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 640.0 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 522.9 | 304.0 | 1.72× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,060.5 | 11,072.5 | 1.72× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 1,800.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Array method: all | 1,024 elements | 828.2 | 479.1 | 1.73× faster |
| 2D vector component-wise multiplication | pre-existing rows | 277.7 | 160.4 | 1.73× faster |
| 3D vector addition | pre-existing rows | 279.2 | 161.2 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| Output reuse: negative | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| integer negative | 1,024 elements, int64 | 490.3 | 282.5 | 1.74× faster |
| integer absolute | 1,024 elements, int64 | 461.1 | 265.5 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| power | 3 elements | 289.8 | 166.8 | 1.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 4,200.0 | 1.74× faster |
| bitwise invert | 1,024 elements | 465.2 | 266.3 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: expm1 | 8 × 3, float64 | 385.0 | 220.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.5 | 2,200.0 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 633.9 | 361.6 | 1.75× faster |
| bitwise or | 1,024 elements | 532.9 | 303.9 | 1.75× faster |
| copysign | 3 elements | 259.0 | 147.5 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 495.9 | 282.4 | 1.76× faster |
| Array protocol: unpickle | 3 int64 elements | 2,657.7 | 1,513.2 | 1.76× faster |
| invert | 1,024 elements | 469.2 | 266.8 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| bitwise not | 1,024 elements | 483.2 | 274.7 | 1.76× faster |
| frombuffer.writable | 3 elements | 183.5 | 104.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.5 | 2,200.0 | 1.77× faster |
| vecdot | 1,024 elements | 867.0 | 489.0 | 1.77× faster |
| 2D vector subtraction | pre-existing rows | 270.2 | 152.3 | 1.77× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| operator.xor | 1,024 elements | 509.6 | 286.7 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,330.0 | 4,120.0 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 3,260.0 | 1.79× faster |
| fromiter | 3 elements | 457.0 | 255.5 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 950.0 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 468.6 | 261.6 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,450.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,591.9 | 2,554.2 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 450.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| fmax | 3 elements | 265.5 | 147.5 | 1.80× faster |
| log10 | 1,024 elements | 5,255.0 | 2,916.5 | 1.80× faster |
| integer divmod | 3 elements, int64 | 536.9 | 297.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| true divide | 3 elements | 236.4 | 130.6 | 1.81× faster |
| logical xor | 3 elements | 256.0 | 141.4 | 1.81× faster |
| integer true divide | 1,024 elements, int64 | 1,212.2 | 666.9 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,100.0 | 7,200.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 6,700.0 | 1.82× faster |
| fmin | 3 elements | 265.0 | 145.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 493.9 | 271.1 | 1.82× faster |
| expm1 | 1,024 elements | 3,859.5 | 2,117.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,700.0 | 1.82× faster |
| argmin | 1,024 elements | 1,052.0 | 576.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,225.0 | 670.0 | 1.83× faster |
| trunc | 3 elements | 240.5 | 131.5 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 6,500.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 27,915.2 | 15,220.0 | 1.83× faster |
| logical or | 3 elements | 246.5 | 134.3 | 1.84× faster |
| 3D vector subtraction | pre-existing rows | 280.2 | 152.6 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,250.0 | 1.84× faster |
| signbit | 1,024 elements | 330.5 | 179.5 | 1.84× faster |
| sqrt out | 8 elements | 295.0 | 160.0 | 1.84× faster |
| Arguments: tobytes order | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 6,450.5 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| frombuffer.writable | 1,024 elements | 192.0 | 104.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 6,000.0 | 1.85× faster |
| operator.divmod | 3 elements | 565.9 | 305.1 | 1.85× faster |
| 3D vector component-wise multiplication | pre-existing rows | 286.6 | 154.4 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 5,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| ndim | 3 elements | 169.0 | 90.5 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,400.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 3,150.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,570.1 | 4,040.0 | 1.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,015.1 | 16,010.1 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,200.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| square | 3 elements | 238.5 | 127.0 | 1.88× faster |
| Output reuse: equal | 512 × 3, float64 | 639.9 | 340.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,300.0 | 1.88× faster |
| bitwise or | 3 elements | 240.6 | 127.6 | 1.89× faster |
| empty like | 3 elements | 207.5 | 110.0 | 1.89× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,891.0 | 10,516.5 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,950.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| Array method: astype | 3 elements | 221.4 | 116.5 | 1.90× faster |
| integer divide | 1,024 elements, int64 | 1,206.4 | 633.8 | 1.90× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.5 | 6,300.0 | 1.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 335.0 | 1.91× faster |
| ndim | 1,024 elements | 171.0 | 89.5 | 1.91× faster |
| expm1 | 3 elements | 239.0 | 125.0 | 1.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 1,260.0 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 6,350.0 | 1.91× faster |
| divide | 3 elements | 249.1 | 130.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,100.0 | 3,700.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| integer greater | 3 elements, int64 | 241.6 | 125.5 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,350.0 | 1,220.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 700.0 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 140.0 | 1.93× faster |
| ceil | 3 elements | 218.8 | 113.3 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| integer power | 3 elements, int64 | 240.4 | 124.3 | 1.93× faster |
| integer pow | 1,024 elements, int64 | 1,491.3 | 770.8 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 6,200.0 | 1.94× faster |
| atleast 2d | 3 elements | 376.5 | 194.5 | 1.94× faster |
| logical and | 3 elements | 246.0 | 126.9 | 1.94× faster |
| atleast 2d | 1,024 elements | 395.5 | 204.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| rint | 3 elements | 234.0 | 120.5 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,229.4 | 632.4 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 6,100.0 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,507.2 | 772.1 | 1.95× faster |
| Output reuse: greater | 512 × 3, float64 | 645.0 | 330.0 | 1.95× faster |
| maximum | 3 elements | 244.2 | 124.9 | 1.96× faster |
| prod | 1,024 elements | 2,550.5 | 1,304.0 | 1.96× faster |
| array split | 1,024 elements | 5,012.0 | 2,560.0 | 1.96× faster |
| hypot | 3 elements | 244.6 | 124.7 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,581.9 | 805.5 | 1.96× faster |
| exp | 3 elements | 241.0 | 122.5 | 1.97× faster |
| arctan2 | 3 elements | 270.9 | 137.2 | 1.97× faster |
| arange | 3 elements | 285.4 | 144.5 | 1.98× faster |
| integer less equal | 3 elements, int64 | 252.6 | 127.8 | 1.98× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 4,700.0 | 1.98× faster |
| floor | 3 elements | 217.2 | 109.6 | 1.98× faster |
| integer pow | 3 elements, int64 | 238.8 | 120.3 | 1.99× faster |
| integer equal | 3 elements, int64 | 254.1 | 127.9 | 1.99× faster |
| integer not equal | 3 elements, int64 | 253.8 | 127.6 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,950.0 | 5,500.0 | 1.99× faster |
| log2 | 3 elements | 242.0 | 121.5 | 1.99× faster |
| arcsin | 3 elements | 242.0 | 121.5 | 1.99× faster |
| log | 3 elements | 243.0 | 122.0 | 1.99× faster |
| interp.periodic | 1,024 elements | 24,965.5 | 12,530.0 | 1.99× faster |
| bitwise xor | 3 elements | 252.8 | 126.6 | 2.00× faster |
| integer less | 3 elements, int64 | 253.4 | 126.8 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,750.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 5,500.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 510.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 580.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| array split | 3 elements | 4,051.0 | 2,024.0 | 2.00× faster |
| integer floor divide | 3 elements, int64 | 252.0 | 125.9 | 2.00× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,330.0 | 4,160.0 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,189.9 | 592.9 | 2.01× faster |
| bitwise and | 3 elements | 242.5 | 120.7 | 2.01× faster |
| diagonal | 32 × 32 | 531.0 | 264.0 | 2.01× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 645.0 | 320.0 | 2.02× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 465.0 | 230.0 | 2.02× faster |
| cos | 3 elements | 229.1 | 113.2 | 2.02× faster |
| log10 | 3 elements | 246.0 | 121.5 | 2.02× faster |
| signbit | 3 elements | 237.0 | 117.0 | 2.03× faster |
| diagonal | 1 × 3 | 529.5 | 261.0 | 2.03× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,910.1 | 15,230.0 | 2.03× faster |
| split | 1,024 elements | 5,184.5 | 2,554.0 | 2.03× faster |
| 3D vector component-wise division | pre-existing rows | 257.2 | 126.6 | 2.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 3,729.9 | 2.03× faster |
| Array protocol: pickle | 3 int64 elements | 3,762.4 | 1,849.9 | 2.03× faster |
| tan | 3 elements | 221.3 | 108.7 | 2.04× faster |
| log1p | 3 elements | 247.5 | 121.5 | 2.04× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 369.0 | 181.0 | 2.04× faster |
| arctan | 3 elements | 243.0 | 119.0 | 2.04× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,600.0 | 4,700.0 | 2.04× faster |
| greater equal | 3 elements | 247.4 | 121.1 | 2.04× faster |
| invert | 3 elements | 213.9 | 104.6 | 2.04× faster |
| logical not | 3 elements | 216.6 | 105.6 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| less | 3 elements | 253.1 | 123.2 | 2.05× faster |
| integer maximum | 3 elements, int64 | 269.0 | 130.9 | 2.06× faster |
| minimum | 3 elements | 257.5 | 125.2 | 2.06× faster |
| operator.floordiv | 3 elements | 262.0 | 127.3 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.0 | 340.0 | 2.06× faster |
| integer add | 3 elements, int64 | 241.0 | 116.8 | 2.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,015.2 | 16,000.1 | 2.06× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| arccos | 3 elements | 229.2 | 110.7 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,350.5 | 2.07× faster |
| integer mod | 3 elements, int64 | 255.4 | 123.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D vector component-wise division | pre-existing rows | 260.2 | 125.2 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.0 | 730.0 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 267.9 | 128.6 | 2.08× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,920.0 | 920.0 | 2.09× faster |
| integer remainder | 3 elements, int64 | 253.8 | 121.5 | 2.09× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,850.0 | 2,800.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.6 | 127.0 | 2.09× faster |
| fmin.different | 3 elements | 238.5 | 114.0 | 2.09× faster |
| copy | 1,024 elements | 498.5 | 238.0 | 2.09× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,530.0 | 730.0 | 2.10× faster |
| where | 1,024 elements | 1,072.8 | 511.4 | 2.10× faster |
| equal | 3 elements | 260.0 | 123.9 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,950.5 | 7,600.0 | 2.10× faster |
| operator.xor | 3 elements | 267.1 | 127.2 | 2.10× faster |
| Output reuse: multiply | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| isfinite | 3 elements | 243.5 | 115.5 | 2.11× faster |
| sign | 3 elements | 226.2 | 107.1 | 2.11× faster |
| left shift | 3 elements | 253.8 | 120.1 | 2.11× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,650.0 | 2,200.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 6,100.0 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 3,400.0 | 2.12× faster |
| isnan | 3 elements | 246.0 | 116.0 | 2.12× faster |
| integer multiply | 3 elements, int64 | 247.5 | 116.7 | 2.12× faster |
| sinh | 3 elements | 253.5 | 119.5 | 2.12× faster |
| Output reuse: take | 512 × 3, float64 | 2,080.0 | 980.0 | 2.12× faster |
| less equal | 3 elements | 260.3 | 122.6 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| bitwise not | 3 elements | 213.6 | 100.5 | 2.13× faster |
| right shift | 3 elements | 254.7 | 119.8 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,550.0 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,500.0 | 2.13× faster |
| isinf | 3 elements | 244.0 | 114.5 | 2.13× faster |
| arcsinh | 3 elements | 257.0 | 120.5 | 2.13× faster |
| frombuffer | 1,024 elements | 220.0 | 103.0 | 2.14× faster |
| integer subtract | 3 elements, int64 | 246.1 | 115.2 | 2.14× faster |
| sin | 3 elements | 230.7 | 107.9 | 2.14× faster |
| not equal | 3 elements | 260.5 | 121.8 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,700.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 840.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.5 | 1,400.0 | 2.14× faster |
| integer operator.power | 3 elements, int64 | 264.1 | 123.2 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 6,900.0 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,800.0 | 6,900.0 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 7,500.0 | 2.15× faster |
| greater | 3 elements | 259.0 | 120.5 | 2.15× faster |
| integer operator.greater | 3 elements, int64 | 264.2 | 122.9 | 2.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| column stack | 1,024 elements | 1,706.5 | 792.0 | 2.15× faster |
| frombuffer | 3 elements | 221.0 | 102.5 | 2.16× faster |
| normalize | 1,024 elements | 1,978.6 | 917.4 | 2.16× faster |
| integer operator.not equal | 3 elements, int64 | 262.5 | 121.7 | 2.16× faster |
| bitwise invert | 3 elements | 214.9 | 99.6 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 376.0 | 173.9 | 2.16× faster |
| integer operator.less equal | 3 elements, int64 | 263.5 | 121.8 | 2.16× faster |
| isscalar | 1,024 elements | 535.5 | 247.5 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,175.0 | 540.0 | 2.18× faster |
| squeeze | 1 × 16 × 64 | 235.0 | 108.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| integer positive | 3 elements, int64 | 226.5 | 103.9 | 2.18× faster |
| integer operator.multiply | 3 elements, int64 | 266.5 | 122.1 | 2.18× faster |
| positive | 3 elements | 216.8 | 99.1 | 2.19× faster |
| size | 1,024 elements | 207.0 | 94.5 | 2.19× faster |
| copy | 3 elements | 320.0 | 146.0 | 2.19× faster |
| integer minimum | 3 elements, int64 | 278.5 | 127.0 | 2.19× faster |
| Output reuse: vecdot | 8 × 3, float64 | 680.0 | 310.0 | 2.19× faster |
| isscalar | 3 elements | 548.0 | 249.5 | 2.20× faster |
| empty like | 1,024 elements | 234.0 | 106.5 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer operator.remainder | 3 elements, int64 | 259.9 | 118.1 | 2.20× faster |
| integer absolute | 3 elements, int64 | 216.1 | 98.0 | 2.21× faster |
| size | 3 elements | 209.5 | 95.0 | 2.21× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 4,300.0 | 2.21× faster |
| operator.left shift | 3 elements | 269.1 | 121.7 | 2.21× faster |
| integer abs | 3 elements, int64 | 214.9 | 97.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| Output reuse: fmax | 8 × 3, float64 | 435.0 | 195.0 | 2.23× faster |
| integer operator.bitwise and | 3 elements, int64 | 272.0 | 121.4 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,650.0 | 2.24× faster |
| result type | 3 elements | 166.2 | 74.1 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 275.0 | 122.4 | 2.25× faster |
| copysign | 1,024 elements | 702.5 | 312.5 | 2.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,745.0 | 2,110.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 4,300.0 | 2.26× faster |
| integer operator.greater equal | 3 elements, int64 | 280.0 | 124.1 | 2.26× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 1,950.0 | 2.26× faster |
| integer negative | 3 elements, int64 | 288.9 | 128.0 | 2.26× faster |
| 2D vector absolute value | pre-existing rows | 218.9 | 96.9 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| operator.right shift | 3 elements | 270.8 | 119.4 | 2.27× faster |
| integer positive | 1,024 elements, int64 | 440.6 | 193.7 | 2.27× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 180.0 | 2.28× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,120.0 | 930.0 | 2.28× faster |
| sqrt | 3 elements | 213.9 | 93.6 | 2.29× faster |
| integer operator.absolute | 3 elements, int64 | 230.9 | 100.6 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 5,000.0 | 2.30× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.5 | 2.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,200.0 | 2.31× faster |
| integer operator.equal | 3 elements, int64 | 279.8 | 121.1 | 2.31× faster |
| integer operator.add | 3 elements, int64 | 267.1 | 115.6 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,000.0 | 2.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 550.0 | 2.33× faster |
| absolute | 3 elements | 219.1 | 93.9 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.5 | 1,200.0 | 2.33× faster |
| abs | 3 elements | 229.9 | 98.4 | 2.34× faster |
| 3D vector absolute value | pre-existing rows | 219.1 | 93.5 | 2.34× faster |
| integer operator.invert | 3 elements, int64 | 241.8 | 103.1 | 2.35× faster |
| integer operator.positive | 3 elements, int64 | 231.9 | 98.7 | 2.35× faster |
| Array method: max | 3 elements | 368.6 | 156.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 550.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| split | 3 elements | 4,640.0 | 1,953.5 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 454.3 | 191.1 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| Array method: min | 3 elements | 357.1 | 149.5 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.5 | 900.0 | 2.39× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,700.0 | 710.0 | 2.39× faster |
| result type | 1,024 elements | 175.3 | 73.2 | 2.39× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| arcsinh | 1,024 elements | 6,871.0 | 2,860.0 | 2.40× faster |
| 3D vector unary plus | pre-existing rows | 237.3 | 98.7 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 4,350.0 | 2.41× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,680.0 | 3,180.0 | 2.42× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 310.0 | 2.42× faster |
| integer operator.subtract | 3 elements, int64 | 280.4 | 115.5 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.negative | 3 elements, int64 | 239.1 | 98.1 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,164.0 | 3,757.0 | 2.44× faster |
| negative | 3 elements | 228.3 | 93.5 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,520.1 | 1,030.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 630.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,755.0 | 710.0 | 2.47× faster |
| Output reuse: greater equal | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,590.0 | 640.0 | 2.48× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,095.0 | 440.0 | 2.49× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,170.0 | 870.0 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 245.4 | 98.3 | 2.50× faster |
| outer | 1,024 elements | 6,397.0 | 2,560.5 | 2.50× faster |
| Array method: prod | 3 elements | 433.5 | 173.5 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,420.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.5 | 1,100.0 | 2.50× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 4,700.0 | 2.51× faster |
| column stack | 3 elements | 1,119.5 | 445.5 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 5,300.0 | 2.53× faster |
| round.decimals | 3 elements | 1,541.5 | 607.5 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 330.0 | 2.55× faster |
| squared distance | 1,024 elements | 1,266.2 | 497.3 | 2.55× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 5,300.0 | 2.55× faster |
| Arguments: unique equal nan | 512 elements | 7,370.0 | 2,890.0 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,075.0 | 810.0 | 2.56× faster |
| vstack | 1,024 elements | 1,684.5 | 657.0 | 2.56× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 4,700.0 | 2.57× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,100.0 | 2.59× faster |
| around.decimals | 3 elements | 1,544.0 | 594.5 | 2.60× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,150.5 | 3,900.0 | 2.60× faster |
| divmod | 3 elements | 543.8 | 208.7 | 2.61× faster |
| unravel index | 3 elements | 559.0 | 214.5 | 2.61× faster |
| full | 1,024 elements | 695.0 | 266.5 | 2.61× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 460.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,150.0 | 1,590.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.0 | 1,390.0 | 2.62× faster |
| bool | scalar 1,024 | 186.0 | 71.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 400.0 | 2.62× faster |
| sinh | 1,024 elements | 6,434.0 | 2,447.0 | 2.63× faster |
| shape | 3 elements | 193.5 | 73.5 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 1,024 elements | 192.5 | 73.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| clip | 1,024 elements | 1,627.4 | 615.3 | 2.64× faster |
| bool | scalar 3 | 188.0 | 71.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 3D vector negation | pre-existing rows | 250.0 | 94.3 | 2.65× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,535.0 | 3,969.9 | 2.65× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,300.0 | 2.65× faster |
| array equiv | 1,024 elements | 1,273.0 | 479.5 | 2.65× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 500.0 | 2.66× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,200.0 | 825.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| unravel index | 1,024 elements | 1,837.0 | 688.0 | 2.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,150.0 | 3,800.0 | 2.67× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,500.0 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 810.0 | 2.68× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 720.0 | 2.68× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,914.9 | 1,460.0 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,100.0 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 845.0 | 2.69× faster |
| nonzero | 3 elements | 434.5 | 161.5 | 2.69× faster |
| transpose | 1 × 3 | 308.5 | 114.5 | 2.69× faster |
| reshape | 1,024 elements | 530.0 | 196.5 | 2.70× faster |
| diag | 32 elements | 998.0 | 370.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| repeat | 1,024 elements | 2,086.0 | 768.5 | 2.71× faster |
| array equal | 1,024 elements | 1,089.0 | 401.0 | 2.72× faster |
| 2D vector negation | pre-existing rows | 249.7 | 91.8 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,960.0 | 720.0 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 300.0 | 2.73× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.5 | 750.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,450.0 | 4,550.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,750.0 | 2.74× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,140.0 | 414.9 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| sin | 1,024 elements | 4,008.8 | 1,455.9 | 2.75× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,750.0 | 3,900.0 | 2.76× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,800.0 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,800.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,000.0 | 1,800.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,950.5 | 4,300.0 | 2.78× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 600.0 | 2.78× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 4,200.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.5 | 4,300.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,700.0 | 2,400.0 | 2.79× faster |
| Arguments: reshape copy | 8 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 287.5 | 102.5 | 2.80× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 3,800.5 | 2.82× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 17,964.9 | 6,340.0 | 2.83× faster |
| stack | 1,024 elements | 1,783.3 | 628.0 | 2.84× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,905.0 | 670.0 | 2.84× faster |
| Arguments: interp period | 512 elements | 9,505.0 | 3,330.0 | 2.85× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,570.0 | 550.0 | 2.85× faster |
| diag | 3 elements | 788.5 | 276.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| vstack | 3 elements | 1,258.5 | 439.0 | 2.87× faster |
| ones | 1,024 elements | 810.0 | 282.1 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| nonzero | 1,024 elements | 2,418.5 | 838.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| count nonzero | 3 elements | 231.5 | 80.0 | 2.89× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,825.0 | 630.0 | 2.90× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 780.0 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| nanmin | 1,024 elements, finite/NaN | 1,788.5 | 615.5 | 2.91× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,781.0 | 612.0 | 2.91× faster |
| random.randint | 1,024 elements | 8,712.0 | 2,992.5 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.5 | 2,300.0 | 2.91× faster |
| Output reuse: sum | 512 × 3, float64 | 4,990.0 | 1,710.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 5,200.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Array method: any | 3 elements | 723.5 | 247.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.5 | 700.0 | 2.93× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,315.0 | 2.94× faster |
| transpose | 16 × 64 | 331.5 | 112.5 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| eye | 32 × 32 | 1,005.5 | 341.0 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 480.0 | 2.96× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,280.1 | 770.0 | 2.96× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,150.0 | 2.98× faster |
| all | 1,024 elements | 1,336.7 | 447.3 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 3,800.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Array method: sum | 1,024 elements | 517.9 | 172.4 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,550.0 | 2,500.0 | 3.02× faster |
| array equiv | 3 elements | 1,045.5 | 346.0 | 3.02× faster |
| tan | 1,024 elements | 4,411.5 | 1,459.9 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,150.0 | 3.02× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,430.1 | 7,088.1 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,050.0 | 2,000.0 | 3.02× faster |
| isneginf | 1,024 elements | 1,103.0 | 364.5 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,950.0 | 3.03× faster |
| Output reuse: std | 512 × 3, float64 | 14,960.0 | 4,930.0 | 3.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| int64 | scalar 3 | 213.5 | 70.0 | 3.05× faster |
| intp | scalar 3 | 214.0 | 70.0 | 3.06× faster |
| full like | 1,024 elements | 903.5 | 295.5 | 3.06× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 850.0 | 3.06× faster |
| linspace: dtype=float64 | 512 samples | 3,315.0 | 1,080.0 | 3.07× faster |
| intp | scalar 1,024 | 215.0 | 70.0 | 3.07× faster |
| eye | 2 × 2 | 746.0 | 242.5 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,500.0 | 3.08× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 250.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,350.5 | 5,300.0 | 3.08× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 470.0 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.0 | 690.0 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,139.9 | 690.0 | 3.10× faster |
| Array protocol: iter | 1,024 int64 elements | 21,650.6 | 6,979.3 | 3.10× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 3,900.0 | 3.10× faster |
| Array protocol: iter | 3 int64 elements | 468.5 | 150.7 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| random.rand | 3 elements | 392.0 | 126.0 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 3,750.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,950.5 | 3.13× faster |
| int64 | scalar 1,024 | 217.5 | 69.5 | 3.13× faster |
| sort | 3 elements, non-monotonic | 562.5 | 179.5 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| positive | 1,024 elements | 606.6 | 193.2 | 3.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 4,900.0 | 3.14× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 690.0 | 3.14× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 850.0 | 3.18× faster |
| stack | 3 elements | 1,319.1 | 415.1 | 3.18× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 3,900.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,950.5 | 4,700.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| array equal | 3 elements | 831.0 | 261.0 | 3.18× faster |
| flatnonzero | 1,024 elements | 2,803.5 | 880.5 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.3 | 158.8 | 3.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,150.0 | 3.21× faster |
| around | 1,024 elements | 888.5 | 276.5 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,155.0 | 4,715.0 | 3.21× faster |
| Array protocol: repr | 1,024 int64 elements | 17,536.1 | 5,448.1 | 3.22× faster |
| matmul | 1,024 elements | 884.4 | 274.7 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 650.0 | 3.23× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 325.0 | 3.23× faster |
| trace | 32 × 32 | 796.0 | 246.0 | 3.24× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,945.0 | 600.0 | 3.24× faster |
| ix  | 1,024 elements | 1,665.0 | 513.2 | 3.24× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,590.0 | 490.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D vector addition | indexed row, tuple as right operand | 506.6 | 155.8 | 3.25× faster |
| reshape | 3 elements | 578.0 | 177.5 | 3.26× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,350.0 | 3.26× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.8 | 158.4 | 3.27× faster |
| matmul | 3 elements | 482.2 | 147.5 | 3.27× faster |
| Output reuse: argmin | 8 × 3, float64 | 785.0 | 240.0 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 498.9 | 152.2 | 3.28× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 528.6 | 160.2 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 330.0 | 3.30× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,200.0 | 3.31× faster |
| Array method: sum | 3 elements | 372.2 | 112.5 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,100.0 | 3.31× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 507.3 | 152.9 | 3.32× faster |
| 3D vector addition | indexed row, tuple as right operand | 525.6 | 158.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D vector addition | indexed row, tuple as left operand | 532.4 | 159.1 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| fliplr | 3 elements | 275.5 | 82.0 | 3.36× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,845.0 | 4,710.0 | 3.36× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 560.0 | 3.38× faster |
| fliplr | 1,024 elements | 278.5 | 82.5 | 3.38× faster |
| cumprod | 1,024 elements | 4,417.9 | 1,308.1 | 3.38× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,165.0 | 640.0 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,065.0 | 610.0 | 3.39× faster |
| Arguments: std correction | 512 × 3, float64 | 15,870.0 | 4,685.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 560.0 | 3.39× faster |
| cos | 1,024 elements | 4,407.5 | 1,296.2 | 3.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.5 | 600.0 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.5 | 600.0 | 3.42× faster |
| 3D vector addition | indexed row, tuple as left operand | 549.6 | 160.8 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 534.8 | 156.3 | 3.42× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 538.4 | 157.3 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| distance | 1,024 elements | 1,764.1 | 513.1 | 3.44× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,250.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,450.5 | 1,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 550.7 | 157.6 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| Array method: any | 1,024 elements | 868.0 | 248.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.5 | 1,000.0 | 3.50× faster |
| round | 1,024 elements | 939.5 | 267.0 | 3.52× faster |
| Arguments: full like shape | 8 × 3, float64 | 880.0 | 250.0 | 3.52× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 480.0 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 534.6 | 150.6 | 3.55× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,780.0 | 500.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 522.7 | 146.8 | 3.56× faster |
| arccos | 1,024 elements | 4,416.9 | 1,236.1 | 3.57× faster |
| flatnonzero | 3 elements | 785.0 | 219.5 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| broadcast arrays | 3 elements | 955.5 | 266.0 | 3.59× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 425.3 | 118.3 | 3.60× faster |
| frombuffer.offset | 3 elements | 410.0 | 114.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| trace | 1 × 3 | 830.0 | 228.5 | 3.63× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| ix  | 3 elements | 1,666.0 | 458.0 | 3.64× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,825.0 | 775.0 | 3.65× faster |
| Arguments: ones like shape | 8 × 3, float64 | 875.0 | 240.0 | 3.65× faster |
| frombuffer.offset | 1,024 elements | 412.0 | 113.0 | 3.65× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 800.0 | 3.65× faster |
| ones like | 1,024 elements | 1,009.5 | 276.5 | 3.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 580.0 | 3.66× faster |
| moveaxis | 1 × 3 | 2,068.0 | 565.0 | 3.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.4 | 119.6 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 880.0 | 240.0 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.0 | 1,530.0 | 3.67× faster |
| broadcast arrays | 1,024 elements | 972.0 | 264.5 | 3.67× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 551.8 | 150.1 | 3.68× faster |
| vecdot | 3 elements | 410.5 | 111.5 | 3.68× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 547.5 | 148.5 | 3.69× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 375.0 | 3.71× faster |
| Output reuse: mean | 512 × 3, float64 | 6,345.0 | 1,710.0 | 3.71× faster |
| where | 3 elements | 497.1 | 133.8 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| moveaxis | 16 × 64 | 2,054.5 | 549.0 | 3.74× faster |
| integer divide | 3 elements, int64 | 519.9 | 138.6 | 3.75× faster |
| isposinf | 1,024 elements | 1,372.5 | 365.5 | 3.76× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 210.0 | 3.76× faster |
| linspace: dtype=bool | 512 samples | 3,655.0 | 970.0 | 3.77× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,260.0 | 3.77× faster |
| broadcast shapes | 1,024 elements | 915.0 | 242.0 | 3.78× faster |
| integer true divide | 3 elements, int64 | 525.6 | 139.0 | 3.78× faster |
| inner | 1,024 elements | 949.5 | 251.0 | 3.78× faster |
| 2D vector addition | existing row, tuple as left operand | 431.5 | 113.7 | 3.80× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,745.0 | 1,250.0 | 3.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,785.0 | 470.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| deg2rad | 1,024 elements | 1,248.3 | 328.1 | 3.80× faster |
| linspace: retstep=True | 512 samples | 3,280.0 | 860.0 | 3.81× faster |
| identity | 32 × 32 | 1,379.0 | 360.5 | 3.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 427.4 | 111.6 | 3.83× faster |
| meshgrid | two 32-element vectors | 7,864.5 | 2,050.0 | 3.84× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 444.3 | 115.6 | 3.84× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 330.0 | 3.85× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 439.9 | 113.8 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as right operand | 459.3 | 118.4 | 3.88× faster |
| dot | 1,024 elements | 793.5 | 204.5 | 3.88× faster |
| broadcast shapes | 3 elements | 944.0 | 243.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,310.0 | 3.89× faster |
| operator.matmul | 1,024 elements | 902.5 | 231.0 | 3.91× faster |
| Output reuse: amax | 512 × 3, float64 | 8,475.0 | 2,160.0 | 3.92× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,375.0 | 350.0 | 3.93× faster |
| ravel multi index | 3 elements | 633.0 | 161.0 | 3.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,350.0 | 1,360.0 | 3.93× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,320.0 | 1,350.0 | 3.94× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.3 | 114.0 | 3.95× faster |
| 2D vector addition | existing row, tuple as right operand | 445.1 | 112.6 | 3.95× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.0 | 4,090.0 | 3.96× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,350.0 | 1,600.0 | 3.97× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,860.0 | 720.0 | 3.97× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,550.0 | 640.0 | 3.98× faster |
| integer operator.matmul | 3 elements, int64 | 520.3 | 130.4 | 3.99× faster |
| hstack | 1,024 elements | 1,437.5 | 359.5 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| integer operator.true divide | 3 elements, int64 | 547.1 | 136.5 | 4.01× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 462.5 | 115.0 | 4.02× faster |
| zeros like: dtype=bool | 8 elements | 805.0 | 200.0 | 4.03× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,960.0 | 980.0 | 4.04× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 4,700.0 | 4.04× faster |
| 3D vector addition | existing row, tuple as right operand | 455.8 | 112.7 | 4.04× faster |
| squared length | 1,024 elements | 823.7 | 203.6 | 4.05× faster |
| radians | 1,024 elements | 1,245.9 | 306.8 | 4.06× faster |
| Output reuse: var | 512 × 3, float64 | 14,470.0 | 3,555.0 | 4.07× faster |
| 3D vector addition | existing row, tuple as left operand | 466.5 | 114.5 | 4.07× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,000.0 | 980.0 | 4.08× faster |
| take | 3 elements | 656.0 | 160.5 | 4.09× faster |
| 3D vector subtraction | existing row, tuple as left operand | 470.2 | 115.0 | 4.09× faster |
| rollaxis | 16 × 64 | 510.5 | 124.5 | 4.10× faster |
| cumsum | 1,024 elements | 4,489.0 | 1,092.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.5 | 900.0 | 4.11× faster |
| identity | 2 × 2 | 1,102.0 | 268.0 | 4.11× faster |
| rollaxis | 1 × 3 | 521.5 | 126.5 | 4.12× faster |
| Array method: all | 3 elements | 624.9 | 151.2 | 4.13× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 469.6 | 113.3 | 4.14× faster |
| unique: return index | 512 elements | 8,545.0 | 2,060.0 | 4.15× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,515.1 | 6,365.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 450.3 | 107.6 | 4.18× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 31,040.2 | 7,400.1 | 4.19× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 4,600.0 | 4.20× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,915.1 | 7,355.0 | 4.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,970.0 | 705.0 | 4.21× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 461.5 | 109.3 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,370.0 | 1,030.0 | 4.24× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 200.0 | 4.25× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,500.0 | 810.0 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 3,700.0 | 4.35× faster |
| meshgrid | two 3-element vectors | 7,240.5 | 1,657.5 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 1,000.0 | 4.40× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 1,000.0 | 4.40× faster |
| expand dims | 3 elements | 1,253.0 | 284.5 | 4.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 6,400.0 | 1,450.0 | 4.41× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 530.0 | 4.43× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| 3D vector dot product | pre-existing rows | 350.2 | 78.6 | 4.46× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 3,700.0 | 4.46× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,370.0 | 1,650.0 | 4.47× faster |
| std | 1,024 elements | 5,944.0 | 1,326.5 | 4.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,015.1 | 5,970.0 | 4.53× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,540.0 | 340.0 | 4.53× faster |
| 2D vector dot product | pre-existing rows | 353.8 | 78.0 | 4.54× faster |
| 2D vector cross product | pre-existing rows | 329.4 | 72.6 | 4.54× faster |
| broadcast to | 1,024 elements | 1,659.0 | 365.5 | 4.54× faster |
| linspace: endpoint=False | 512 samples | 3,045.0 | 670.0 | 4.54× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,265.0 | 3,344.9 | 4.56× faster |
| array | 1,024 elements | 18,498.4 | 4,050.9 | 4.57× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| operator.matmul | 3 elements | 436.5 | 95.5 | 4.57× faster |
| Arguments: var correction | 512 × 3, float64 | 15,369.9 | 3,345.0 | 4.59× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,970.0 | 1,080.0 | 4.60× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.5 | 2,400.0 | 4.63× faster |
| expand dims | 1,024 elements | 1,246.5 | 269.5 | 4.63× faster |
| broadcast to | 3 elements | 1,696.5 | 366.0 | 4.64× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,100.0 | 1,100.0 | 4.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,769.9 | 3,364.9 | 4.69× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 850.0 | 4.71× faster |
| Output reuse: prod | 512 × 3, float64 | 4,530.0 | 960.0 | 4.72× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,020.0 | 215.0 | 4.74× faster |
| full | 3 elements | 482.5 | 101.5 | 4.75× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,000.0 | 210.0 | 4.76× faster |
| interp.unordered | 3 elements | 548.5 | 114.5 | 4.79× faster |
| inner | 3 elements | 437.0 | 91.0 | 4.80× faster |
| degrees | 1,024 elements | 1,244.7 | 259.1 | 4.80× faster |
| rad2deg | 1,024 elements | 1,259.1 | 262.0 | 4.81× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 980.0 | 4.82× faster |
| dot | 3 elements | 358.2 | 73.8 | 4.85× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 170.1 | 4.88× faster |
| repeat | 3 elements | 675.0 | 138.0 | 4.89× faster |
| interp | 3 elements | 548.0 | 112.0 | 4.89× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,300.0 | 2,300.0 | 4.91× faster |
| zeros like: dtype=int | 512 elements | 990.0 | 200.0 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 990.0 | 200.0 | 4.95× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,760.0 | 355.0 | 4.96× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,680.1 | 5,550.1 | 4.99× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,450.0 | 690.0 | 5.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 170.0 | 5.00× faster |
| full like | 3 elements | 705.0 | 140.0 | 5.04× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 220.0 | 5.05× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,385.1 | 5,810.0 | 5.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,335.1 | 5,800.1 | 5.06× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,990.0 | 590.0 | 5.07× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,680.1 | 5,060.0 | 5.08× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,730.0 | 930.0 | 5.09× faster |
| argwhere | 1,024 elements | 3,757.3 | 737.0 | 5.10× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,750.0 | 4,050.0 | 5.12× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,155.1 | 5,060.0 | 5.17× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,040.0 | 200.0 | 5.20× faster |
| Array method: mean | 1,024 elements | 1,603.0 | 308.0 | 5.20× faster |
| cross | 1,024 × 3 | 17,035.0 | 3,269.2 | 5.21× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 240.0 | 5.25× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,165.1 | 5,540.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,710.0 | 5.27× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 4,000.0 | 5.28× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,800.0 | 340.0 | 5.29× faster |
| diff | 1,024 elements | 2,870.5 | 541.5 | 5.30× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 360.0 | 5.31× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,555.0 | 480.0 | 5.32× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.0 | 530.0 | 5.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,430.1 | 5,310.0 | 5.35× faster |
| determinant | 32 × 32 | 6,495.6 | 1,203.6 | 5.40× faster |
| linalg.det | 32 × 32 | 6,520.4 | 1,207.6 | 5.40× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,975.1 | 5,150.0 | 5.43× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,885.0 | 530.0 | 5.44× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.0 | 1,550.0 | 5.49× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,530.0 | 1,735.0 | 5.49× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 250.0 | 5.52× faster |
| hstack | 3 elements | 918.1 | 166.0 | 5.53× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,305.0 | 235.0 | 5.55× faster |
| 2D vector squared length | pre-existing rows | 389.8 | 69.8 | 5.58× faster |
| Array method: mean | 3 elements | 1,394.0 | 248.0 | 5.62× faster |
| nansum | 1,024 elements, finite/NaN | 4,348.5 | 764.5 | 5.69× faster |
| diff | 3 elements | 2,133.5 | 375.0 | 5.69× faster |
| Arguments: unique options | 512 elements | 16,585.0 | 2,900.0 | 5.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,770.0 | 3,090.0 | 5.75× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,290.1 | 1,770.0 | 5.81× faster |
| 3D vector squared length | pre-existing rows | 414.0 | 71.1 | 5.82× faster |
| squared length | 3 elements | 408.5 | 70.1 | 5.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,140.1 | 1,740.0 | 5.83× faster |
| diagflat | 32 elements | 2,642.5 | 452.5 | 5.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,730.1 | 2,345.0 | 5.86× faster |
| ones | 3 elements | 565.5 | 96.4 | 5.87× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,090.1 | 1,720.0 | 5.87× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| isclose | 1,024 elements | 10,303.0 | 1,740.5 | 5.92× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,460.0 | 1,260.0 | 5.92× faster |
| ravel multi index | 1,024 elements | 3,741.0 | 629.5 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| Array protocol: contains | 1,024 int64 elements | 1,258.6 | 211.1 | 5.96× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 320.0 | 5.97× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| zeros like | 1,024 elements | 924.6 | 149.4 | 6.19× faster |
| unique: return index | 8 elements | 2,765.0 | 445.0 | 6.21× faster |
| around | 3 elements | 723.5 | 115.0 | 6.29× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,180.0 | 810.0 | 6.40× faster |
| argmax | 3 elements | 756.0 | 118.0 | 6.41× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,730.0 | 270.0 | 6.41× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 210.0 | 6.43× faster |
| sum | 1,024 elements | 1,133.0 | 172.1 | 6.58× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,065.0 | 160.0 | 6.66× faster |
| linspace | 1,024 elements | 3,170.8 | 474.6 | 6.68× faster |
| argmin | 3 elements | 782.5 | 117.0 | 6.69× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,700.0 | 1,000.0 | 6.70× faster |
| random.uniform | 3 elements | 1,100.0 | 164.0 | 6.71× faster |
| ones like | 3 elements | 770.0 | 114.5 | 6.72× faster |
| linspace: dtype=int64 | 8 samples | 3,510.0 | 520.0 | 6.75× faster |
| round | 3 elements | 677.5 | 100.1 | 6.77× faster |
| linspace: dtype=float64 | 8 samples | 2,920.0 | 430.0 | 6.79× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 260.0 | 6.85× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,420.1 | 1,810.0 | 6.86× faster |
| searchsorted | 3 elements | 636.5 | 92.5 | 6.88× faster |
| argsort | 3 elements, non-monotonic | 896.5 | 130.0 | 6.90× faster |
| linspace: dtype=bool | 8 samples | 3,110.0 | 450.0 | 6.91× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 250.0 | 7.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 190.0 | 7.11× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.0 | 180.0 | 7.11× faster |
| Arguments: interp period | 8 elements | 5,725.0 | 800.0 | 7.16× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: retstep=True | 8 samples | 2,810.0 | 390.0 | 7.21× faster |
| allclose | 1,024 elements | 11,825.5 | 1,639.5 | 7.21× faster |
| outer | 3 elements | 1,098.5 | 150.5 | 7.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,350.0 | 1,000.0 | 7.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 1,000.0 | 7.35× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.5 | 1,000.0 | 7.40× faster |
| zeros like | 3 elements | 716.4 | 96.6 | 7.42× faster |
| tile | 1,024 elements | 2,451.5 | 329.0 | 7.45× faster |
| linspace: endpoint=False | 8 samples | 2,615.0 | 350.0 | 7.47× faster |
| isneginf | 3 elements | 858.0 | 113.0 | 7.59× faster |
| diagflat | 3 elements | 2,468.0 | 323.5 | 7.63× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 400.0 | 7.67× faster |
| fabs | 1,024 elements | 2,284.0 | 297.5 | 7.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,000.0 | 7.70× faster |
| any | 3 elements | 1,193.5 | 154.5 | 7.72× faster |
| interp.unordered | 1,024 elements | 42,461.9 | 5,477.5 | 7.75× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,405.0 | 180.0 | 7.81× faster |
| cumsum | 3 elements | 1,019.0 | 129.0 | 7.90× faster |
| prod | 3 elements | 957.0 | 120.5 | 7.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| cumprod | 3 elements | 960.2 | 118.4 | 8.11× faster |
| ptp | 3 elements | 1,355.5 | 165.5 | 8.19× faster |
| amax | 3 elements | 909.5 | 109.5 | 8.31× faster |
| amin | 3 elements | 907.7 | 107.1 | 8.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.5 | 800.0 | 8.50× faster |
| 3D vector squared distance | pre-existing rows | 654.3 | 76.7 | 8.53× faster |
| sum | 3 elements | 940.4 | 109.9 | 8.56× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,840.0 | 215.0 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| 2D vector squared distance | pre-existing rows | 646.2 | 72.8 | 8.88× faster |
| mean | 1,024 elements | 1,897.0 | 213.5 | 8.89× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,425.0 | 270.0 | 8.98× faster |
| indices | 2 × 2 | 1,681.5 | 186.5 | 9.02× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,450.1 | 270.0 | 9.07× faster |
| any | 1,024 elements | 1,382.0 | 152.0 | 9.09× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.0 | 210.0 | 9.10× faster |
| squared distance | 3 elements | 660.9 | 72.5 | 9.12× faster |
| isposinf | 3 elements | 1,039.0 | 113.5 | 9.15× faster |
| clip | 3 elements | 1,319.7 | 142.5 | 9.26× faster |
| nanmin | 3 elements, finite/NaN | 1,853.5 | 198.5 | 9.34× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 250.0 | 9.36× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 520.0 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 787.8 | 83.6 | 9.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,700.0 | 180.0 | 9.44× faster |
| 2D vector distance | pre-existing rows | 1,058.6 | 111.1 | 9.53× faster |
| 3D vector length (norm) | pre-existing rows | 791.9 | 82.6 | 9.59× faster |
| all | 3 elements | 1,143.9 | 118.0 | 9.69× faster |
| interp.periodic | 3 elements | 5,675.0 | 584.0 | 9.72× faster |
| 3D vector distance | pre-existing rows | 1,092.7 | 110.5 | 9.89× faster |
| roll | 1,024 elements | 4,542.0 | 455.5 | 9.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,575.1 | 850.0 | 10.09× faster |
| linalg.norm | 3 elements | 794.3 | 78.2 | 10.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,650.0 | 650.0 | 10.23× faster |
| distance | 3 elements | 1,068.0 | 103.1 | 10.36× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 480.0 | 10.46× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 600.0 | 10.50× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| nansum | 3 elements, finite/NaN | 2,310.5 | 209.5 | 11.03× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,110.0 | 190.0 | 11.11× faster |
| Output reuse: std | 8 × 3, float64 | 5,530.0 | 490.0 | 11.29× faster |
| linalg.det | 3 × 3 | 1,487.5 | 131.6 | 11.30× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| mean | 3 elements | 1,685.0 | 148.5 | 11.35× faster |
| determinant | 3 × 3 | 1,468.3 | 129.3 | 11.36× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 240.0 | 11.46× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,500.0 | 650.0 | 11.54× faster |
| Output reuse: var | 8 × 3, float64 | 5,255.0 | 450.0 | 11.68× faster |
| 2D vector normalization | pre-existing rows | 1,193.7 | 98.2 | 12.16× faster |
| unique: axis=0, return counts | 512 × 2 | 137,020.6 | 11,015.1 | 12.44× faster |
| linspace | 3 elements | 2,475.8 | 197.1 | 12.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,700.7 | 11,920.0 | 12.64× faster |
| unique: return counts | 8 elements | 5,365.0 | 420.0 | 12.77× faster |
| normalize | 3 elements | 1,166.2 | 91.1 | 12.80× faster |
| Arguments: unique equal nan | 8 elements | 5,045.0 | 380.0 | 13.28× faster |
| random.randint | 3 elements | 2,707.0 | 202.5 | 13.37× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,920.0 | 580.0 | 13.66× faster |
| 3D vector normalization | pre-existing rows | 1,266.4 | 91.9 | 13.78× faster |
| argwhere | 3 elements | 1,629.1 | 117.1 | 13.91× faster |
| unique: axis=0, return index | 512 × 2 | 148,895.7 | 10,580.1 | 14.07× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,320.1 | 650.0 | 14.34× faster |
| tile | 3 elements | 2,062.5 | 139.5 | 14.78× faster |
| Arguments: unique options | 8 elements | 8,755.0 | 590.0 | 14.84× faster |
| roll | 3 elements | 4,258.0 | 286.0 | 14.89× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,390.0 | 355.0 | 15.18× faster |
| Arguments: var correction | 8 × 3, float64 | 5,335.0 | 350.0 | 15.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,695.0 | 370.0 | 15.39× faster |
| Array protocol: contains | 3 int64 elements | 1,009.7 | 64.9 | 15.56× faster |
| nanmax | 3 elements, finite/NaN | 1,701.0 | 109.0 | 15.61× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 350.0 | 16.00× faster |
| Arguments: std correction | 8 × 3, float64 | 5,635.0 | 340.0 | 16.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,320.0 | 320.0 | 16.62× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 197,499.6 | 11,490.0 | 17.19× faster |
| unique | 3 elements | 4,900.0 | 219.0 | 22.37× faster |
| std | 3 elements | 5,098.5 | 204.0 | 24.99× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,440.0 | 680.0 | 28.59× faster |
| unique: axis=0, return index | 8 × 2 | 16,880.1 | 540.0 | 31.26× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,020.1 | 690.0 | 31.91× faster |
| unique: axis=0, return counts | 8 × 2 | 18,240.1 | 520.0 | 35.08× faster |
| isclose | 3 elements | 8,895.0 | 242.5 | 36.68× faster |
| allclose | 3 elements | 9,599.0 | 142.0 | 67.60× faster |
| 3D vector cross product | pre-existing rows | 10,919.6 | 101.0 | 108.11× faster |
| Array protocol: repr | 3 int64 elements | 13,002.6 | 107.9 | 120.51× faster |
| cross | 3 elements | 11,486.0 | 94.3 | 121.80× faster |
| coplanar | 4 points | 14,160.0 | 55.5 | 255.14× faster |
| coplanar | 1,024 points | 692,788.3 | 981.5 | 705.85× faster |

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
