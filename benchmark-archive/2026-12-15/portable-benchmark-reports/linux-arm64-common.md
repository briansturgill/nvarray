# nvarray common-path full benchmark (aarch64, linux)

Measured on December 15, 2026 on Linux ARM64 with GCC 13.3. The source is the shared transcendental checkout with the two-lane atan2 loop and scalar power reuse (_probe_transcendental.c 18961406eed7, _bounded_transcendental.inc 28381067b750).

**2026-12-15 13:44 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1972/1997**
Median nvarray vs NumPy: **2.22× faster** · Average nvarray vs NumPy: **3.69× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 420.5 | 791.5 | 1.88× slower |
| fmin **NumPy wins** | 1,024 elements | 456.5 | 824.5 | 1.81× slower |
| fmax **NumPy wins** | 1,024 elements | 464.5 | 827.0 | 1.78× slower |
| Array method: min **NumPy wins** | 1,024 elements | 498.8 | 840.0 | 1.68× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,248.0 | 2,028.8 | 1.63× slower |
| Array method: max **NumPy wins** | 1,024 elements | 527.8 | 851.4 | 1.61× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 800.0 | 1,140.0 | 1.43× slower |
| minimum **NumPy wins** | 1,024 elements | 455.0 | 642.6 | 1.41× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,479.0 | 2,087.5 | 1.41× slower |
| true divide **NumPy wins** | 1,024 elements | 486.7 | 683.8 | 1.40× slower |
| maximum **NumPy wins** | 1,024 elements | 479.7 | 647.8 | 1.35× slower |
| divide **NumPy wins** | 1,024 elements | 513.6 | 682.7 | 1.33× slower |
| ptp **NumPy wins** | 1,024 elements | 1,568.5 | 2,031.0 | 1.29× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 865.0 | 1,080.0 | 1.25× slower |
| sqrt **NumPy wins** | 1,024 elements | 598.7 | 704.8 | 1.18× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 870.0 | 1,020.0 | 1.17× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 930.0 | 1,080.0 | 1.16× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 930.0 | 1,020.0 | 1.10× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,350.0 | 9,700.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.5 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 67.5 | 1.01× slower |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 500.0 | 500.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 1,024 elements | 16,196.0 | 16,091.0 | 1.01× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 960.0 | 1.01× faster |
| Array protocol: len | 3 int64 elements | 54.2 | 53.5 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,800.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 9,400.0 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 55.9 | 53.6 | 1.04× faster |
| sqrt out | 512 elements | 480.0 | 460.0 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,338.6 | 69,807.6 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,193.1 | 82,722.6 | 1.05× faster |
| Array method: tolist | 3 elements | 135.9 | 127.7 | 1.06× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 8,900.0 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,600.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 8,900.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 8,900.0 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 8,900.0 | 1.09× faster |
| zeros | 1,024 elements | 222.5 | 201.3 | 1.11× faster |
| Array method: tobytes | 1,024 elements | 234.0 | 211.4 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,652.1 | 64,456.6 | 1.11× faster |
| Array method: tobytes | 3 elements | 98.0 | 87.7 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 8,800.0 | 1.12× faster |
| bincount | 1,024 elements | 1,245.0 | 1,104.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,650.1 | 50,898.6 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 8,700.0 | 1.14× faster |
| sign | 1,024 elements | 722.9 | 633.7 | 1.14× faster |
| Output reuse: trunc | 512 × 3, float64 | 480.0 | 420.0 | 1.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,150.0 | 2,750.0 | 1.15× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.0 | 192.5 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 8,700.0 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 8,700.0 | 1.15× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,140.0 | 1,860.0 | 1.15× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,320.0 | 6,340.0 | 1.15× faster |
| Output reuse: abs | 512 × 3, float64 | 485.0 | 420.0 | 1.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,135.0 | 11,370.1 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,885.0 | 11,920.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,300.0 | 1.17× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,415.0 | 11,390.0 | 1.18× faster |
| Arguments: bincount weights | 512 elements | 970.0 | 820.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,450.0 | 1.18× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Array method: prod | 1,024 elements | 1,667.5 | 1,403.5 | 1.19× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 420.0 | 1.19× faster |
| interp | 1,024 elements | 3,291.0 | 2,762.5 | 1.19× faster |
| Output reuse: minimum | 512 × 3, float64 | 870.0 | 730.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 192.5 | 161.5 | 1.19× faster |
| Output reuse: isnan | 512 × 3, float64 | 455.0 | 380.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.5 | 123.0 | 1.20× faster |
| logical and | 1,024 elements | 776.2 | 647.1 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| Array method: transpose | 3 elements | 194.5 | 162.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| Array protocol: reversed | 3 int64 elements | 293.6 | 241.8 | 1.21× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 9,800.0 | 1.21× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,300.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| Output reuse: maximum | 512 × 3, float64 | 880.0 | 720.0 | 1.22× faster |
| Array method: ravel | 1,024 elements | 113.7 | 93.0 | 1.22× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 4,750.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 3,900.0 | 1.23× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,185.1 | 9,070.0 | 1.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 9,800.0 | 1.23× faster |
| power | 1,024 elements | 6,824.5 | 5,521.3 | 1.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 380.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,865.0 | 20,790.0 | 1.24× faster |
| right shift | 1,024 elements | 562.2 | 451.1 | 1.25× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 2,600.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,550.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,150.0 | 4,100.0 | 1.26× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 2,700.0 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,150.0 | 2,500.0 | 1.26× faster |
| exp | 1,024 elements | 3,211.0 | 2,531.5 | 1.27× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,010.0 | 795.0 | 1.27× faster |
| Array method: ravel | 3 elements | 114.0 | 89.7 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,550.0 | 20,840.0 | 1.27× faster |
| amax | 1,024 elements | 1,045.2 | 818.9 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 4,200.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 240.0 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 4,620.0 | 3,575.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 4,100.0 | 1.29× faster |
| pow | 1,024 elements | 7,105.0 | 5,464.3 | 1.30× faster |
| arctan | 1,024 elements | 3,675.5 | 2,825.0 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,890.0 | 21,250.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,200.0 | 1.32× faster |
| add | 1,024 elements | 457.4 | 345.6 | 1.32× faster |
| Array method: reshape | 1,024 elements | 179.1 | 135.3 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 2,300.0 | 1.33× faster |
| amin | 1,024 elements | 1,060.6 | 799.7 | 1.33× faster |
| Output reuse: logical not | 512 × 3, float64 | 945.0 | 710.0 | 1.33× faster |
| unique | 1,024 elements | 8,265.1 | 6,209.3 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 450.0 | 1.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,635.1 | 21,320.0 | 1.34× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,080.0 | 800.0 | 1.35× faster |
| arange | 1,024 elements | 665.2 | 492.4 | 1.35× faster |
| hypot | 1,024 elements | 4,485.6 | 3,315.7 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| trunc | 1,024 elements | 395.5 | 292.0 | 1.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.5 | 2,500.0 | 1.36× faster |
| random.rand | 1,024 elements | 3,929.5 | 2,886.5 | 1.36× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,820.0 | 20,385.0 | 1.36× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,640.0 | 1.37× faster |
| operator.right shift | 1,024 elements | 591.7 | 433.3 | 1.37× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,750.0 | 8,600.0 | 1.37× faster |
| Output reuse: cos | 512 × 3, float64 | 5,540.0 | 4,050.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 225.0 | 1.38× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,840.0 | 20,200.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| count nonzero | 1,024 elements | 506.5 | 366.5 | 1.38× faster |
| multiply | 1,024 elements | 470.5 | 340.4 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 3,820.0 | 1.38× faster |
| subtract | 1,024 elements | 449.4 | 323.0 | 1.39× faster |
| var | 1,024 elements | 5,493.0 | 3,942.5 | 1.39× faster |
| Arguments: fromiter count | 512 Python integers | 7,920.0 | 5,670.0 | 1.40× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,320.0 | 945.0 | 1.40× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 3,780.0 | 1.40× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,290.1 | 20,210.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 750.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 830.0 | 590.0 | 1.41× faster |
| isfinite | 1,024 elements | 359.5 | 255.5 | 1.41× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,660.0 | 2,600.0 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 4,160.0 | 1.41× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,501.9 | 1,066.1 | 1.41× faster |
| logical xor | 1,024 elements | 877.0 | 622.1 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,215.0 | 4,400.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,515.0 | 5,280.0 | 1.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,000.0 | 1.43× faster |
| fromiter | 1,024 elements | 13,443.0 | 9,424.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| random.seed | seed value | 1,363.0 | 953.5 | 1.43× faster |
| rint | 1,024 elements | 400.0 | 279.5 | 1.43× faster |
| isinf | 1,024 elements | 365.0 | 255.0 | 1.43× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 246.4 | 171.9 | 1.43× faster |
| nvarray | 3 elements | 142.3 | 99.2 | 1.43× faster |
| log | 1,024 elements | 3,860.0 | 2,686.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| argmax | 1,024 elements | 1,045.0 | 725.5 | 1.44× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 8,600.0 | 1.44× faster |
| integer mod | 1,024 elements, int64 | 1,643.9 | 1,138.4 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,600.0 | 1.44× faster |
| square | 1,024 elements | 410.5 | 284.0 | 1.45× faster |
| squeeze | 1 × 3 | 233.5 | 161.5 | 1.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,070.0 | 740.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 7,950.0 | 1.45× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 29,280.0 | 20,220.1 | 1.45× faster |
| atleast 1d | 3 elements | 205.0 | 141.5 | 1.45× faster |
| isnan | 1,024 elements | 369.5 | 255.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,450.0 | 7,900.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,600.0 | 8,000.0 | 1.45× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 400.0 | 1.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 510.0 | 1.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,880.0 | 4,720.0 | 1.46× faster |
| Arguments: fromiter count | 8 Python integers | 620.0 | 425.0 | 1.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,415.1 | 970.0 | 1.46× faster |
| integer negative | 1,024 elements, int64 | 390.0 | 267.3 | 1.46× faster |
| floor | 1,024 elements | 417.5 | 286.1 | 1.46× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,185.0 | 4,920.0 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,100.0 | 7,600.0 | 1.46× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 650.0 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,203.1 | 822.6 | 1.46× faster |
| divmod | 1,024 elements | 5,241.7 | 3,575.3 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: round | 512 × 3, float64 | 1,020.0 | 690.0 | 1.48× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| empty | 1,024 elements | 166.4 | 111.7 | 1.49× faster |
| negative | 1,024 elements | 396.3 | 265.7 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,450.0 | 1,640.0 | 1.49× faster |
| abs | 1,024 elements | 397.0 | 264.9 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 375.0 | 250.0 | 1.50× faster |
| flip | 3 elements | 351.0 | 234.0 | 1.50× faster |
| atleast 1d | 1,024 elements | 204.5 | 136.0 | 1.50× faster |
| Output reuse: clip | 512 × 3, float64 | 1,970.0 | 1,310.0 | 1.50× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,280.0 | 850.0 | 1.51× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,030.0 | 3,340.0 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,310.8 | 867.4 | 1.51× faster |
| arcsin | 1,024 elements | 4,127.0 | 2,730.5 | 1.51× faster |
| log2 | 1,024 elements | 3,910.5 | 2,583.0 | 1.51× faster |
| integer greater equal | 1,024 elements, int64 | 423.0 | 279.2 | 1.52× faster |
| absolute | 1,024 elements | 420.7 | 277.3 | 1.52× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,856.7 | 1,882.7 | 1.52× faster |
| ceil | 1,024 elements | 418.7 | 275.4 | 1.52× faster |
| arctan2 | 1,024 elements | 8,507.6 | 5,594.0 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 460.0 | 1.52× faster |
| float64 | scalar 3 | 122.5 | 80.5 | 1.52× faster |
| Output reuse: square | 8 × 3, float64 | 305.0 | 200.0 | 1.53× faster |
| operator.divmod | 1,024 elements | 1,950.9 | 1,279.0 | 1.53× faster |
| concatenate | 3 elements | 396.0 | 259.5 | 1.53× faster |
| flip | 1,024 elements | 348.0 | 228.0 | 1.53× faster |
| integer operator.negative | 1,024 elements, int64 | 426.8 | 279.6 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| concatenate | 1,024 elements | 718.0 | 468.5 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 1,937.5 | 1,262.2 | 1.54× faster |
| Array method: reshape | 3 elements | 187.9 | 122.4 | 1.54× faster |
| array | 3 elements | 236.3 | 153.9 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,900.0 | 8,400.0 | 1.54× faster |
| sin out | 512 elements | 2,260.0 | 1,470.0 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 8,000.0 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,940.0 | 3,860.0 | 1.54× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| Array method: astype | 1,024 elements | 473.5 | 306.7 | 1.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,666.2 | 1,079.2 | 1.54× faster |
| where(condition): 1d | 8 elements | 340.0 | 220.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,260.0 | 4,035.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 270.0 | 1.56× faster |
| Output reuse: add | 512 × 3, float64 | 670.0 | 430.0 | 1.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,140.0 | 730.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 530.0 | 1.57× faster |
| indices | 32 × 32 | 2,362.0 | 1,507.0 | 1.57× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 370.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 7,650.0 | 1.57× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 255.0 | 1.57× faster |
| Output reuse: power | 512 × 3, float64 | 10,170.0 | 6,480.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: arcsin | 8 × 3, float64 | 385.0 | 245.0 | 1.57× faster |
| empty | 3 elements | 137.4 | 87.4 | 1.57× faster |
| Output reuse: right shift | 512 × 3, int64 | 820.0 | 520.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 7,100.0 | 1.58× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 395.0 | 250.0 | 1.58× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,250.0 | 790.0 | 1.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| logical not | 1,024 elements | 710.2 | 447.6 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 8,000.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 416.2 | 261.1 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 420.0 | 1.60× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,105.0 | 1,945.0 | 1.60× faster |
| integer remainder | 1,024 elements, int64 | 1,724.6 | 1,079.7 | 1.60× faster |
| nvarray | 1,024 elements | 230.7 | 144.4 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.0 | 4,030.0 | 1.60× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,330.0 | 830.0 | 1.60× faster |
| iterable | 3 elements | 113.0 | 70.5 | 1.60× faster |
| iterable | 1,024 elements | 118.0 | 73.5 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 610.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 2,300.0 | 1.61× faster |
| integer equal | 1,024 elements, int64 | 420.0 | 260.9 | 1.61× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,800.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 6,300.0 | 1.61× faster |
| var | 3 elements | 4,838.5 | 2,994.5 | 1.62× faster |
| equal | 1,024 elements | 446.1 | 275.8 | 1.62× faster |
| less equal | 1,024 elements | 423.0 | 261.4 | 1.62× faster |
| integer less | 1,024 elements, int64 | 424.3 | 262.1 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| zeros | 3 elements | 148.9 | 91.7 | 1.62× faster |
| floor divide | 1,024 elements | 5,109.0 | 3,146.2 | 1.62× faster |
| power | 3 elements | 274.1 | 168.7 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: tan | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 845.0 | 520.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,250.0 | 6,300.0 | 1.63× faster |
| greater | 1,024 elements | 433.6 | 266.1 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,900.0 | 1.63× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| deg2rad | 3 elements | 232.2 | 142.3 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 250.0 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 441.1 | 268.6 | 1.64× faster |
| Arguments: take clip | 512 × 3, float64 | 2,020.0 | 1,230.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 700.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,700.0 | 5,900.0 | 1.64× faster |
| mod | 1,024 elements | 4,973.6 | 3,019.2 | 1.65× faster |
| integer operator.greater equal | 1,024 elements, int64 | 452.7 | 274.7 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| copysign | 3 elements | 255.5 | 154.5 | 1.65× faster |
| Arguments: bincount weights | 8 elements | 430.0 | 260.0 | 1.65× faster |
| remainder | 1,024 elements | 4,902.3 | 2,963.6 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 175.0 | 1.66× faster |
| random.uniform | 1,024 elements | 4,880.5 | 2,939.0 | 1.66× faster |
| around.decimals | 1,024 elements | 2,195.5 | 1,322.0 | 1.66× faster |
| radians | 3 elements | 242.4 | 145.9 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 6,800.0 | 1.66× faster |
| Output reuse: take | 8 × 3, float64 | 1,130.0 | 680.0 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,345.0 | 4,420.0 | 1.66× faster |
| integer subtract | 1,024 elements, int64 | 491.5 | 295.3 | 1.66× faster |
| round.decimals | 1,024 elements | 2,212.0 | 1,328.0 | 1.67× faster |
| remainder | 3 elements | 274.1 | 164.5 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| greater equal | 1,024 elements | 457.4 | 274.3 | 1.67× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,850.0 | 2,300.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,915.0 | 4,120.0 | 1.68× faster |
| Arguments: transpose axes | 8 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| Arguments: transpose axes | 512 × 3, float64 | 470.0 | 280.0 | 1.68× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,500.0 | 1.68× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 500.0 | 1.68× faster |
| bitwise invert | 1,024 elements | 469.4 | 279.4 | 1.68× faster |
| left shift | 1,024 elements | 555.2 | 330.4 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 441.6 | 262.4 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| operator.left shift | 1,024 elements | 562.6 | 333.3 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 446.3 | 264.4 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,900.0 | 2,900.0 | 1.69× faster |
| mod | 3 elements | 273.1 | 161.6 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 466.2 | 275.7 | 1.69× faster |
| degrees | 3 elements | 246.1 | 145.5 | 1.69× faster |
| multiply | 3 elements | 261.9 | 154.8 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,500.0 | 1.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Array method: all | 1,024 elements | 818.5 | 483.0 | 1.69× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| bincount | 3 elements | 242.5 | 143.0 | 1.70× faster |
| pow | 3 elements | 288.9 | 170.2 | 1.70× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,565.0 | 9,165.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| integer add | 1,024 elements, int64 | 481.8 | 283.2 | 1.70× faster |
| log1p | 1,024 elements | 5,015.5 | 2,945.5 | 1.70× faster |
| integer operator.equal | 1,024 elements, int64 | 470.5 | 275.8 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 6,500.0 | 1.71× faster |
| vecdot | 1,024 elements | 843.0 | 493.5 | 1.71× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 2,400.0 | 1.71× faster |
| bitwise not | 1,024 elements | 477.9 | 279.6 | 1.71× faster |
| where(condition): 2d | 8 × 2 | 530.0 | 310.0 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,250.0 | 1,900.0 | 1.71× faster |
| prod | 1,024 elements | 2,218.5 | 1,296.0 | 1.71× faster |
| floor divide | 3 elements | 270.3 | 157.7 | 1.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,050.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| Array method: flatten | 3 elements | 187.4 | 109.2 | 1.72× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,793.0 | 10,929.0 | 1.72× faster |
| invert | 1,024 elements | 466.7 | 271.3 | 1.72× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| integer abs | 1,024 elements, int64 | 456.6 | 264.9 | 1.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 4,000.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,450.5 | 2,000.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,845.0 | 3,380.0 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 461.3 | 266.6 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,200.0 | 3,000.0 | 1.73× faster |
| bitwise or | 1,024 elements | 505.1 | 291.4 | 1.73× faster |
| bitwise and | 1,024 elements | 526.0 | 303.4 | 1.73× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,750.0 | 6,200.0 | 1.73× faster |
| Array protocol: unpickle | 3 int64 elements | 2,714.3 | 1,564.3 | 1.74× faster |
| Array method: copy | 3 elements | 188.6 | 108.5 | 1.74× faster |
| less | 1,024 elements | 455.1 | 261.3 | 1.74× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,700.0 | 975.0 | 1.74× faster |
| bitwise xor | 1,024 elements | 526.7 | 302.0 | 1.74× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 430.0 | 1.74× faster |
| rad2deg | 3 elements | 248.3 | 142.2 | 1.75× faster |
| Array method: copy | 1,024 elements | 342.1 | 195.6 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| add | 3 elements | 270.8 | 154.6 | 1.75× faster |
| Array method: flatten | 1,024 elements | 346.0 | 197.2 | 1.75× faster |
| Arguments: take clip | 8 × 3, float64 | 860.0 | 490.0 | 1.76× faster |
| logical or | 1,024 elements | 771.1 | 439.2 | 1.76× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| not equal | 1,024 elements | 462.5 | 262.5 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,250.0 | 2,400.0 | 1.77× faster |
| 2D vector component-wise multiplication | pre-existing rows | 288.1 | 162.6 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 3,100.0 | 1.77× faster |
| fabs | 3 elements | 234.0 | 131.5 | 1.78× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 518.2 | 290.9 | 1.78× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 3D vector addition | pre-existing rows | 289.6 | 162.1 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 430.0 | 240.0 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 6,800.0 | 1.79× faster |
| Output reuse: floor | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| fromiter | 3 elements | 433.5 | 241.5 | 1.80× faster |
| integer multiply | 1,024 elements, int64 | 641.2 | 357.2 | 1.80× faster |
| 2D vector subtraction | pre-existing rows | 287.2 | 159.8 | 1.80× faster |
| integer operator.invert | 1,024 elements, int64 | 497.6 | 276.8 | 1.80× faster |
| integer operator.subtract | 1,024 elements, int64 | 506.5 | 281.4 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| integer operator.add | 1,024 elements, int64 | 510.3 | 283.5 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 540.0 | 300.0 | 1.80× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 540.0 | 300.0 | 1.80× faster |
| subtract | 3 elements | 278.0 | 154.4 | 1.80× faster |
| 3D vector component-wise multiplication | pre-existing rows | 290.4 | 161.2 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,150.0 | 1,190.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,323.0 | 2,390.1 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 215.0 | 1.81× faster |
| Output reuse: greater equal | 512 × 3, float64 | 635.0 | 350.0 | 1.81× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 655.0 | 360.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,950.0 | 1.82× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,900.0 | 1.83× faster |
| argmin | 1,024 elements | 1,055.5 | 577.5 | 1.83× faster |
| operator.xor | 1,024 elements | 520.6 | 284.7 | 1.83× faster |
| integer operator.multiply | 1,024 elements, int64 | 664.1 | 362.7 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| sin out | 8 elements | 330.0 | 180.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 550.0 | 300.0 | 1.83× faster |
| frombuffer.writable | 1,024 elements | 187.5 | 102.0 | 1.84× faster |
| ndim | 3 elements | 160.0 | 87.0 | 1.84× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 920.0 | 500.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| trunc | 3 elements | 246.0 | 133.5 | 1.84× faster |
| integer operator.absolute | 1,024 elements, int64 | 481.6 | 261.3 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| integer maximum | 1,024 elements, int64 | 474.9 | 257.1 | 1.85× faster |
| integer not equal | 1,024 elements, int64 | 482.2 | 261.0 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,710.0 | 16,075.0 | 1.85× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 532.9 | 288.0 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 6,750.0 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,700.0 | 1.85× faster |
| Output reuse: invert | 8 × 3, int64 | 315.0 | 170.0 | 1.85× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| fmax | 3 elements | 265.0 | 143.0 | 1.85× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,583.5 | 10,564.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 485.7 | 261.9 | 1.85× faster |
| signbit | 1,024 elements | 335.0 | 180.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,400.0 | 2,900.0 | 1.86× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 2,900.0 | 1.86× faster |
| 3D vector subtraction | pre-existing rows | 287.0 | 154.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,950.5 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,500.0 | 6,700.0 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| arcsin | 3 elements | 239.0 | 128.0 | 1.87× faster |
| frombuffer.writable | 3 elements | 191.5 | 102.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,300.0 | 1.87× faster |
| array split | 1,024 elements | 4,442.5 | 2,374.5 | 1.87× faster |
| square | 3 elements | 244.5 | 130.5 | 1.87× faster |
| expm1 | 1,024 elements | 3,822.5 | 2,040.0 | 1.87× faster |
| sqrt out | 8 elements | 300.0 | 160.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| empty like | 3 elements | 205.5 | 109.5 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,350.0 | 1,250.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 335.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| ndim | 1,024 elements | 161.5 | 85.5 | 1.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 870.0 | 460.0 | 1.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,100.0 | 3,750.0 | 1.89× faster |
| Output reuse: equal | 512 × 3, float64 | 625.0 | 330.0 | 1.89× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 290.0 | 1.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,900.0 | 6,800.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D vector addition | pre-existing rows | 306.1 | 161.1 | 1.90× faster |
| atleast 2d | 1,024 elements | 377.0 | 198.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 3,200.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: less equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,700.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 5,900.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,880.0 | 980.0 | 1.92× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,100.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,250.0 | 650.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,025.0 | 4,170.0 | 1.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,195.0 | 15,170.0 | 1.92× faster |
| atleast 2d | 3 elements | 376.5 | 195.5 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,400.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.5 | 1,400.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,700.0 | 2,950.0 | 1.93× faster |
| integer minimum | 1,024 elements, int64 | 478.9 | 247.8 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 6,000.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,950.1 | 16,000.0 | 1.93× faster |
| unique: return counts | 512 elements | 7,760.0 | 4,010.0 | 1.94× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,590.0 | 3,920.0 | 1.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,440.0 | 1,260.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 465.0 | 240.0 | 1.94× faster |
| log2 | 3 elements | 250.0 | 129.0 | 1.94× faster |
| logical xor | 3 elements | 259.3 | 133.6 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| log10 | 1,024 elements | 5,547.5 | 2,849.5 | 1.95× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 13,050.0 | 6,700.0 | 1.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,950.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| unique with inverse indices | 512 elements, float64, reversed | 13,200.0 | 6,750.0 | 1.96× faster |
| exp | 3 elements | 242.0 | 123.5 | 1.96× faster |
| expm1 | 3 elements | 244.0 | 124.5 | 1.96× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 5,100.0 | 1.96× faster |
| rint | 3 elements | 235.5 | 120.0 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 270.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,200.0 | 5,700.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,512.6 | 769.8 | 1.96× faster |
| true divide | 3 elements | 255.1 | 129.6 | 1.97× faster |
| log | 3 elements | 255.5 | 129.5 | 1.97× faster |
| operator.divmod | 3 elements | 603.4 | 305.8 | 1.97× faster |
| logical or | 3 elements | 267.3 | 135.0 | 1.98× faster |
| arctan | 3 elements | 251.5 | 127.0 | 1.98× faster |
| column stack | 1,024 elements | 1,673.0 | 844.5 | 1.98× faster |
| floor | 3 elements | 234.5 | 118.3 | 1.98× faster |
| interp.periodic | 1,024 elements | 24,880.5 | 12,547.5 | 1.98× faster |
| linalg.norm | 1,024 elements | 1,239.7 | 622.7 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,150.0 | 6,100.0 | 1.99× faster |
| integer operator.power | 1,024 elements, int64 | 1,539.5 | 772.7 | 1.99× faster |
| integer pow | 1,024 elements, int64 | 1,540.3 | 771.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,200.0 | 600.0 | 2.00× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 270.0 | 2.00× faster |
| log10 | 3 elements | 258.5 | 129.0 | 2.00× faster |
| diagonal | 1 × 3 | 504.0 | 251.0 | 2.01× faster |
| log1p | 3 elements | 244.5 | 121.5 | 2.01× faster |
| where(condition): 1d | 512 elements | 1,230.0 | 610.0 | 2.02× faster |
| integer divmod | 3 elements, int64 | 584.7 | 289.0 | 2.02× faster |
| arctan2 | 3 elements | 281.3 | 139.0 | 2.02× faster |
| array split | 3 elements | 3,819.0 | 1,885.0 | 2.03× faster |
| diagonal | 32 × 32 | 505.5 | 249.5 | 2.03× faster |
| integer divide | 1,024 elements, int64 | 1,287.0 | 634.6 | 2.03× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 335.0 | 2.03× faster |
| integer true divide | 1,024 elements, int64 | 1,286.9 | 633.0 | 2.03× faster |
| Array method: astype | 3 elements | 235.9 | 115.9 | 2.04× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| split | 1,024 elements | 4,977.0 | 2,441.0 | 2.04× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,363.3 | 668.3 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,335.0 | 1,140.0 | 2.05× faster |
| copy | 1,024 elements | 467.0 | 228.0 | 2.05× faster |
| divide | 3 elements | 266.3 | 130.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 5,400.0 | 2.06× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,110.0 | 540.0 | 2.06× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.5 | 182.0 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 325.0 | 2.06× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| sinh | 3 elements | 265.0 | 127.5 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,850.0 | 5,700.0 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| minimum | 3 elements | 262.2 | 125.6 | 2.09× faster |
| normalize | 1,024 elements | 1,908.3 | 914.1 | 2.09× faster |
| tan | 3 elements | 237.2 | 113.6 | 2.09× faster |
| signbit | 3 elements | 243.5 | 116.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 200.0 | 2.10× faster |
| where | 1,024 elements | 1,104.6 | 524.5 | 2.11× faster |
| Arguments: astype dtype | 8 × 3, float64 | 295.0 | 140.0 | 2.11× faster |
| fmin.different | 3 elements | 241.5 | 114.5 | 2.11× faster |
| logical and | 3 elements | 278.3 | 131.9 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| integer not equal | 3 elements, int64 | 258.1 | 121.7 | 2.12× faster |
| integer power | 3 elements, int64 | 256.6 | 120.9 | 2.12× faster |
| maximum | 3 elements | 276.8 | 130.3 | 2.12× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,135.1 | 15,585.1 | 2.13× faster |
| integer equal | 3 elements, int64 | 270.6 | 127.2 | 2.13× faster |
| bitwise xor | 3 elements | 257.8 | 120.7 | 2.14× faster |
| bitwise and | 3 elements | 261.3 | 122.1 | 2.14× faster |
| integer greater | 3 elements, int64 | 257.4 | 120.2 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| take | 1,024 elements | 1,764.5 | 822.5 | 2.15× faster |
| bitwise or | 3 elements | 271.3 | 126.1 | 2.15× faster |
| isnan | 3 elements | 248.5 | 115.5 | 2.15× faster |
| squeeze | 1 × 16 × 64 | 232.5 | 108.0 | 2.15× faster |
| Array protocol: pickle | 3 int64 elements | 4,182.8 | 1,942.8 | 2.15× faster |
| Output reuse: stack | 512 × 3, float64 | 4,770.0 | 2,215.0 | 2.15× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 650.0 | 2.15× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,300.0 | 2.15× faster |
| arange | 3 elements | 311.6 | 144.6 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 5,800.0 | 2.16× faster |
| hypot | 3 elements | 281.6 | 130.6 | 2.16× faster |
| ceil | 3 elements | 247.0 | 114.5 | 2.16× faster |
| isscalar | 1,024 elements | 527.5 | 244.5 | 2.16× faster |
| integer less | 3 elements, int64 | 258.7 | 119.9 | 2.16× faster |
| greater | 3 elements | 270.6 | 125.3 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,550.0 | 5,800.0 | 2.16× faster |
| copy | 3 elements | 300.0 | 138.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| left shift | 3 elements | 272.4 | 125.4 | 2.17× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,000.0 | 2,300.0 | 2.17× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 4,600.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,500.0 | 690.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,200.0 | 7,450.0 | 2.17× faster |
| Output reuse: take | 512 × 3, float64 | 2,110.0 | 970.0 | 2.18× faster |
| frombuffer | 1,024 elements | 221.0 | 101.5 | 2.18× faster |
| sign | 3 elements | 236.7 | 108.5 | 2.18× faster |
| isfinite | 3 elements | 250.0 | 114.5 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 5,450.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| greater equal | 3 elements | 280.3 | 128.2 | 2.19× faster |
| integer greater equal | 3 elements, int64 | 260.2 | 119.0 | 2.19× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,500.0 | 1,600.0 | 2.19× faster |
| isscalar | 3 elements | 529.5 | 242.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 6,900.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,100.0 | 2.19× faster |
| frombuffer | 3 elements | 222.5 | 101.5 | 2.19× faster |
| Output reuse: vecdot | 8 × 3, float64 | 680.0 | 310.0 | 2.19× faster |
| integer pow | 3 elements, int64 | 264.6 | 120.6 | 2.19× faster |
| empty like | 1,024 elements | 231.5 | 105.5 | 2.19× faster |
| isinf | 3 elements | 249.5 | 113.5 | 2.20× faster |
| less equal | 3 elements | 278.9 | 126.8 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| equal | 3 elements | 264.5 | 120.0 | 2.20× faster |
| arcsinh | 3 elements | 268.0 | 121.5 | 2.21× faster |
| integer remainder | 3 elements, int64 | 270.7 | 122.6 | 2.21× faster |
| cos | 3 elements | 249.9 | 113.1 | 2.21× faster |
| integer mod | 3 elements, int64 | 259.2 | 117.3 | 2.21× faster |
| size | 1,024 elements | 210.0 | 95.0 | 2.21× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,625.0 | 735.0 | 2.21× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,300.0 | 3,300.0 | 2.21× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,140.0 | 515.0 | 2.21× faster |
| sin | 3 elements | 238.7 | 107.8 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 281.2 | 126.9 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,750.0 | 5,750.0 | 2.22× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 4,600.0 | 2.22× faster |
| integer floor divide | 3 elements, int64 | 270.4 | 121.8 | 2.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,800.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 450.0 | 2.22× faster |
| integer less equal | 3 elements, int64 | 271.8 | 122.2 | 2.22× faster |
| less | 3 elements | 285.9 | 128.5 | 2.22× faster |
| size | 3 elements | 209.5 | 94.0 | 2.23× faster |
| integer add | 3 elements, int64 | 258.8 | 116.0 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| integer minimum | 3 elements, int64 | 270.8 | 120.8 | 2.24× faster |
| integer subtract | 3 elements, int64 | 257.6 | 114.5 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| integer operator.less | 3 elements, int64 | 288.5 | 128.2 | 2.25× faster |
| right shift | 3 elements | 269.4 | 119.4 | 2.26× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,250.0 | 7,200.0 | 2.26× faster |
| integer maximum | 3 elements, int64 | 256.0 | 113.3 | 2.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 1,700.0 | 2.26× faster |
| operator.left shift | 3 elements | 291.2 | 127.9 | 2.28× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,650.0 | 1,600.0 | 2.28× faster |
| split | 3 elements | 4,428.0 | 1,937.5 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 480.0 | 210.0 | 2.29× faster |
| logical not | 3 elements | 235.7 | 103.0 | 2.29× faster |
| integer operator.power | 3 elements, int64 | 280.9 | 122.5 | 2.29× faster |
| fmin | 3 elements | 331.5 | 144.5 | 2.29× faster |
| copysign | 1,024 elements | 705.0 | 307.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 5,300.0 | 2.30× faster |
| not equal | 3 elements | 279.7 | 121.4 | 2.30× faster |
| integer operator.bitwise and | 3 elements, int64 | 291.9 | 126.5 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: fmin | 8 × 3, float64 | 485.0 | 210.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 5,250.0 | 2.32× faster |
| integer multiply | 3 elements, int64 | 270.3 | 116.3 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 467.4 | 201.1 | 2.32× faster |
| arcsinh | 1,024 elements | 6,903.0 | 2,968.5 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 330.0 | 2.33× faster |
| 3D vector component-wise division | pre-existing rows | 297.2 | 127.1 | 2.34× faster |
| integer operator.multiply | 3 elements, int64 | 287.9 | 123.0 | 2.34× faster |
| positive | 3 elements | 248.0 | 105.9 | 2.34× faster |
| arccos | 3 elements | 254.3 | 108.5 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,150.0 | 2.35× faster |
| Output reuse: subtract | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 6,850.0 | 2.35× faster |
| integer operator.bitwise or | 3 elements, int64 | 289.1 | 122.8 | 2.35× faster |
| invert | 3 elements | 233.8 | 99.2 | 2.36× faster |
| integer operator.greater equal | 3 elements, int64 | 286.2 | 121.3 | 2.36× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,960.0 | 830.0 | 2.36× faster |
| integer operator.less equal | 3 elements, int64 | 287.8 | 121.8 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| integer positive | 3 elements, int64 | 235.7 | 99.7 | 2.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 805.0 | 340.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,210.0 | 930.0 | 2.38× faster |
| integer operator.equal | 3 elements, int64 | 288.5 | 121.2 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 900.0 | 2.39× faster |
| bitwise invert | 3 elements | 243.8 | 101.9 | 2.39× faster |
| operator.floordiv | 3 elements | 290.9 | 121.5 | 2.39× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| integer operator.not equal | 3 elements, int64 | 290.5 | 121.0 | 2.40× faster |
| integer abs | 3 elements, int64 | 232.3 | 96.7 | 2.40× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,580.0 | 1,490.0 | 2.40× faster |
| integer absolute | 3 elements, int64 | 232.7 | 96.8 | 2.40× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 439.9 | 182.8 | 2.41× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,100.0 | 2.41× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 440.0 | 2.41× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 5,000.0 | 2.42× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,350.0 | 5,100.0 | 2.42× faster |
| Array method: prod | 3 elements | 438.5 | 181.0 | 2.42× faster |
| Output reuse: hypot | 8 × 3, float64 | 570.0 | 235.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,150.0 | 2.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 550.0 | 2.44× faster |
| vstack | 1,024 elements | 1,647.5 | 675.5 | 2.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,830.0 | 750.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,150.0 | 1,700.0 | 2.44× faster |
| bitwise not | 3 elements | 242.7 | 99.3 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| sqrt | 3 elements | 228.9 | 93.5 | 2.45× faster |
| Output reuse: fmax | 8 × 3, float64 | 490.0 | 200.0 | 2.45× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,112.0 | 3,702.0 | 2.46× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,300.0 | 2.46× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,890.0 | 3,200.0 | 2.47× faster |
| 3D vector unary plus | pre-existing rows | 256.8 | 104.1 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,610.0 | 1,460.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,970.0 | 1,200.0 | 2.48× faster |
| operator.xor | 3 elements | 301.4 | 121.7 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,100.0 | 2.49× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,700.0 | 4,300.0 | 2.49× faster |
| integer operator.remainder | 3 elements, int64 | 291.3 | 117.0 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,570.0 | 630.0 | 2.49× faster |
| integer operator.greater | 3 elements, int64 | 302.1 | 120.9 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: maximum | 8 × 3, float64 | 500.0 | 200.0 | 2.50× faster |
| Output reuse: minimum | 8 × 3, float64 | 500.0 | 200.0 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 290.5 | 116.0 | 2.50× faster |
| result type | 1,024 elements | 181.4 | 72.4 | 2.51× faster |
| result type | 3 elements | 172.5 | 68.8 | 2.51× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 5,300.0 | 2.51× faster |
| integer operator.subtract | 3 elements, int64 | 305.0 | 121.1 | 2.52× faster |
| operator.right shift | 3 elements | 301.8 | 119.8 | 2.52× faster |
| integer negative | 3 elements, int64 | 249.5 | 99.0 | 2.52× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,235.0 | 490.0 | 2.52× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.1 | 4,180.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| Output reuse: copysign | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| column stack | 3 elements | 1,118.0 | 442.0 | 2.53× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,300.0 | 2.54× faster |
| bool | scalar 3 | 183.0 | 72.0 | 2.54× faster |
| 3D vector absolute value | pre-existing rows | 248.4 | 97.7 | 2.54× faster |
| 2D vector unary plus | pre-existing rows | 266.3 | 104.7 | 2.54× faster |
| absolute | 3 elements | 245.8 | 96.6 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,960.0 | 770.0 | 2.55× faster |
| where(condition): 2d | 512 × 2 | 4,310.0 | 1,690.0 | 2.55× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,220.0 | 870.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Arguments: index range | 512 × 3, float64 | 17,110.0 | 6,695.0 | 2.56× faster |
| repeat | 1,024 elements | 1,907.5 | 744.5 | 2.56× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,350.0 | 2.56× faster |
| integer operator.absolute | 3 elements, int64 | 252.9 | 98.6 | 2.56× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.positive | 3 elements, int64 | 267.5 | 103.8 | 2.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 3,800.0 | 2.58× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,660.0 | 1,030.0 | 2.58× faster |
| 2D vector absolute value | pre-existing rows | 237.9 | 91.9 | 2.59× faster |
| diag | 32 elements | 942.5 | 364.0 | 2.59× faster |
| integer operator.invert | 3 elements, int64 | 255.1 | 98.4 | 2.59× faster |
| unravel index | 3 elements | 508.5 | 196.0 | 2.59× faster |
| shape | 1,024 elements | 191.0 | 73.5 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 3,800.0 | 2.61× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,905.0 | 730.0 | 2.61× faster |
| 2D vector negation | pre-existing rows | 257.1 | 98.4 | 2.61× faster |
| Arguments: unique equal nan | 512 elements | 7,175.0 | 2,745.0 | 2.61× faster |
| negative | 3 elements | 244.0 | 93.3 | 2.62× faster |
| Array method: max | 3 elements | 400.3 | 153.0 | 2.62× faster |
| bool | scalar 1,024 | 186.0 | 71.0 | 2.62× faster |
| full | 1,024 elements | 697.5 | 266.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,200.0 | 2.62× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 5,400.0 | 2.63× faster |
| integer operator.positive | 1,024 elements, int64 | 517.6 | 196.7 | 2.63× faster |
| Output reuse: less | 8 × 3, float64 | 500.0 | 190.0 | 2.63× faster |
| Output reuse: greater equal | 8 × 3, float64 | 500.0 | 190.0 | 2.63× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,080.0 | 410.0 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 182.0 | 69.0 | 2.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,200.0 | 2.64× faster |
| Output reuse: equal | 8 × 3, float64 | 490.0 | 185.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,900.0 | 4,100.0 | 2.66× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,900.0 | 4,100.0 | 2.66× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,200.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,200.0 | 450.0 | 2.67× faster |
| nonzero | 3 elements | 413.0 | 154.5 | 2.67× faster |
| around.decimals | 3 elements | 1,592.5 | 595.5 | 2.67× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,725.0 | 645.0 | 2.67× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 4,000.0 | 2.68× faster |
| abs | 3 elements | 249.2 | 93.1 | 2.68× faster |
| Output reuse: positive | 512 × 3, float64 | 830.0 | 310.0 | 2.68× faster |
| round.decimals | 3 elements | 1,617.5 | 604.0 | 2.68× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,365.0 | 880.0 | 2.69× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 4,200.0 | 2.69× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,900.0 | 2.69× faster |
| Output reuse: stack | 8 × 3, float64 | 1,700.0 | 630.0 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,460.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Array method: min | 3 elements | 400.3 | 148.2 | 2.70× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 5,900.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,305.0 | 480.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| unravel index | 1,024 elements | 1,839.0 | 675.0 | 2.72× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| count nonzero | 3 elements | 222.5 | 81.5 | 2.73× faster |
| squared distance | 1,024 elements | 1,313.1 | 480.2 | 2.73× faster |
| integer operator.negative | 3 elements, int64 | 272.3 | 99.5 | 2.74× faster |
| 3D vector negation | pre-existing rows | 270.2 | 98.3 | 2.75× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 820.0 | 2.76× faster |
| vstack | 3 elements | 1,251.5 | 454.0 | 2.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,905.0 | 690.0 | 2.76× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,460.0 | 890.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,300.0 | 4,800.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: not equal | 8 × 3, float64 | 500.0 | 180.0 | 2.78× faster |
| Output reuse: less equal | 8 × 3, float64 | 500.0 | 180.0 | 2.78× faster |
| Output reuse: greater | 8 × 3, float64 | 500.0 | 180.0 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 690.0 | 2.78× faster |
| sinh | 1,024 elements | 6,791.0 | 2,439.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 4,200.0 | 2.79× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 5,600.0 | 2.79× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,170.0 | 420.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| array equal | 1,024 elements | 1,225.5 | 437.0 | 2.80× faster |
| nonzero | 1,024 elements | 2,290.0 | 813.5 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| outer | 1,024 elements | 6,749.0 | 2,394.0 | 2.82× faster |
| stack | 1,024 elements | 1,822.6 | 645.9 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,600.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,150.0 | 2.83× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 4,200.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,300.0 | 2.84× faster |
| tan | 1,024 elements | 4,376.5 | 1,541.3 | 2.84× faster |
| eye | 32 × 32 | 997.0 | 351.0 | 2.84× faster |
| array equiv | 3 elements | 1,132.0 | 398.0 | 2.84× faster |
| sin | 1,024 elements | 4,149.4 | 1,457.2 | 2.85× faster |
| reshape | 1,024 elements | 527.0 | 185.0 | 2.85× faster |
| array equiv | 1,024 elements | 1,461.5 | 512.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 294.5 | 103.0 | 2.86× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,190.0 | 415.0 | 2.87× faster |
| full like | 1,024 elements | 847.5 | 295.5 | 2.87× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,210.0 | 420.0 | 2.88× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 3,850.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| Output reuse: clip | 8 × 3, float64 | 1,480.0 | 510.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,950.0 | 1,700.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,794.0 | 615.5 | 2.91× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| clip | 1,024 elements | 1,715.7 | 586.7 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,050.0 | 2,400.0 | 2.94× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,310.0 | 2.95× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,950.0 | 660.1 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,100.0 | 2,400.0 | 2.96× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 780.0 | 2.96× faster |
| Output reuse: sum | 512 × 3, float64 | 5,065.0 | 1,710.0 | 2.96× faster |
| nanmin | 1,024 elements, finite/NaN | 1,816.5 | 612.5 | 2.97× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 4,300.0 | 2.98× faster |
| diag | 3 elements | 761.0 | 255.5 | 2.98× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 7,150.0 | 2,400.0 | 2.98× faster |
| Arguments: interp period | 512 elements | 9,940.0 | 3,330.0 | 2.98× faster |
| divmod | 3 elements | 602.5 | 201.8 | 2.99× faster |
| Array method: any | 3 elements | 727.5 | 243.0 | 2.99× faster |
| isneginf | 1,024 elements | 1,094.5 | 365.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 550.0 | 3.00× faster |
| random.randint | 1,024 elements | 8,846.0 | 2,936.5 | 3.01× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,650.0 | 2,200.0 | 3.02× faster |
| int64 | scalar 3 | 212.0 | 70.0 | 3.03× faster |
| intp | scalar 3 | 212.0 | 70.0 | 3.03× faster |
| transpose | 16 × 64 | 328.0 | 108.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 5,200.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| int64 | scalar 1,024 | 212.0 | 69.5 | 3.05× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 4,050.5 | 3.06× faster |
| all | 1,024 elements | 1,432.8 | 467.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,750.0 | 2,200.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| intp | scalar 1,024 | 213.5 | 69.5 | 3.07× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,500.0 | 3.08× faster |
| arccos | 1,024 elements | 4,547.6 | 1,473.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| flatnonzero | 1,024 elements | 2,666.5 | 862.0 | 3.09× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 620.0 | 200.0 | 3.10× faster |
| eye | 2 × 2 | 758.0 | 244.5 | 3.10× faster |
| Output reuse: std | 512 × 3, float64 | 15,910.0 | 5,120.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| diff | 1,024 elements | 1,638.5 | 526.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,400.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,400.0 | 3.12× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 2,000.0 | 640.0 | 3.12× faster |
| ones | 1,024 elements | 885.5 | 283.0 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,100.0 | 3.14× faster |
| reshape | 3 elements | 536.5 | 171.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| random.rand | 3 elements | 401.5 | 127.5 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,000.0 | 3.15× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,395.0 | 760.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 3,800.0 | 3.16× faster |
| Array protocol: iter | 3 int64 elements | 471.8 | 149.2 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| stack | 3 elements | 1,363.7 | 429.9 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| array equal | 3 elements | 871.0 | 274.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,600.0 | 4,900.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| sort | 3 elements, non-monotonic | 567.5 | 177.5 | 3.20× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,095.0 | 4,710.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,750.0 | 2,100.0 | 3.21× faster |
| Arguments: std correction | 512 × 3, float64 | 15,110.1 | 4,700.0 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 8,050.0 | 2,500.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| trace | 32 × 32 | 751.0 | 232.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,250.0 | 4,700.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,265.0 | 690.0 | 3.28× faster |
| around | 1,024 elements | 901.5 | 274.5 | 3.28× faster |
| Array method: sum | 1,024 elements | 556.0 | 169.2 | 3.29× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,270.0 | 690.0 | 3.29× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,275.0 | 690.0 | 3.30× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,550.0 | 470.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| matmul | 1,024 elements | 928.5 | 281.3 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| linspace: dtype=float64 | 512 samples | 3,705.0 | 1,120.0 | 3.31× faster |
| positive | 1,024 elements | 674.4 | 203.7 | 3.31× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: index range | 8 × 3, float64 | 1,550.0 | 465.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,350.0 | 700.0 | 3.36× faster |
| Output reuse: argmax | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| matmul | 3 elements | 502.2 | 148.8 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 320.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,250.0 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,677.5 | 1,379.0 | 3.39× faster |
| fliplr | 3 elements | 277.0 | 81.5 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,070.0 | 4,720.0 | 3.40× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,660.0 | 780.0 | 3.41× faster |
| Array protocol: repr | 1,024 int64 elements | 18,630.5 | 5,461.5 | 3.41× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,050.0 | 3.41× faster |
| round | 1,024 elements | 896.4 | 262.5 | 3.41× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 4,700.0 | 3.43× faster |
| Array method: any | 1,024 elements | 873.5 | 254.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| broadcast arrays | 1,024 elements | 902.5 | 260.5 | 3.46× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 750.0 | 3.47× faster |
| trace | 1 × 3 | 771.5 | 222.0 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| linspace: dtype=int64 | 512 samples | 4,420.0 | 1,270.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 610.0 | 3.51× faster |
| transpose | 1 × 3 | 395.5 | 112.5 | 3.52× faster |
| fliplr | 1,024 elements | 288.5 | 82.0 | 3.52× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,250.5 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 1,900.0 | 3.53× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 530.0 | 3.53× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,150.0 | 325.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 530.0 | 3.55× faster |
| broadcast arrays | 3 elements | 928.0 | 261.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,100.0 | 1,150.0 | 3.57× faster |
| distance | 1,024 elements | 1,899.8 | 532.4 | 3.57× faster |
| cos | 1,024 elements | 4,436.0 | 1,240.9 | 3.57× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| ix  | 1,024 elements | 1,712.5 | 477.5 | 3.59× faster |
| vecdot | 3 elements | 403.0 | 112.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 920.1 | 255.0 | 3.61× faster |
| frombuffer.offset | 3 elements | 412.5 | 114.0 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 571.0 | 156.9 | 3.64× faster |
| Array protocol: reversed | 1,024 int64 elements | 25,906.5 | 7,099.0 | 3.65× faster |
| flatnonzero | 3 elements | 755.5 | 207.0 | 3.65× faster |
| operator.matmul | 1,024 elements | 879.0 | 240.5 | 3.65× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,825.0 | 1,320.0 | 3.66× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,720.0 | 470.0 | 3.66× faster |
| frombuffer.offset | 1,024 elements | 414.0 | 113.0 | 3.66× faster |
| moveaxis | 16 × 64 | 2,005.0 | 547.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| moveaxis | 1 × 3 | 2,011.5 | 548.5 | 3.67× faster |
| ones like | 1,024 elements | 1,016.5 | 277.0 | 3.67× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 581.4 | 158.4 | 3.67× faster |
| Output reuse: argmin | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D vector addition | indexed row, tuple as left operand | 587.1 | 158.5 | 3.70× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,350.0 | 900.0 | 3.72× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,350.0 | 900.0 | 3.72× faster |
| Array protocol: iter | 1,024 int64 elements | 26,050.0 | 6,991.0 | 3.73× faster |
| identity | 32 × 32 | 1,372.5 | 367.0 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 592.2 | 158.3 | 3.74× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,770.0 | 740.0 | 3.74× faster |
| isposinf | 1,024 elements | 1,371.5 | 366.0 | 3.75× faster |
| Arguments: searchsorted right | 512 elements | 825.0 | 220.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| diff | 3 elements | 1,356.0 | 361.0 | 3.76× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 580.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,085.0 | 1,350.0 | 3.77× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,020.0 | 800.0 | 3.77× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 596.1 | 157.6 | 3.78× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,400.0 | 370.0 | 3.78× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 240.0 | 3.79× faster |
| Array method: sum | 3 elements | 398.7 | 105.1 | 3.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,125.0 | 1,350.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 579.8 | 152.2 | 3.81× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,830.0 | 480.0 | 3.81× faster |
| ravel multi index | 3 elements | 612.5 | 160.5 | 3.82× faster |
| deg2rad | 1,024 elements | 1,237.8 | 324.3 | 3.82× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 220.0 | 3.82× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,420.0 | 370.0 | 3.84× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,950.0 | 1,550.0 | 3.84× faster |
| meshgrid | two 32-element vectors | 7,861.0 | 2,046.0 | 3.84× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 605.7 | 157.6 | 3.84× faster |
| broadcast shapes | 3 elements | 899.5 | 234.0 | 3.84× faster |
| where | 3 elements | 518.4 | 134.4 | 3.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 585.9 | 151.8 | 3.86× faster |
| inner | 1,024 elements | 889.0 | 229.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: ones like shape | 8 × 3, float64 | 935.0 | 240.0 | 3.90× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,050.1 | 2,310.0 | 3.92× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 582.6 | 148.4 | 3.93× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,160.0 | 3.94× faster |
| broadcast shapes | 1,024 elements | 920.5 | 233.5 | 3.94× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 589.0 | 149.2 | 3.95× faster |
| linspace: dtype=bool | 512 samples | 4,020.0 | 1,015.0 | 3.96× faster |
| integer operator.matmul | 3 elements, int64 | 519.1 | 130.9 | 3.97× faster |
| ix  | 3 elements | 1,832.8 | 461.6 | 3.97× faster |
| hstack | 1,024 elements | 1,410.1 | 354.3 | 3.98× faster |
| 2D vector addition | indexed row, tuple as right operand | 587.2 | 147.5 | 3.98× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,050.0 | 1,260.0 | 4.01× faster |
| dot | 1,024 elements | 825.3 | 205.7 | 4.01× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 603.9 | 150.2 | 4.02× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 617.9 | 153.3 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 594.9 | 147.5 | 4.03× faster |
| linspace: retstep=True | 512 samples | 3,470.0 | 860.0 | 4.03× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,335.0 | 330.0 | 4.05× faster |
| rollaxis | 1 × 3 | 506.0 | 124.5 | 4.06× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,650.0 | 4,085.1 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,500.0 | 1,100.0 | 4.09× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,910.0 | 710.0 | 4.10× faster |
| 3D vector addition | indexed row, tuple as right operand | 609.9 | 148.8 | 4.10× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| take | 3 elements | 652.5 | 159.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector addition | indexed row, tuple as left operand | 626.2 | 151.8 | 4.13× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 3,900.0 | 4.13× faster |
| integer true divide | 3 elements, int64 | 569.6 | 137.5 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as left operand | 496.8 | 119.8 | 4.15× faster |
| Output reuse: var | 512 × 3, float64 | 14,440.0 | 3,480.0 | 4.15× faster |
| integer divide | 3 elements, int64 | 570.9 | 137.5 | 4.15× faster |
| radians | 1,024 elements | 1,275.0 | 306.7 | 4.16× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,045.0 | 6,985.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,130.0 | 990.0 | 4.17× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 4,800.0 | 4.19× faster |
| rollaxis | 16 × 64 | 524.0 | 125.0 | 4.19× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 950.0 | 4.21× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 4,100.0 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 511.3 | 121.1 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: searchsorted right | 8 elements | 845.0 | 200.0 | 4.23× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,015.0 | 7,340.0 | 4.23× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 475.9 | 112.6 | 4.23× faster |
| identity | 2 × 2 | 1,125.5 | 266.0 | 4.23× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 4,800.0 | 4.25× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 900.0 | 4.28× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,850.0 | 900.0 | 4.28× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 489.6 | 114.3 | 4.28× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,160.0 | 1,670.0 | 4.29× faster |
| 2D vector subtraction | existing row, tuple as right operand | 479.5 | 111.5 | 4.30× faster |
| unique: return index | 512 elements | 9,160.0 | 2,130.0 | 4.30× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 498.3 | 115.4 | 4.32× faster |
| squared length | 1,024 elements | 890.7 | 206.1 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 496.6 | 114.6 | 4.33× faster |
| 2D vector addition | existing row, tuple as right operand | 509.2 | 117.2 | 4.34× faster |
| Arguments: var correction | 512 × 3, float64 | 14,585.0 | 3,345.0 | 4.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,525.0 | 3,330.0 | 4.36× faster |
| 3D vector addition | existing row, tuple as left operand | 526.5 | 120.5 | 4.37× faster |
| integer operator.true divide | 3 elements, int64 | 591.9 | 134.8 | 4.39× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,350.0 | 990.0 | 4.39× faster |
| cumsum | 1,024 elements | 4,443.5 | 1,010.0 | 4.40× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,380.0 | 540.0 | 4.41× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,000.0 | 680.0 | 4.41× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 508.9 | 115.3 | 4.41× faster |
| expand dims | 1,024 elements | 1,183.0 | 268.0 | 4.41× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 519.7 | 117.5 | 4.42× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 501.4 | 113.3 | 4.43× faster |
| Output reuse: mean | 512 × 3, float64 | 7,575.0 | 1,710.0 | 4.43× faster |
| operator.matmul | 3 elements | 432.0 | 97.5 | 4.43× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 800.0 | 4.44× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| broadcast to | 3 elements | 1,608.5 | 361.5 | 4.45× faster |
| zeros like: dtype=bool | 8 elements | 890.0 | 200.0 | 4.45× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,610.0 | 810.0 | 4.46× faster |
| 3D vector subtraction | existing row, tuple as left operand | 516.8 | 115.4 | 4.48× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,250.0 | 500.0 | 4.50× faster |
| expand dims | 3 elements | 1,208.0 | 268.0 | 4.51× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,390.0 | 970.0 | 4.53× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,310.0 | 6,025.0 | 4.53× faster |
| 3D vector subtraction | existing row, tuple as right operand | 510.8 | 112.6 | 4.54× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,520.0 | 335.0 | 4.54× faster |
| Array method: all | 3 elements | 684.0 | 150.7 | 4.54× faster |
| full like | 3 elements | 606.5 | 133.5 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,110.0 | 5,960.0 | 4.55× faster |
| std | 1,024 elements | 5,943.0 | 1,305.5 | 4.55× faster |
| argwhere | 1,024 elements | 3,547.6 | 777.9 | 4.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,560.0 | 560.0 | 4.57× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,480.0 | 3,380.0 | 4.58× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,720.0 | 1,025.1 | 4.60× faster |
| broadcast to | 1,024 elements | 1,601.0 | 346.5 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 3D vector addition | existing row, tuple as right operand | 527.9 | 112.7 | 4.68× faster |
| zeros like: dtype=int | 8 elements | 890.0 | 190.0 | 4.68× faster |
| zeros like: dtype=float | 8 elements | 890.0 | 190.0 | 4.68× faster |
| full | 3 elements | 483.0 | 103.0 | 4.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 360.0 | 4.69× faster |
| linspace: endpoint=False | 512 samples | 3,220.0 | 680.0 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| zeros like: dtype=bool | 512 elements | 950.0 | 200.0 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,900.0 | 2,500.0 | 4.76× faster |
| 2D vector addition | existing row, tuple as left operand | 546.5 | 113.6 | 4.81× faster |
| interp.unordered | 3 elements | 557.5 | 115.0 | 4.85× faster |
| degrees | 1,024 elements | 1,270.3 | 261.9 | 4.85× faster |
| rad2deg | 1,024 elements | 1,216.7 | 250.5 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.5 | 4,450.0 | 4.90× faster |
| interp | 3 elements | 556.5 | 113.5 | 4.90× faster |
| inner | 3 elements | 453.0 | 92.0 | 4.92× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 215.0 | 4.93× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 4,500.0 | 4.93× faster |
| repeat | 3 elements | 646.5 | 131.0 | 4.94× faster |
| array | 1,024 elements | 19,359.0 | 3,915.6 | 4.94× faster |
| Output reuse: isneginf | 8 × 3, float64 | 895.0 | 180.0 | 4.97× faster |
| Output reuse: prod | 512 × 3, float64 | 4,825.0 | 970.0 | 4.97× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,185.0 | 5,840.0 | 5.00× faster |
| variable-count repeat | 8 elements, int64, reversed | 3,000.0 | 600.0 | 5.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,710.0 | 5,530.0 | 5.01× faster |
| determinant | 32 × 32 | 6,269.6 | 1,239.3 | 5.06× faster |
| meshgrid | two 3-element vectors | 7,254.0 | 1,432.5 | 5.06× faster |
| unique with inverse indices | 512 elements, int64, reversed | 12,450.0 | 2,450.0 | 5.08× faster |
| 3D vector dot product | pre-existing rows | 394.4 | 77.6 | 5.08× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,020.1 | 5,510.0 | 5.09× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,985.0 | 980.0 | 5.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,435.0 | 675.0 | 5.09× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,550.1 | 5,790.0 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 1,080.0 | 210.0 | 5.14× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,045.0 | 590.0 | 5.16× faster |
| 2D vector cross product | pre-existing rows | 393.6 | 76.1 | 5.17× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,205.0 | 5,040.1 | 5.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,820.0 | 350.0 | 5.20× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,785.0 | 920.0 | 5.20× faster |
| cross | 1,024 × 3 | 16,397.0 | 3,145.7 | 5.21× faster |
| linalg.det | 32 × 32 | 6,327.7 | 1,213.5 | 5.21× faster |
| 2D vector dot product | pre-existing rows | 401.7 | 76.8 | 5.23× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,100.0 | 210.0 | 5.24× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,775.1 | 5,280.0 | 5.26× faster |
| dot | 3 elements | 388.1 | 73.6 | 5.27× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,090.0 | 1,720.0 | 5.28× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 210.0 | 5.29× faster |
| 3D vector squared length | pre-existing rows | 419.3 | 79.1 | 5.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,705.1 | 5,010.0 | 5.33× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,920.0 | 360.0 | 5.33× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,990.0 | 5,050.0 | 5.34× faster |
| zeros like: dtype=float | 512 elements | 1,070.0 | 200.0 | 5.35× faster |
| Array method: mean | 1,024 elements | 1,582.5 | 294.0 | 5.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,835.0 | 340.0 | 5.40× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.0 | 1,550.0 | 5.49× faster |
| Array method: mean | 3 elements | 1,390.5 | 252.5 | 5.51× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,920.0 | 530.0 | 5.51× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,535.0 | 1,730.0 | 5.51× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,120.0 | 200.0 | 5.60× faster |
| Output reuse: sum | 8 × 3, float64 | 1,400.0 | 250.0 | 5.60× faster |
| Output reuse: prod | 8 × 3, float64 | 1,350.0 | 240.0 | 5.62× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,120.0 | 1,260.0 | 5.65× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,840.0 | 500.0 | 5.68× faster |
| 2D vector squared length | pre-existing rows | 429.1 | 75.4 | 5.69× faster |
| hstack | 3 elements | 959.2 | 165.4 | 5.80× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,800.0 | 480.0 | 5.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,420.0 | 1,780.0 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,130.0 | 3,085.0 | 5.88× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,205.0 | 1,730.0 | 5.90× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,835.0 | 1,835.0 | 5.90× faster |
| Output reuse: amax | 8 × 3, float64 | 1,480.0 | 250.0 | 5.92× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,430.0 | 240.0 | 5.96× faster |
| ravel multi index | 1,024 elements | 3,739.5 | 627.0 | 5.96× faster |
| squared length | 3 elements | 441.5 | 73.8 | 5.98× faster |
| isclose | 1,024 elements | 10,504.0 | 1,737.0 | 6.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,525.0 | 2,400.0 | 6.05× faster |
| nansum | 1,024 elements, finite/NaN | 4,323.5 | 711.0 | 6.08× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 6,700.0 | 1,100.0 | 6.09× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,190.0 | 195.0 | 6.10× faster |
| Array protocol: contains | 1,024 int64 elements | 1,315.2 | 215.2 | 6.11× faster |
| diagflat | 32 elements | 2,576.5 | 421.0 | 6.12× faster |
| Output reuse: amin | 8 × 3, float64 | 1,480.0 | 240.0 | 6.17× faster |
| Arguments: unique options | 512 elements | 17,895.0 | 2,900.0 | 6.17× faster |
| Output reuse: any | 8 × 3, float64 | 1,420.0 | 230.0 | 6.17× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| around | 3 elements | 721.5 | 115.5 | 6.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,000.0 | 320.0 | 6.25× faster |
| ones | 3 elements | 612.8 | 98.0 | 6.25× faster |
| Output reuse: all | 8 × 3, float64 | 1,385.0 | 220.0 | 6.30× faster |
| zeros like | 1,024 elements | 1,019.5 | 160.3 | 6.36× faster |
| argmax | 3 elements | 768.0 | 119.5 | 6.43× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,800.0 | 280.0 | 6.43× faster |
| argmin | 3 elements | 766.0 | 117.5 | 6.52× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| unique: return index | 8 elements | 3,090.0 | 470.0 | 6.57× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,300.0 | 500.0 | 6.60× faster |
| random.uniform | 3 elements | 1,084.0 | 164.0 | 6.61× faster |
| sum | 1,024 elements | 1,148.2 | 172.6 | 6.65× faster |
| linspace: dtype=int64 | 8 samples | 3,670.0 | 550.0 | 6.67× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,350.0 | 200.0 | 6.75× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,535.0 | 810.0 | 6.83× faster |
| ones like | 3 elements | 778.5 | 113.0 | 6.89× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| searchsorted | 3 elements | 647.0 | 92.5 | 6.99× faster |
| allclose | 1,024 elements | 11,618.0 | 1,644.5 | 7.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,800.0 | 1,100.0 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| linspace | 1,024 elements | 3,344.9 | 470.7 | 7.11× faster |
| tile | 1,024 elements | 2,274.5 | 320.0 | 7.11× faster |
| argsort | 3 elements, non-monotonic | 892.5 | 125.0 | 7.14× faster |
| fabs | 1,024 elements | 2,140.0 | 299.5 | 7.15× faster |
| linspace: dtype=float64 | 8 samples | 3,230.0 | 450.0 | 7.18× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,370.0 | 190.0 | 7.21× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,245.0 | 1,810.0 | 7.32× faster |
| diagflat | 3 elements | 2,298.0 | 312.0 | 7.37× faster |
| outer | 3 elements | 1,168.0 | 158.0 | 7.39× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,855.0 | 250.0 | 7.42× faster |
| round | 3 elements | 704.2 | 94.8 | 7.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,450.0 | 1,000.0 | 7.45× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,420.0 | 190.0 | 7.47× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 250.0 | 7.48× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,550.0 | 1,000.0 | 7.55× faster |
| zeros like | 3 elements | 767.3 | 101.4 | 7.57× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| linspace: retstep=True | 8 samples | 2,975.1 | 390.0 | 7.63× faster |
| linspace: dtype=bool | 8 samples | 3,470.0 | 450.0 | 7.71× faster |
| interp.unordered | 1,024 elements | 42,050.5 | 5,445.5 | 7.72× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,750.0 | 1,000.0 | 7.75× faster |
| prod | 3 elements | 946.0 | 121.0 | 7.82× faster |
| linspace: endpoint=False | 8 samples | 2,835.0 | 360.0 | 7.88× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 390.0 | 7.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,900.0 | 1,000.0 | 7.90× faster |
| cumsum | 3 elements | 1,011.5 | 126.5 | 8.00× faster |
| Arguments: interp period | 8 elements | 6,500.0 | 800.0 | 8.12× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,480.0 | 180.0 | 8.22× faster |
| cumprod | 3 elements | 1,037.0 | 124.9 | 8.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,500.0 | 900.0 | 8.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| ptp | 3 elements | 1,401.5 | 167.0 | 8.39× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,750.0 | 800.0 | 8.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 900.0 | 8.44× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,880.0 | 220.0 | 8.55× faster |
| amax | 3 elements | 947.4 | 109.5 | 8.65× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,905.0 | 220.0 | 8.66× faster |
| mean | 1,024 elements | 1,855.5 | 213.0 | 8.71× faster |
| 3D vector squared distance | pre-existing rows | 672.2 | 76.6 | 8.78× faster |
| any | 3 elements | 1,345.0 | 152.0 | 8.85× faster |
| 2D vector squared distance | pre-existing rows | 683.6 | 77.2 | 8.85× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,550.0 | 850.0 | 8.88× faster |
| sum | 3 elements | 1,029.4 | 115.2 | 8.94× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| any | 1,024 elements | 1,384.0 | 152.5 | 9.08× faster |
| indices | 2 × 2 | 1,694.5 | 186.0 | 9.11× faster |
| amin | 3 elements | 990.7 | 107.3 | 9.23× faster |
| isposinf | 3 elements | 1,043.5 | 112.5 | 9.28× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 520.0 | 9.44× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,570.0 | 270.0 | 9.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| interp.periodic | 3 elements | 5,643.0 | 585.5 | 9.64× faster |
| isneginf | 3 elements | 1,089.5 | 113.0 | 9.64× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,425.0 | 250.0 | 9.70× faster |
| roll | 1,024 elements | 4,575.5 | 466.0 | 9.82× faster |
| squared distance | 3 elements | 712.2 | 72.4 | 9.84× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,900.0 | 700.0 | 9.86× faster |
| clip | 3 elements | 1,405.6 | 142.4 | 9.87× faster |
| 2D vector length (norm) | pre-existing rows | 829.9 | 83.8 | 9.90× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,000.0 | 700.0 | 10.00× faster |
| linalg.norm | 3 elements | 802.0 | 79.2 | 10.13× faster |
| 3D vector length (norm) | pre-existing rows | 849.2 | 83.8 | 10.13× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 9,265.0 | 910.0 | 10.18× faster |
| Output reuse: mean | 8 × 3, float64 | 2,570.0 | 250.0 | 10.28× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,350.0 | 700.0 | 10.50× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,890.0 | 180.0 | 10.50× faster |
| all | 3 elements | 1,238.9 | 117.8 | 10.52× faster |
| 3D vector distance | pre-existing rows | 1,150.4 | 107.7 | 10.68× faster |
| distance | 3 elements | 1,113.3 | 103.0 | 10.81× faster |
| 2D vector distance | pre-existing rows | 1,150.5 | 103.1 | 11.16× faster |
| mean | 3 elements | 1,663.0 | 148.5 | 11.20× faster |
| determinant | 3 × 3 | 1,555.2 | 134.7 | 11.55× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,200.1 | 190.0 | 11.58× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,950.0 | 600.0 | 11.58× faster |
| nansum | 3 elements, finite/NaN | 2,367.5 | 204.0 | 11.61× faster |
| linalg.det | 3 × 3 | 1,621.7 | 135.9 | 11.93× faster |
| Output reuse: var | 8 × 3, float64 | 5,490.0 | 455.0 | 12.07× faster |
| Output reuse: all | 512 × 3, float64 | 5,815.0 | 480.0 | 12.11× faster |
| Output reuse: std | 8 × 3, float64 | 5,785.0 | 470.0 | 12.31× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,960.0 | 240.0 | 12.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,600.0 | 600.0 | 12.67× faster |
| random.randint | 3 elements | 2,693.0 | 212.5 | 12.67× faster |
| unique: axis=0, return counts | 512 × 2 | 147,040.2 | 11,530.0 | 12.75× faster |
| unique: return counts | 8 elements | 5,550.0 | 430.0 | 12.91× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 159,460.2 | 11,920.0 | 13.38× faster |
| 3D vector normalization | pre-existing rows | 1,315.4 | 97.9 | 13.44× faster |
| linspace | 3 elements | 2,662.7 | 197.6 | 13.48× faster |
| Arguments: unique equal nan | 8 elements | 5,140.0 | 380.0 | 13.53× faster |
| 2D vector normalization | pre-existing rows | 1,314.8 | 95.9 | 13.71× faster |
| unique: axis=0, return index | 512 × 2 | 146,950.2 | 10,610.0 | 13.85× faster |
| argwhere | 3 elements | 1,631.0 | 116.5 | 14.00× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,595.0 | 610.0 | 14.09× faster |
| normalize | 3 elements | 1,284.0 | 90.9 | 14.13× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,625.0 | 660.0 | 14.58× faster |
| roll | 3 elements | 4,304.0 | 290.5 | 14.82× faster |
| nanmax | 3 elements, finite/NaN | 1,704.5 | 110.0 | 15.50× faster |
| nanmin | 3 elements, finite/NaN | 1,683.0 | 107.0 | 15.73× faster |
| tile | 3 elements | 2,061.0 | 128.5 | 16.04× faster |
| Arguments: unique options | 8 elements | 9,720.0 | 590.0 | 16.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,990.0 | 360.0 | 16.64× faster |
| Arguments: var correction | 8 × 3, float64 | 5,670.0 | 340.0 | 16.68× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,860.2 | 11,445.1 | 16.94× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,290.0 | 370.0 | 17.00× faster |
| Array protocol: contains | 3 int64 elements | 1,117.8 | 65.3 | 17.12× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,880.0 | 340.0 | 17.29× faster |
| Arguments: std correction | 8 × 3, float64 | 5,940.0 | 340.0 | 17.47× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,580.0 | 310.0 | 18.00× faster |
| std | 3 elements | 5,176.0 | 205.0 | 25.25× faster |
| unique | 3 elements | 6,000.0 | 220.7 | 27.19× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,130.0 | 680.0 | 29.60× faster |
| unique: axis=0, return index | 8 × 2 | 17,390.0 | 540.0 | 32.20× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,915.0 | 690.0 | 34.66× faster |
| unique: axis=0, return counts | 8 × 2 | 19,655.0 | 560.0 | 35.10× faster |
| isclose | 3 elements | 8,447.0 | 240.0 | 35.20× faster |
| allclose | 3 elements | 9,744.5 | 142.5 | 68.38× faster |
| 3D vector cross product | pre-existing rows | 11,228.0 | 98.7 | 113.76× faster |
| cross | 3 elements | 11,303.5 | 97.0 | 116.53× faster |
| Array protocol: repr | 3 int64 elements | 13,100.0 | 106.7 | 122.77× faster |
| coplanar | 4 points | 13,476.5 | 51.0 | 264.25× faster |
| coplanar | 1,024 points | 691,003.3 | 1,081.5 | 638.93× faster |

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
