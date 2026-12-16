# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 17:54 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1975/1997**
Median nvarray vs NumPy: **2.12× faster** · Average nvarray vs NumPy: **3.62× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: max **NumPy wins** | 1,024 elements | 484.9 | 894.5 | 1.84× slower |
| Array method: min **NumPy wins** | 1,024 elements | 457.2 | 838.7 | 1.83× slower |
| divide **NumPy wins** | 1,024 elements | 454.6 | 650.1 | 1.43× slower |
| true divide **NumPy wins** | 1,024 elements | 460.6 | 647.7 | 1.41× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,483.2 | 2,000.3 | 1.35× slower |
| ptp **NumPy wins** | 1,024 elements | 1,592.0 | 2,070.0 | 1.30× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,312.1 | 1,610.5 | 1.23× slower |
| fmin.different **NumPy wins** | 1,024 elements | 435.0 | 515.0 | 1.18× slower |
| fmin **NumPy wins** | 1,024 elements | 463.5 | 545.0 | 1.18× slower |
| fmax **NumPy wins** | 1,024 elements | 462.5 | 542.0 | 1.17× slower |
| maximum **NumPy wins** | 1,024 elements | 422.6 | 461.8 | 1.09× slower |
| minimum **NumPy wins** | 1,024 elements | 426.6 | 458.1 | 1.07× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 790.0 | 840.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 70.5 | 1.05× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 12,600.0 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 55.6 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 70.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 6,210.0 | 6,380.0 | 1.03× slower |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,950.0 | 11,950.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,007.5 | 71,856.5 | 1.00× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 15,900.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 20,500.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,200.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,800.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 10,350.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,800.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,900.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,850.0 | 14,500.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 5,690.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 15,900.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 11,900.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 6,270.0 | 1.03× faster |
| log1p | 1,024 elements | 4,973.0 | 4,847.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,400.0 | 1.03× faster |
| arctan2 | 1,024 elements | 8,433.5 | 8,213.4 | 1.03× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,250.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,800.0 | 1.03× faster |
| arcsinh | 1,024 elements | 6,850.0 | 6,650.5 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,650.0 | 11,300.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 4,810.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,600.0 | 1.03× faster |
| Array method: tolist | 3 elements | 129.8 | 125.8 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 9,300.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 10,665.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,000.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 5,340.0 | 1.03× faster |
| log10 | 1,024 elements | 5,267.5 | 5,087.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 13,100.0 | 1.04× faster |
| sin | 1,024 elements | 3,921.1 | 3,770.4 | 1.04× faster |
| arccos | 1,024 elements | 4,288.6 | 4,114.6 | 1.04× faster |
| arcsin | 1,024 elements | 4,080.0 | 3,913.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,966.5 | 83,153.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 5,520.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 5,565.0 | 1.05× faster |
| Array protocol: len | 3 int64 elements | 56.4 | 53.6 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,400.0 | 1.05× faster |
| sinh | 1,024 elements | 6,562.0 | 6,233.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 212.1 | 201.3 | 1.05× faster |
| expm1 | 1,024 elements | 3,844.0 | 3,645.0 | 1.05× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 845.0 | 800.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,600.0 | 10,900.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,985.5 | 15,003.0 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 9,100.0 | 1.07× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,225.0 | 9,585.0 | 1.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 8,900.0 | 1.07× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 430.0 | 1.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,500.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 11,300.0 | 1.07× faster |
| arctan | 1,024 elements | 3,438.5 | 3,211.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 10,900.0 | 1.07× faster |
| tan | 1,024 elements | 4,456.0 | 4,150.3 | 1.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,975.0 | 7,420.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 7,160.0 | 1.08× faster |
| Array method: tobytes | 3 elements | 96.1 | 89.0 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 267.3 | 247.2 | 1.08× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,065.0 | 12,080.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,500.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 8,950.0 | 1.08× faster |
| cos | 1,024 elements | 4,306.1 | 3,966.3 | 1.09× faster |
| sin out | 512 elements | 2,370.0 | 2,170.0 | 1.09× faster |
| sqrt | 1,024 elements | 590.5 | 539.7 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,080.1 | 11,890.0 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.0 | 199.5 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| bincount | 1,024 elements | 1,244.0 | 1,109.0 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,975.0 | 67,677.5 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 8,800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 8,350.0 | 1.13× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 790.0 | 1.13× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 14,120.0 | 12,500.0 | 1.13× faster |
| Arguments: bincount weights | 512 elements | 920.0 | 810.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,611.0 | 53,341.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 8,800.0 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,115.0 | 1,860.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 8,300.0 | 1.14× faster |
| negative | 1,024 elements | 388.4 | 340.3 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 390.0 | 1.15× faster |
| pow | 1,024 elements | 7,196.4 | 6,216.6 | 1.16× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 380.0 | 1.16× faster |
| power | 1,024 elements | 6,805.7 | 5,876.6 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Output reuse: power | 512 × 3, float64 | 10,125.0 | 8,710.0 | 1.16× faster |
| Output reuse: ceil | 512 × 3, float64 | 465.0 | 400.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 420.0 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,300.0 | 1.17× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 191.5 | 162.0 | 1.18× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.5 | 121.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,400.0 | 1.19× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 830.0 | 1.19× faster |
| logical and | 1,024 elements | 792.0 | 660.6 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,655.0 | 6,340.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,850.0 | 1.21× faster |
| log2 | 1,024 elements | 3,603.5 | 2,978.0 | 1.21× faster |
| interp | 1,024 elements | 3,430.5 | 2,817.5 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,641.0 | 1,347.0 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 5,700.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,100.0 | 1.22× faster |
| sqrt out | 512 elements | 500.0 | 410.0 | 1.22× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,900.0 | 8,800.0 | 1.24× faster |
| Array method: transpose | 3 elements | 197.0 | 159.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 790.0 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 4,240.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 400.0 | 1.25× faster |
| zeros | 1,024 elements | 199.4 | 159.4 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,800.0 | 8,600.0 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,300.0 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 455.0 | 360.0 | 1.26× faster |
| right shift | 1,024 elements | 550.1 | 434.1 | 1.27× faster |
| Array method: reshape | 1,024 elements | 168.8 | 133.1 | 1.27× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 4,390.0 | 1.27× faster |
| Array method: ravel | 3 elements | 114.1 | 89.8 | 1.27× faster |
| floor | 1,024 elements | 367.1 | 288.7 | 1.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,200.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,200.0 | 1.27× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,300.0 | 1.27× faster |
| Array method: ravel | 1,024 elements | 113.2 | 88.5 | 1.28× faster |
| amax | 1,024 elements | 1,040.0 | 812.4 | 1.28× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 4,200.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| log | 1,024 elements | 3,631.5 | 2,821.0 | 1.29× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 450.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| nvarray | 3 elements | 130.7 | 101.1 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 2,500.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,300.0 | 1.30× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 530.0 | 1.30× faster |
| empty | 1,024 elements | 152.8 | 117.2 | 1.30× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,900.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| operator.right shift | 1,024 elements | 569.4 | 435.4 | 1.31× faster |
| amin | 1,024 elements | 1,046.7 | 799.8 | 1.31× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,344.7 | 1,025.3 | 1.31× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 335.0 | 1.31× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 715.0 | 1.31× faster |
| random.rand | 1,024 elements | 4,047.0 | 3,071.5 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| Output reuse: logical not | 8 × 3, float64 | 290.0 | 220.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| multiply | 1,024 elements | 425.5 | 321.4 | 1.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 600.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,350.0 | 1,010.0 | 1.34× faster |
| Output reuse: arcsin | 8 × 3, float64 | 375.0 | 280.0 | 1.34× faster |
| integer negative | 1,024 elements, int64 | 373.8 | 279.1 | 1.34× faster |
| trunc | 1,024 elements | 386.5 | 288.5 | 1.34× faster |
| ceil | 1,024 elements | 369.7 | 275.4 | 1.34× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,600.0 | 1.35× faster |
| add | 1,024 elements | 437.5 | 324.8 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 1,000.0 | 1.35× faster |
| square | 1,024 elements | 385.0 | 285.0 | 1.35× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 710.0 | 1.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| hypot | 1,024 elements | 4,456.5 | 3,283.0 | 1.36× faster |
| arange | 1,024 elements | 623.0 | 457.5 | 1.36× faster |
| subtract | 1,024 elements | 436.9 | 320.5 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,200.0 | 1.36× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 1,320.0 | 1.37× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 700.0 | 1.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 2,000.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: exp | 512 × 3, float64 | 4,665.0 | 3,390.0 | 1.38× faster |
| empty | 3 elements | 126.6 | 91.8 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| logical xor | 1,024 elements | 853.1 | 617.5 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 260.0 | 1.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| rint | 1,024 elements | 390.0 | 280.5 | 1.39× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 280.0 | 1.39× faster |
| Output reuse: divmod | 8 × 3, float64 | 795.0 | 570.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 250.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 500.0 | 1.40× faster |
| count nonzero | 1,024 elements | 507.0 | 362.0 | 1.40× faster |
| isfinite | 1,024 elements | 355.0 | 252.5 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 270.0 | 1.41× faster |
| unique | 1,024 elements | 8,681.6 | 6,165.9 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,435.0 | 5,280.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,560.0 | 1.41× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 850.0 | 1.41× faster |
| integer operator.negative | 1,024 elements, int64 | 372.9 | 264.1 | 1.41× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,570.0 | 20,230.0 | 1.41× faster |
| isnan | 1,024 elements | 360.5 | 255.0 | 1.41× faster |
| exp | 1,024 elements | 3,196.0 | 2,257.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 600.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Output reuse: radians | 8 × 3, float64 | 305.0 | 215.0 | 1.42× faster |
| absolute | 1,024 elements | 374.9 | 263.8 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,100.0 | 7,800.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,000.0 | 8,400.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| where(condition): 1d | 8 elements | 300.0 | 210.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| random.seed | seed value | 1,454.0 | 1,016.5 | 1.43× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 28,955.0 | 20,200.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 7,600.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,184.7 | 824.8 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| fromiter | 1,024 elements | 14,213.0 | 9,881.0 | 1.44× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| abs | 1,024 elements | 380.3 | 262.9 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,000.0 | 7,600.0 | 1.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,080.0 | 745.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 400.0 | 1.45× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,410.0 | 970.0 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,400.0 | 1.46× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 610.0 | 1.46× faster |
| atleast 1d | 1,024 elements | 206.5 | 141.5 | 1.46× faster |
| Array method: reshape | 3 elements | 167.2 | 114.5 | 1.46× faster |
| flip | 1,024 elements | 342.5 | 234.5 | 1.46× faster |
| Arguments: bincount weights | 8 elements | 380.0 | 260.0 | 1.46× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 390.0 | 1.46× faster |
| concatenate | 3 elements | 393.5 | 269.0 | 1.46× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,718.5 | 1,852.1 | 1.47× faster |
| Array method: astype | 1,024 elements | 451.1 | 307.0 | 1.47× faster |
| isinf | 1,024 elements | 372.5 | 253.5 | 1.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 830.0 | 1.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,639.4 | 1,115.2 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,685.0 | 20,185.0 | 1.47× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,855.0 | 1,940.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 29,730.0 | 20,160.0 | 1.47× faster |
| flip | 3 elements | 345.0 | 233.5 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,300.0 | 1.48× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,970.0 | 20,245.0 | 1.48× faster |
| nvarray | 1,024 elements | 212.9 | 143.8 | 1.48× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 30,090.0 | 20,225.1 | 1.49× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 255.0 | 1.49× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 275.0 | 1.49× faster |
| argmax | 1,024 elements | 1,075.0 | 719.5 | 1.49× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 31,815.0 | 21,290.0 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,995.0 | 3,335.0 | 1.50× faster |
| atleast 1d | 3 elements | 204.5 | 136.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 8,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 400.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,660.0 | 2,440.0 | 1.50× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 260.0 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 375.0 | 250.0 | 1.50× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 560.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 1,926.0 | 1,283.8 | 1.50× faster |
| logical not | 1,024 elements | 668.6 | 444.4 | 1.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 525.0 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 425.0 | 1.51× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 7,700.0 | 1.51× faster |
| array | 3 elements | 219.2 | 145.2 | 1.51× faster |
| squeeze | 1 × 3 | 234.0 | 155.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,815.0 | 3,850.0 | 1.51× faster |
| zeros | 3 elements | 135.4 | 89.6 | 1.51× faster |
| divmod | 1,024 elements | 5,347.6 | 3,538.2 | 1.51× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,230.0 | 1.51× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,150.0 | 760.0 | 1.51× faster |
| less equal | 1,024 elements | 413.9 | 273.5 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 425.0 | 280.0 | 1.52× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 560.0 | 1.52× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| float64 | scalar 1,024 | 123.0 | 81.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| sign | 1,024 elements | 696.2 | 457.7 | 1.52× faster |
| operator.floordiv | 1,024 elements | 1,254.4 | 823.9 | 1.52× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 785.0 | 515.0 | 1.52× faster |
| concatenate | 1,024 elements | 716.0 | 469.0 | 1.53× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 550.1 | 1.53× faster |
| pow | 3 elements | 268.4 | 175.7 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| float64 | scalar 3 | 123.0 | 80.5 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 416.6 | 272.6 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,350.0 | 1.53× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 235.0 | 1.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,845.0 | 4,465.0 | 1.53× faster |
| Output reuse: fmin | 512 × 3, float64 | 845.0 | 550.0 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,698.3 | 1,104.7 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| remainder | 3 elements | 248.7 | 161.5 | 1.54× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 290.2 | 188.4 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 399.3 | 259.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 7,700.0 | 1.55× faster |
| Array method: all | 1,024 elements | 782.2 | 505.9 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 422.4 | 273.1 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 2,100.0 | 1.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 510.0 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,680.0 | 1,730.0 | 1.55× faster |
| deg2rad | 3 elements | 212.0 | 136.8 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 2,070.6 | 1,335.3 | 1.55× faster |
| mod | 3 elements | 249.3 | 160.7 | 1.55× faster |
| indices | 32 × 32 | 2,340.5 | 1,508.5 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,700.0 | 1.56× faster |
| round.decimals | 1,024 elements | 2,140.0 | 1,373.0 | 1.56× faster |
| rad2deg | 3 elements | 215.1 | 138.0 | 1.56× faster |
| iterable | 3 elements | 111.5 | 71.5 | 1.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 840.0 | 1.56× faster |
| less | 1,024 elements | 402.7 | 257.8 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,750.0 | 2,400.0 | 1.56× faster |
| subtract | 3 elements | 241.0 | 154.2 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| iterable | 1,024 elements | 112.0 | 71.5 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,450.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,750.0 | 6,200.0 | 1.57× faster |
| degrees | 3 elements | 215.8 | 137.1 | 1.57× faster |
| mod | 1,024 elements | 4,943.2 | 3,135.1 | 1.58× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,380.0 | 9,750.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Arguments: take clip | 8 × 3, float64 | 790.0 | 500.0 | 1.58× faster |
| greater | 1,024 elements | 430.2 | 272.2 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,200.0 | 1.58× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 31,940.0 | 20,190.0 | 1.58× faster |
| around.decimals | 1,024 elements | 2,184.0 | 1,379.0 | 1.58× faster |
| radians | 3 elements | 221.1 | 139.4 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| left shift | 1,024 elements | 502.5 | 316.0 | 1.59× faster |
| integer not equal | 1,024 elements, int64 | 436.3 | 274.3 | 1.59× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 245.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 5,900.0 | 1.59× faster |
| integer mod | 1,024 elements, int64 | 1,693.9 | 1,062.1 | 1.59× faster |
| integer operator.greater | 1,024 elements, int64 | 415.7 | 260.5 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| not equal | 1,024 elements | 438.4 | 274.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,200.0 | 750.0 | 1.60× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,115.0 | 3,820.0 | 1.60× faster |
| greater equal | 1,024 elements | 437.7 | 273.3 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,450.0 | 5,900.0 | 1.60× faster |
| Array method: copy | 3 elements | 177.8 | 110.9 | 1.60× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,490.0 | 4,670.0 | 1.60× faster |
| floor divide | 1,024 elements | 5,160.3 | 3,214.6 | 1.61× faster |
| integer operator.less equal | 1,024 elements, int64 | 416.7 | 259.5 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| Array method: copy | 1,024 elements | 337.9 | 210.1 | 1.61× faster |
| integer operator.greater equal | 1,024 elements, int64 | 439.7 | 273.1 | 1.61× faster |
| integer operator.equal | 1,024 elements, int64 | 416.3 | 258.2 | 1.61× faster |
| integer operator.less | 1,024 elements, int64 | 443.0 | 273.8 | 1.62× faster |
| power | 3 elements | 277.5 | 171.5 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| bitwise and | 1,024 elements | 496.0 | 306.3 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,495.8 | 1,540.4 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 290.0 | 1.62× faster |
| integer greater equal | 1,024 elements, int64 | 423.4 | 261.2 | 1.62× faster |
| equal | 1,024 elements | 426.7 | 262.6 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,250.0 | 2,000.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| integer less | 1,024 elements, int64 | 418.6 | 257.5 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| var | 1,024 elements | 5,588.0 | 3,423.5 | 1.63× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 490.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 7,100.0 | 1.63× faster |
| add | 3 elements | 247.0 | 151.1 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| random.uniform | 1,024 elements | 5,213.5 | 3,181.5 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| Output reuse: trunc | 8 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,950.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.0 | 6,700.0 | 1.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 6,450.0 | 1.64× faster |
| Array method: flatten | 3 elements | 184.4 | 112.2 | 1.64× faster |
| remainder | 1,024 elements | 4,889.8 | 2,972.1 | 1.65× faster |
| 3D vector component-wise multiplication | pre-existing rows | 266.0 | 161.4 | 1.65× faster |
| operator.left shift | 1,024 elements | 555.1 | 336.8 | 1.65× faster |
| integer add | 1,024 elements, int64 | 471.5 | 284.9 | 1.65× faster |
| multiply | 3 elements | 254.0 | 153.4 | 1.66× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.5 | 159.1 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 6,400.0 | 1.66× faster |
| integer absolute | 1,024 elements, int64 | 435.9 | 263.1 | 1.66× faster |
| integer abs | 1,024 elements, int64 | 437.8 | 264.2 | 1.66× faster |
| bincount | 3 elements | 239.0 | 144.0 | 1.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| bitwise not | 1,024 elements | 444.0 | 266.1 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 970.0 | 1.67× faster |
| 3D vector addition | pre-existing rows | 267.0 | 159.6 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 1,850.0 | 1.68× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 480.5 | 286.6 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,925.0 | 4,130.0 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,550.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| var | 3 elements | 4,884.0 | 2,904.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 2,050.0 | 1.68× faster |
| 3D vector subtraction | pre-existing rows | 267.2 | 158.5 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| prod | 1,024 elements | 2,193.5 | 1,297.0 | 1.69× faster |
| integer operator.invert | 1,024 elements, int64 | 448.4 | 265.1 | 1.69× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 487.5 | 288.2 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| sin out | 8 elements | 340.0 | 200.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| bitwise invert | 1,024 elements | 471.0 | 276.8 | 1.70× faster |
| operator.xor | 1,024 elements | 513.9 | 301.8 | 1.70× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: isinf | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Array method: flatten | 1,024 elements | 337.7 | 197.6 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,300.0 | 3,100.0 | 1.71× faster |
| bitwise xor | 1,024 elements | 490.0 | 286.2 | 1.71× faster |
| integer operator.add | 1,024 elements, int64 | 481.7 | 281.2 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 490.9 | 286.1 | 1.72× faster |
| integer operator.not equal | 1,024 elements, int64 | 453.6 | 263.9 | 1.72× faster |
| integer multiply | 1,024 elements, int64 | 613.6 | 356.9 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,450.0 | 1.72× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| vecdot | 1,024 elements | 843.0 | 488.5 | 1.73× faster |
| integer subtract | 1,024 elements, int64 | 491.0 | 284.3 | 1.73× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,200.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,159.5 | 2,407.5 | 1.73× faster |
| invert | 1,024 elements | 466.6 | 269.9 | 1.73× faster |
| floor divide | 3 elements | 250.2 | 144.7 | 1.73× faster |
| integer operator.absolute | 1,024 elements, int64 | 452.0 | 261.3 | 1.73× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,120.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 3,000.0 | 1.73× faster |
| logical or | 1,024 elements | 745.8 | 428.7 | 1.74× faster |
| 2D vector addition | pre-existing rows | 264.2 | 151.1 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 600.0 | 1.75× faster |
| integer maximum | 1,024 elements, int64 | 421.7 | 240.1 | 1.76× faster |
| fabs | 3 elements | 234.5 | 133.5 | 1.76× faster |
| 2D vector subtraction | pre-existing rows | 277.5 | 157.8 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 335.0 | 1.76× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 335.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| take | 1,024 elements | 1,378.5 | 782.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: concatenate | 8 × 3, float64 | 585.0 | 330.0 | 1.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.1 | 357.2 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 2,100.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,400.0 | 1.79× faster |
| integer minimum | 1,024 elements, int64 | 452.0 | 253.1 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,200.0 | 2,900.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,700.0 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 450.0 | 1.80× faster |
| Output reuse: vecdot | 8 × 3, float64 | 540.0 | 300.0 | 1.80× faster |
| frombuffer.writable | 3 elements | 184.5 | 102.5 | 1.80× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 103.0 | 1.81× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 320.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: take | 8 × 3, float64 | 1,160.0 | 640.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| atleast 2d | 1,024 elements | 373.0 | 205.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 6,700.0 | 1.82× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 4,000.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,900.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| bitwise or | 1,024 elements | 527.3 | 288.0 | 1.83× faster |
| copysign | 3 elements | 262.0 | 143.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| trunc | 3 elements | 242.0 | 131.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| integer power | 1,024 elements, int64 | 1,492.1 | 809.6 | 1.84× faster |
| ndim | 3 elements | 159.5 | 86.5 | 1.84× faster |
| arctan2 | 3 elements | 255.8 | 138.6 | 1.85× faster |
| fmax | 3 elements | 263.0 | 142.5 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 3,400.0 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,720.0 | 16,030.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 480.0 | 1.85× faster |
| ndim | 1,024 elements | 159.5 | 86.0 | 1.85× faster |
| unique: return counts | 512 elements | 7,160.0 | 3,860.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 542.6 | 292.3 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 7,000.0 | 1.86× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 520.0 | 280.0 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,050.0 | 5,400.0 | 1.86× faster |
| argmin | 1,024 elements | 1,075.5 | 576.0 | 1.87× faster |
| signbit | 1,024 elements | 333.5 | 178.5 | 1.87× faster |
| true divide | 3 elements | 250.0 | 133.8 | 1.87× faster |
| square | 3 elements | 236.5 | 126.5 | 1.87× faster |
| fromiter | 3 elements | 461.0 | 246.5 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,400.0 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,895.0 | 4,220.0 | 1.87× faster |
| array split | 1,024 elements | 4,387.0 | 2,342.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 6,400.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 6,400.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,600.0 | 1.88× faster |
| logical xor | 3 elements | 246.1 | 131.0 | 1.88× faster |
| divide | 3 elements | 238.7 | 127.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,750.0 | 1.89× faster |
| atleast 2d | 3 elements | 381.0 | 202.0 | 1.89× faster |
| fmin | 3 elements | 266.0 | 141.0 | 1.89× faster |
| sinh | 3 elements | 251.0 | 133.0 | 1.89× faster |
| arcsinh | 3 elements | 256.0 | 135.5 | 1.89× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| integer divide | 1,024 elements, int64 | 1,217.2 | 641.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,890.0 | 15,185.0 | 1.90× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,700.0 | 1.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 1,260.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| integer true divide | 1,024 elements, int64 | 1,244.7 | 648.8 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,479.9 | 771.3 | 1.92× faster |
| empty like | 3 elements | 204.5 | 106.5 | 1.92× faster |
| arange | 3 elements | 270.0 | 140.6 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,750.0 | 1.93× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 5,600.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| ceil | 3 elements | 218.6 | 113.3 | 1.93× faster |
| operator.divmod | 3 elements | 582.3 | 301.8 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| rint | 3 elements | 232.0 | 119.5 | 1.94× faster |
| integer greater | 3 elements, int64 | 241.9 | 124.5 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 5,700.0 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,504.7 | 771.8 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 630.0 | 1.95× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,305.5 | 665.3 | 1.96× faster |
| isinf | 3 elements | 241.5 | 123.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,500.0 | 1.97× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,600.0 | 1.97× faster |
| Array protocol: pickle | 3 int64 elements | 3,828.3 | 1,941.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,050.0 | 6,100.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,500.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 6,000.0 | 1.98× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,830.0 | 16,020.0 | 1.99× faster |
| logical and | 3 elements | 245.9 | 123.7 | 1.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 920.0 | 1.99× faster |
| diagonal | 32 × 32 | 504.5 | 253.5 | 1.99× faster |
| normalize | 1,024 elements | 1,883.0 | 944.5 | 1.99× faster |
| maximum | 3 elements | 243.7 | 122.2 | 1.99× faster |
| expm1 | 3 elements | 243.5 | 122.0 | 2.00× faster |
| split | 1,024 elements | 4,937.5 | 2,472.5 | 2.00× faster |
| hypot | 3 elements | 258.3 | 129.3 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 900.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 399.0 | 199.5 | 2.00× faster |
| where | 1,024 elements | 1,059.5 | 527.4 | 2.01× faster |
| diagonal | 1 × 3 | 503.0 | 250.0 | 2.01× faster |
| arctan | 3 elements | 238.0 | 118.0 | 2.02× faster |
| integer less | 3 elements, int64 | 254.6 | 126.2 | 2.02× faster |
| integer mod | 3 elements, int64 | 242.8 | 120.3 | 2.02× faster |
| logical or | 3 elements | 259.2 | 128.3 | 2.02× faster |
| interp.periodic | 1,024 elements | 25,071.0 | 12,404.5 | 2.02× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,310.0 | 1,140.0 | 2.03× faster |
| log1p | 3 elements | 247.5 | 122.0 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| bitwise or | 3 elements | 253.1 | 124.6 | 2.03× faster |
| integer not equal | 3 elements, int64 | 244.0 | 120.1 | 2.03× faster |
| integer less equal | 3 elements, int64 | 240.9 | 118.5 | 2.03× faster |
| Array method: astype | 3 elements | 231.8 | 114.0 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 5,450.0 | 2.04× faster |
| bitwise xor | 3 elements | 241.0 | 118.3 | 2.04× faster |
| integer power | 3 elements, int64 | 240.9 | 118.2 | 2.04× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 260.0 | 2.04× faster |
| Output reuse: take | 512 × 3, float64 | 2,020.0 | 990.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| bitwise and | 3 elements | 242.0 | 118.3 | 2.05× faster |
| integer subtract | 3 elements, int64 | 241.2 | 117.6 | 2.05× faster |
| integer operator.less | 3 elements, int64 | 261.2 | 127.3 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 245.2 | 119.5 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| log2 | 3 elements | 241.5 | 117.5 | 2.06× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,090.0 | 530.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,650.0 | 2.06× faster |
| arccos | 3 elements | 224.2 | 108.8 | 2.06× faster |
| 3D vector component-wise division | pre-existing rows | 258.2 | 125.1 | 2.06× faster |
| signbit | 3 elements | 235.5 | 114.0 | 2.07× faster |
| less | 3 elements | 247.7 | 119.9 | 2.07× faster |
| not equal | 3 elements | 245.5 | 118.8 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,500.0 | 2.07× faster |
| less equal | 3 elements | 258.6 | 125.1 | 2.07× faster |
| right shift | 3 elements | 242.1 | 117.1 | 2.07× faster |
| log10 | 3 elements | 254.5 | 123.0 | 2.07× faster |
| Output reuse: divide | 8 × 3, float64 | 435.0 | 210.0 | 2.07× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,140.0 | 15,485.0 | 2.08× faster |
| Output reuse: not equal | 512 × 3, float64 | 685.0 | 330.0 | 2.08× faster |
| equal | 3 elements | 247.0 | 118.9 | 2.08× faster |
| minimum | 3 elements | 257.3 | 123.8 | 2.08× faster |
| exp | 3 elements | 238.0 | 114.5 | 2.08× faster |
| left shift | 3 elements | 242.7 | 116.6 | 2.08× faster |
| log | 3 elements | 242.5 | 116.5 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 720.0 | 2.08× faster |
| integer equal | 3 elements, int64 | 261.5 | 125.5 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 245.6 | 117.8 | 2.08× faster |
| linalg.norm | 1,024 elements | 1,252.1 | 600.3 | 2.09× faster |
| copy | 1,024 elements | 472.5 | 226.5 | 2.09× faster |
| array split | 3 elements | 3,862.5 | 1,851.0 | 2.09× faster |
| arcsin | 3 elements | 254.0 | 121.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| integer pow | 3 elements, int64 | 251.3 | 119.7 | 2.10× faster |
| Output reuse: minimum | 8 × 3, float64 | 420.0 | 200.0 | 2.10× faster |
| bitwise invert | 3 elements | 215.3 | 102.5 | 2.10× faster |
| integer add | 3 elements, int64 | 240.8 | 114.4 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,600.0 | 2.11× faster |
| integer positive | 3 elements, int64 | 215.6 | 102.2 | 2.11× faster |
| isfinite | 3 elements | 245.0 | 116.0 | 2.11× faster |
| cos | 3 elements | 218.4 | 103.3 | 2.11× faster |
| integer multiply | 3 elements, int64 | 241.1 | 114.0 | 2.11× faster |
| sin | 3 elements | 220.8 | 104.3 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,900.0 | 5,600.0 | 2.12× faster |
| Output reuse: add | 8 × 3, float64 | 425.0 | 200.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 7,100.0 | 2.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,700.0 | 6,900.0 | 2.13× faster |
| integer operator.greater | 3 elements, int64 | 264.8 | 124.2 | 2.13× faster |
| floor | 3 elements | 228.9 | 107.3 | 2.13× faster |
| greater equal | 3 elements | 268.3 | 125.7 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,450.0 | 2.14× faster |
| isscalar | 1,024 elements | 533.5 | 249.5 | 2.14× faster |
| isnan | 3 elements | 243.0 | 113.5 | 2.14× faster |
| tan | 3 elements | 230.1 | 107.4 | 2.14× faster |
| 2D vector component-wise division | pre-existing rows | 262.9 | 122.7 | 2.14× faster |
| integer remainder | 3 elements, int64 | 250.0 | 116.6 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 2,000.0 | 2.15× faster |
| fmin.different | 3 elements | 239.0 | 111.0 | 2.15× faster |
| frombuffer | 1,024 elements | 222.0 | 103.0 | 2.16× faster |
| integer negative | 3 elements, int64 | 212.2 | 98.4 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| column stack | 1,024 elements | 1,676.0 | 775.5 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| frombuffer | 3 elements | 221.0 | 102.0 | 2.17× faster |
| greater | 3 elements | 270.2 | 124.3 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,900.0 | 6,850.0 | 2.18× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,400.0 | 3,400.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 830.0 | 2.18× faster |
| logical not | 3 elements | 219.6 | 100.7 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| integer positive | 1,024 elements, int64 | 433.6 | 198.5 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| size | 3 elements | 197.5 | 90.0 | 2.19× faster |
| size | 1,024 elements | 197.5 | 90.0 | 2.19× faster |
| integer minimum | 3 elements, int64 | 239.4 | 109.0 | 2.20× faster |
| squeeze | 1 × 16 × 64 | 234.0 | 106.5 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,650.0 | 5,300.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| integer abs | 3 elements, int64 | 212.9 | 96.7 | 2.20× faster |
| isscalar | 3 elements | 531.5 | 241.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,350.0 | 2.21× faster |
| result type | 1,024 elements | 165.0 | 74.6 | 2.21× faster |
| copy | 3 elements | 304.5 | 137.5 | 2.21× faster |
| sign | 3 elements | 220.8 | 99.6 | 2.22× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,175.0 | 530.0 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,530.0 | 690.0 | 2.22× faster |
| integer operator.multiply | 3 elements, int64 | 264.6 | 119.1 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 900.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,350.0 | 2.22× faster |
| integer operator.equal | 3 elements, int64 | 265.7 | 119.4 | 2.23× faster |
| operator.floordiv | 3 elements | 264.5 | 118.8 | 2.23× faster |
| integer absolute | 3 elements, int64 | 213.1 | 95.7 | 2.23× faster |
| integer operator.less equal | 3 elements, int64 | 264.1 | 118.4 | 2.23× faster |
| integer operator.not equal | 3 elements, int64 | 264.8 | 118.5 | 2.23× faster |
| positive | 3 elements | 218.1 | 97.6 | 2.23× faster |
| Output reuse: subtract | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| integer maximum | 3 elements, int64 | 251.8 | 112.5 | 2.24× faster |
| operator.right shift | 3 elements | 277.4 | 123.9 | 2.24× faster |
| Output reuse: stack | 512 × 3, float64 | 4,715.0 | 2,100.0 | 2.25× faster |
| integer operator.power | 3 elements, int64 | 272.0 | 121.0 | 2.25× faster |
| bitwise not | 3 elements | 218.8 | 97.3 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.9 | 117.9 | 2.26× faster |
| integer operator.greater equal | 3 elements, int64 | 265.9 | 117.6 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| split | 3 elements | 4,388.5 | 1,939.0 | 2.26× faster |
| operator.xor | 3 elements | 267.5 | 118.0 | 2.27× faster |
| empty like | 1,024 elements | 240.0 | 105.5 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,800.0 | 2.28× faster |
| invert | 3 elements | 222.1 | 97.4 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,240.0 | 540.0 | 2.30× faster |
| integer operator.bitwise and | 3 elements, int64 | 274.6 | 119.4 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 930.0 | 2.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,765.0 | 1,200.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,950.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| operator.left shift | 3 elements | 290.2 | 125.0 | 2.32× faster |
| copysign | 1,024 elements | 717.0 | 308.5 | 2.32× faster |
| integer operator.add | 3 elements, int64 | 265.4 | 114.1 | 2.33× faster |
| sqrt | 3 elements | 221.0 | 94.8 | 2.33× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,700.0 | 3,300.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| negative | 3 elements | 219.6 | 93.9 | 2.34× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 448.4 | 190.8 | 2.35× faster |
| integer operator.subtract | 3 elements, int64 | 264.2 | 112.3 | 2.35× faster |
| absolute | 3 elements | 216.4 | 91.9 | 2.35× faster |
| integer operator.remainder | 3 elements, int64 | 267.1 | 113.2 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 3D vector absolute value | pre-existing rows | 218.2 | 92.3 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: maximum | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 220.2 | 92.5 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,630.0 | 3,185.0 | 2.40× faster |
| integer operator.positive | 1,024 elements, int64 | 450.6 | 187.8 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 3D vector negation | pre-existing rows | 234.1 | 97.3 | 2.41× faster |
| integer operator.positive | 3 elements, int64 | 232.7 | 96.7 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 1,100.0 | 2.41× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 220.0 | 2.41× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,520.0 | 630.0 | 2.41× faster |
| result type | 3 elements | 166.0 | 68.7 | 2.42× faster |
| integer operator.invert | 3 elements, int64 | 233.2 | 96.5 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| Array method: max | 3 elements | 379.8 | 156.2 | 2.43× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| Arguments: tobytes order | 512 × 3, float64 | 805.0 | 330.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: copysign | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,800.0 | 4,000.0 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,500.0 | 1,020.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,200.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,209.5 | 3,750.5 | 2.46× faster |
| abs | 3 elements | 228.2 | 92.7 | 2.46× faster |
| vstack | 1,024 elements | 1,678.0 | 681.5 | 2.46× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,750.0 | 710.0 | 2.46× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 640.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 445.0 | 180.0 | 2.47× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 730.0 | 2.48× faster |
| integer operator.absolute | 3 elements, int64 | 231.9 | 93.4 | 2.48× faster |
| 2D vector negation | pre-existing rows | 237.2 | 95.5 | 2.48× faster |
| Output reuse: round | 8 × 3, float64 | 770.0 | 310.0 | 2.48× faster |
| integer operator.negative | 3 elements, int64 | 243.6 | 98.0 | 2.49× faster |
| 2D vector unary plus | pre-existing rows | 241.4 | 97.0 | 2.49× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,420.0 | 2.49× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,195.0 | 880.0 | 2.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 300.0 | 2.50× faster |
| repeat | 1,024 elements | 1,868.0 | 746.0 | 2.50× faster |
| 3D vector unary plus | pre-existing rows | 245.6 | 97.8 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| Array method: prod | 3 elements | 438.5 | 173.5 | 2.53× faster |
| Output reuse: greater | 8 × 3, float64 | 430.0 | 170.0 | 2.53× faster |
| Array method: min | 3 elements | 374.2 | 147.9 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 760.0 | 2.55× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 470.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,100.0 | 430.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 480.0 | 2.56× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| unravel index | 1,024 elements | 1,793.0 | 695.5 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,300.0 | 2.58× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 4,400.0 | 1,690.0 | 2.60× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,625.0 | 1,390.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 900.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,250.0 | 2.61× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,810.0 | 690.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| bool | scalar 1,024 | 188.0 | 71.5 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 820.0 | 2.63× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 820.0 | 2.63× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| around.decimals | 3 elements | 1,554.5 | 589.5 | 2.64× faster |
| shape | 3 elements | 183.5 | 69.5 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| diag | 32 elements | 989.5 | 372.5 | 2.66× faster |
| bool | scalar 3 | 190.0 | 71.5 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| Output reuse: less | 8 × 3, float64 | 455.0 | 170.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,035.0 | 6,360.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 720.0 | 2.68× faster |
| nonzero | 3 elements | 411.5 | 153.5 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,750.0 | 2.69× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 850.0 | 2.69× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,150.0 | 2.70× faster |
| ones | 1,024 elements | 768.4 | 284.9 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 300.0 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,975.0 | 1,470.0 | 2.70× faster |
| Output reuse: equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,200.0 | 4,500.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| full | 1,024 elements | 724.0 | 266.5 | 2.72× faster |
| Arguments: unique equal nan | 512 elements | 7,325.0 | 2,695.0 | 2.72× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,050.0 | 4,800.0 | 2.72× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,250.0 | 2.72× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| round.decimals | 3 elements | 1,599.0 | 585.5 | 2.73× faster |
| divmod | 3 elements | 542.4 | 198.3 | 2.74× faster |
| vstack | 3 elements | 1,256.5 | 458.5 | 2.74× faster |
| squared distance | 1,024 elements | 1,368.0 | 497.1 | 2.75× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 290.0 | 2.76× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,050.0 | 2,550.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,900.0 | 4,300.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| array equal | 1,024 elements | 1,092.5 | 394.5 | 2.77× faster |
| column stack | 3 elements | 1,203.5 | 432.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,458.0 | 7,681.8 | 2.79× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 550.0 | 2.80× faster |
| clip | 1,024 elements | 1,642.8 | 584.3 | 2.81× faster |
| stack | 1,024 elements | 1,795.2 | 637.7 | 2.82× faster |
| reshape | 1,024 elements | 517.0 | 183.5 | 2.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 2,200.0 | 2.82× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| diag | 3 elements | 749.5 | 264.5 | 2.83× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: stack | 8 × 3, float64 | 1,740.0 | 600.0 | 2.90× faster |
| Arguments: interp period | 512 elements | 9,600.0 | 3,310.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 770.0 | 2.91× faster |
| outer | 1,024 elements | 6,626.5 | 2,275.0 | 2.91× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.0 | 490.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,200.0 | 5,200.0 | 2.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,787.0 | 610.5 | 2.93× faster |
| full like | 1,024 elements | 866.5 | 295.5 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,790.0 | 610.0 | 2.93× faster |
| count nonzero | 3 elements | 224.5 | 76.5 | 2.93× faster |
| eye | 32 × 32 | 1,012.5 | 345.0 | 2.93× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| transpose | 1 × 3 | 311.5 | 105.5 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 490.0 | 2.96× faster |
| all | 1,024 elements | 1,325.1 | 446.8 | 2.97× faster |
| Array method: any | 3 elements | 736.5 | 247.5 | 2.98× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.5 | 2,550.0 | 2.98× faster |
| transpose | 16 × 64 | 314.0 | 105.0 | 2.99× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 317.0 | 106.0 | 2.99× faster |
| intp | scalar 1,024 | 211.0 | 70.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,810.0 | 600.0 | 3.02× faster |
| random.randint | 1,024 elements | 9,708.5 | 3,214.5 | 3.02× faster |
| eye | 2 × 2 | 743.0 | 246.0 | 3.02× faster |
| int64 | scalar 1,024 | 214.5 | 71.0 | 3.02× faster |
| Array protocol: iter | 3 int64 elements | 454.0 | 150.2 | 3.02× faster |
| isneginf | 1,024 elements | 1,105.0 | 365.5 | 3.02× faster |
| Output reuse: sum | 512 × 3, float64 | 5,170.0 | 1,710.0 | 3.02× faster |
| nonzero | 1,024 elements | 2,434.5 | 804.5 | 3.03× faster |
| array equiv | 3 elements | 1,039.5 | 342.0 | 3.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,650.0 | 2,500.0 | 3.06× faster |
| random.rand | 3 elements | 413.5 | 135.0 | 3.06× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,330.0 | 760.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,150.0 | 3.07× faster |
| intp | scalar 3 | 213.5 | 69.5 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| positive | 1,024 elements | 606.1 | 196.7 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| linspace: dtype=float64 | 512 samples | 3,315.0 | 1,075.0 | 3.08× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 690.0 | 3.09× faster |
| Array protocol: repr | 1,024 int64 elements | 17,676.5 | 5,723.6 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,020.0 | 330.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| int64 | scalar 3 | 218.5 | 70.5 | 3.10× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| flatnonzero | 1,024 elements | 2,673.5 | 862.0 | 3.10× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,960.0 | 630.0 | 3.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 680.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,900.0 | 3.12× faster |
| stack | 3 elements | 1,310.0 | 419.3 | 3.12× faster |
| Arguments: std correction | 512 × 3, float64 | 15,620.0 | 4,990.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,300.0 | 3.13× faster |
| Array protocol: iter | 1,024 int64 elements | 21,864.0 | 6,976.2 | 3.13× faster |
| reshape | 3 elements | 524.5 | 166.5 | 3.15× faster |
| Array method: sum | 1,024 elements | 531.6 | 168.7 | 3.15× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,030.0 | 640.0 | 3.17× faster |
| trace | 32 × 32 | 754.0 | 237.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| round | 1,024 elements | 845.0 | 263.4 | 3.21× faster |
| Output reuse: std | 512 × 3, float64 | 15,595.0 | 4,860.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,700.0 | 3.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,100.0 | 4,700.0 | 3.21× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 635.0 | 3.23× faster |
| matmul | 3 elements | 484.7 | 150.1 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| sort | 3 elements, non-monotonic | 561.0 | 173.5 | 3.23× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,045.0 | 320.0 | 3.27× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,535.0 | 470.0 | 3.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,160.0 | 660.0 | 3.27× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 235.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| around | 1,024 elements | 904.0 | 273.5 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,100.0 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| array equal | 3 elements | 851.0 | 256.0 | 3.32× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,640.0 | 4,695.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| matmul | 1,024 elements | 941.4 | 282.1 | 3.34× faster |
| diff | 1,024 elements | 1,714.0 | 512.0 | 3.35× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,480.0 | 740.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,620.0 | 1,376.9 | 3.36× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 515.1 | 153.5 | 3.36× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,785.0 | 4,700.0 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,020.0 | 600.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.0 | 565.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,100.0 | 2,100.0 | 3.38× faster |
| fliplr | 1,024 elements | 277.5 | 82.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.6 | 148.9 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| ix  | 1,024 elements | 1,699.8 | 501.4 | 3.39× faster |
| Array method: any | 1,024 elements | 864.0 | 254.5 | 3.39× faster |
| fliplr | 3 elements | 277.0 | 81.5 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 230.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,860.0 | 540.0 | 3.44× faster |
| trace | 1 × 3 | 767.0 | 222.5 | 3.45× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Array method: sum | 3 elements | 366.9 | 105.3 | 3.48× faster |
| linspace: dtype=int64 | 512 samples | 3,980.0 | 1,140.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,750.0 | 500.0 | 3.50× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 531.8 | 151.5 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.7 | 152.8 | 3.51× faster |
| 2D vector addition | indexed row, tuple as right operand | 539.5 | 153.3 | 3.52× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 480.0 | 3.52× faster |
| ix  | 3 elements | 1,660.0 | 471.1 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,000.0 | 1,700.0 | 3.53× faster |
| distance | 1,024 elements | 1,843.1 | 521.8 | 3.53× faster |
| moveaxis | 16 × 64 | 2,059.5 | 583.0 | 3.53× faster |
| where | 3 elements | 479.0 | 135.3 | 3.54× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 240.0 | 3.54× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,080.0 | 1,430.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D vector addition | indexed row, tuple as left operand | 530.5 | 149.0 | 3.56× faster |
| flatnonzero | 3 elements | 741.0 | 208.0 | 3.56× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 526.9 | 147.8 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 531.7 | 149.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,060.0 | 1,410.0 | 3.59× faster |
| frombuffer.offset | 1,024 elements | 411.0 | 114.5 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 563.6 | 156.8 | 3.59× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,570.1 | 1,270.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| frombuffer.offset | 3 elements | 412.5 | 114.5 | 3.60× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 531.9 | 147.2 | 3.61× faster |
| vecdot | 3 elements | 407.0 | 112.5 | 3.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,040.0 | 840.0 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| 3D vector addition | indexed row, tuple as left operand | 546.8 | 150.1 | 3.64× faster |
| ones like | 1,024 elements | 1,019.5 | 279.0 | 3.65× faster |
| 2D vector subtraction | existing row, tuple as left operand | 427.8 | 116.7 | 3.67× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 547.7 | 149.4 | 3.67× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,200.0 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 210.0 | 3.67× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 429.6 | 116.9 | 3.67× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 340.0 | 3.68× faster |
| moveaxis | 1 × 3 | 2,039.0 | 554.5 | 3.68× faster |
| integer divide | 3 elements, int64 | 513.3 | 139.2 | 3.69× faster |
| integer operator.matmul | 3 elements, int64 | 464.1 | 125.7 | 3.69× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,880.0 | 780.0 | 3.69× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,655.0 | 1,530.0 | 3.70× faster |
| broadcast arrays | 3 elements | 926.5 | 250.5 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 200.0 | 3.70× faster |
| 2D vector addition | existing row, tuple as left operand | 423.7 | 114.3 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.0 | 149.1 | 3.72× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: mean | 512 × 3, float64 | 6,380.0 | 1,710.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 553.8 | 148.4 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 820.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,265.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| operator.matmul | 1,024 elements | 863.5 | 229.5 | 3.76× faster |
| linspace: dtype=bool | 512 samples | 3,580.0 | 950.0 | 3.77× faster |
| diff | 3 elements | 1,353.5 | 359.0 | 3.77× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| isposinf | 1,024 elements | 1,381.0 | 365.5 | 3.78× faster |
| integer true divide | 3 elements, int64 | 523.7 | 138.6 | 3.78× faster |
| hstack | 1,024 elements | 1,406.7 | 370.8 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,900.0 | 500.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 558.1 | 146.5 | 3.81× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,970.0 | 1,040.0 | 3.82× faster |
| 3D vector addition | indexed row, tuple as right operand | 567.7 | 148.7 | 3.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 446.3 | 116.7 | 3.82× faster |
| meshgrid | two 32-element vectors | 7,832.0 | 2,046.0 | 3.83× faster |
| ravel multi index | 3 elements | 619.0 | 161.0 | 3.84× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 445.2 | 115.6 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 421.6 | 109.4 | 3.85× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| broadcast arrays | 1,024 elements | 949.0 | 246.0 | 3.86× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,390.0 | 360.0 | 3.86× faster |
| identity | 32 × 32 | 1,393.0 | 360.0 | 3.87× faster |
| radians | 1,024 elements | 1,181.8 | 304.8 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| deg2rad | 1,024 elements | 1,180.6 | 303.5 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,310.0 | 3.89× faster |
| 2D vector subtraction | existing row, tuple as right operand | 445.4 | 114.4 | 3.89× faster |
| 3D vector addition | existing row, tuple as left operand | 447.4 | 114.9 | 3.89× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| broadcast shapes | 1,024 elements | 894.0 | 229.5 | 3.90× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 454.6 | 116.4 | 3.91× faster |
| 2D vector addition | existing row, tuple as right operand | 450.3 | 115.2 | 3.91× faster |
| Array method: all | 3 elements | 616.2 | 156.3 | 3.94× faster |
| 3D vector subtraction | existing row, tuple as left operand | 447.4 | 113.3 | 3.95× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,180.0 | 4,090.0 | 3.96× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,425.0 | 360.0 | 3.96× faster |
| broadcast shapes | 3 elements | 907.5 | 228.0 | 3.98× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,950.0 | 990.0 | 3.99× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,010.0 | 750.0 | 4.01× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 466.9 | 116.3 | 4.01× faster |
| integer operator.true divide | 3 elements, int64 | 550.5 | 136.7 | 4.03× faster |
| squared length | 1,024 elements | 865.9 | 215.0 | 4.03× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 443.1 | 109.4 | 4.05× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 485.3 | 118.9 | 4.08× faster |
| take | 3 elements | 649.0 | 159.0 | 4.08× faster |
| dot | 1,024 elements | 837.4 | 205.1 | 4.08× faster |
| array equiv | 1,024 elements | 1,964.5 | 481.0 | 4.08× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,405.0 | 7,440.0 | 4.09× faster |
| identity | 2 × 2 | 1,097.0 | 267.5 | 4.10× faster |
| rollaxis | 1 × 3 | 500.5 | 122.0 | 4.10× faster |
| zeros like: dtype=bool | 8 elements | 780.0 | 190.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: amax | 512 × 3, float64 | 8,905.0 | 2,160.0 | 4.12× faster |
| inner | 1,024 elements | 944.0 | 228.0 | 4.14× faster |
| rollaxis | 16 × 64 | 505.5 | 122.0 | 4.14× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,990.0 | 720.0 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,265.0 | 7,000.0 | 4.18× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,415.1 | 6,300.0 | 4.19× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,650.0 | 1,100.0 | 4.23× faster |
| 3D vector addition | existing row, tuple as right operand | 468.1 | 110.5 | 4.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,360.0 | 1,710.0 | 4.30× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,740.0 | 1,100.0 | 4.31× faster |
| 3D vector subtraction | existing row, tuple as right operand | 469.1 | 108.8 | 4.31× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,420.0 | 560.0 | 4.32× faster |
| 2D vector cross product | pre-existing rows | 335.7 | 77.5 | 4.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,340.0 | 770.0 | 4.34× faster |
| unique: return index | 512 elements | 8,560.0 | 1,970.0 | 4.35× faster |
| Output reuse: var | 512 × 3, float64 | 15,140.0 | 3,475.0 | 4.36× faster |
| zeros like: dtype=bool | 512 elements | 830.0 | 190.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,800.0 | 1,550.0 | 4.39× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,350.0 | 535.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,449.0 | 1,006.5 | 4.42× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 640.0 | 4.42× faster |
| expand dims | 3 elements | 1,183.0 | 267.0 | 4.43× faster |
| operator.matmul | 3 elements | 429.5 | 96.5 | 4.45× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 960.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| degrees | 1,024 elements | 1,178.9 | 261.6 | 4.51× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,490.0 | 330.0 | 4.52× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,270.0 | 3,380.0 | 4.52× faster |
| Arguments: var correction | 512 × 3, float64 | 15,170.0 | 3,340.0 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,595.0 | 6,270.0 | 4.56× faster |
| expand dims | 1,024 elements | 1,220.0 | 267.5 | 4.56× faster |
| broadcast to | 1,024 elements | 1,594.5 | 349.5 | 4.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| std | 1,024 elements | 5,933.5 | 1,290.5 | 4.60× faster |
| full like | 3 elements | 621.0 | 134.5 | 4.62× faster |
| argwhere | 1,024 elements | 3,444.4 | 745.7 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 170.0 | 4.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,500.0 | 4.68× faster |
| broadcast to | 3 elements | 1,601.5 | 338.5 | 4.73× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,590.0 | 970.0 | 4.73× faster |
| full | 3 elements | 478.0 | 101.0 | 4.73× faster |
| dot | 3 elements | 364.2 | 76.6 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,650.0 | 2,450.0 | 4.76× faster |
| 3D vector dot product | pre-existing rows | 350.9 | 73.7 | 4.76× faster |
| zeros like: dtype=int | 512 elements | 955.0 | 200.0 | 4.78× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 370.0 | 4.78× faster |
| inner | 3 elements | 456.0 | 95.0 | 4.80× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,985.0 | 3,330.0 | 4.80× faster |
| array | 1,024 elements | 19,455.0 | 4,009.8 | 4.85× faster |
| repeat | 3 elements | 633.0 | 129.5 | 4.89× faster |
| meshgrid | two 3-element vectors | 7,226.0 | 1,475.5 | 4.90× faster |
| rad2deg | 1,024 elements | 1,249.7 | 255.0 | 4.90× faster |
| interp | 3 elements | 591.0 | 120.5 | 4.90× faster |
| interp.unordered | 3 elements | 563.0 | 114.5 | 4.92× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,840.0 | 980.0 | 4.94× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,730.0 | 350.0 | 4.94× faster |
| zeros like: dtype=float | 512 elements | 945.0 | 190.0 | 4.97× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 170.0 | 5.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,960.0 | 590.0 | 5.02× faster |
| 2D vector dot product | pre-existing rows | 366.3 | 73.0 | 5.02× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 645.0 | 5.05× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,550.0 | 5,830.0 | 5.07× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,160.0 | 5,540.0 | 5.08× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,020.0 | 200.0 | 5.10× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,600.0 | 5,530.0 | 5.17× faster |
| linalg.det | 32 × 32 | 6,227.8 | 1,200.3 | 5.19× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,765.0 | 340.0 | 5.19× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,550.0 | 490.0 | 5.20× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 365.0 | 5.23× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,720.0 | 5.24× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,860.0 | 5,310.0 | 5.25× faster |
| cross | 1,024 × 3 | 16,341.5 | 3,107.8 | 5.26× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,970.0 | 5,300.0 | 5.28× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 240.0 | 5.29× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,740.0 | 515.0 | 5.32× faster |
| Array method: mean | 1,024 elements | 1,593.5 | 298.5 | 5.34× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,490.0 | 5,510.0 | 5.35× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,020.0 | 190.0 | 5.37× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 500.0 | 5.38× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.0 | 1,860.0 | 5.43× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,560.0 | 5.44× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,230.0 | 5,005.0 | 5.44× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 200.0 | 5.45× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,240.0 | 1,875.0 | 5.46× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,780.0 | 5,260.0 | 5.47× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,915.0 | 1,990.0 | 5.48× faster |
| determinant | 32 × 32 | 6,624.8 | 1,192.7 | 5.55× faster |
| Array method: mean | 3 elements | 1,412.0 | 252.0 | 5.60× faster |
| 3D vector squared length | pre-existing rows | 391.9 | 69.8 | 5.61× faster |
| squared length | 3 elements | 393.4 | 69.7 | 5.64× faster |
| 2D vector squared length | pre-existing rows | 391.5 | 68.8 | 5.69× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| hstack | 3 elements | 958.9 | 168.2 | 5.70× faster |
| Arguments: unique options | 512 elements | 16,570.0 | 2,880.0 | 5.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,410.0 | 2,330.0 | 5.76× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,300.0 | 920.0 | 5.76× faster |
| Output reuse: amax | 8 × 3, float64 | 1,385.0 | 240.0 | 5.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,186.1 | 205.0 | 5.79× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 330.0 | 5.79× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,330.0 | 1,265.0 | 5.79× faster |
| Output reuse: prod | 8 × 3, float64 | 1,275.0 | 220.0 | 5.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 550.0 | 5.82× faster |
| ones | 3 elements | 541.8 | 92.7 | 5.84× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,080.0 | 2,890.0 | 5.91× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,125.0 | 190.0 | 5.92× faster |
| isclose | 1,024 elements | 10,287.0 | 1,733.5 | 5.93× faster |
| diagflat | 32 elements | 2,564.0 | 431.0 | 5.95× faster |
| Output reuse: any | 8 × 3, float64 | 1,315.0 | 220.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 280.0 | 6.07× faster |
| ravel multi index | 1,024 elements | 3,843.5 | 630.0 | 6.10× faster |
| Output reuse: all | 8 × 3, float64 | 1,355.0 | 220.0 | 6.16× faster |
| nansum | 1,024 elements, finite/NaN | 4,399.0 | 709.5 | 6.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,080.0 | 170.0 | 6.35× faster |
| around | 3 elements | 732.0 | 114.5 | 6.39× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,205.0 | 810.0 | 6.43× faster |
| sum | 1,024 elements | 1,118.5 | 173.3 | 6.45× faster |
| linspace: dtype=int64 | 8 samples | 3,295.0 | 510.0 | 6.46× faster |
| zeros like | 1,024 elements | 959.6 | 148.0 | 6.48× faster |
| unique: return index | 8 elements | 2,800.0 | 430.0 | 6.51× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| argmax | 3 elements | 780.0 | 118.5 | 6.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,320.0 | 200.0 | 6.60× faster |
| argmin | 3 elements | 792.0 | 118.0 | 6.71× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,800.0 | 1,900.0 | 6.74× faster |
| linspace: dtype=float64 | 8 samples | 2,855.0 | 420.0 | 6.80× faster |
| linspace | 1,024 elements | 3,287.3 | 481.3 | 6.83× faster |
| ones like | 3 elements | 773.5 | 113.0 | 6.85× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| random.uniform | 3 elements | 1,189.5 | 173.5 | 6.86× faster |
| allclose | 1,024 elements | 11,468.0 | 1,639.5 | 6.99× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,330.0 | 190.0 | 7.00× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,260.0 | 180.0 | 7.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 950.0 | 7.05× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| unravel index | 3 elements | 1,402.5 | 197.5 | 7.10× faster |
| tile | 1,024 elements | 2,239.5 | 314.5 | 7.12× faster |
| linspace: retstep=True | 8 samples | 2,650.0 | 370.0 | 7.16× faster |
| linspace: dtype=bool | 8 samples | 3,090.0 | 430.0 | 7.19× faster |
| interp.unordered | 1,024 elements | 41,369.5 | 5,755.5 | 7.19× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 340.0 | 7.21× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,290.0 | 1,705.0 | 7.21× faster |
| fabs | 1,024 elements | 2,128.5 | 295.0 | 7.22× faster |
| round | 3 elements | 678.7 | 94.0 | 7.22× faster |
| diagflat | 3 elements | 2,256.5 | 312.5 | 7.22× faster |
| searchsorted | 3 elements | 661.0 | 91.5 | 7.22× faster |
| zeros like | 3 elements | 674.9 | 93.0 | 7.26× faster |
| Arguments: interp period | 8 elements | 5,830.0 | 800.0 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| outer | 3 elements | 1,095.0 | 150.0 | 7.30× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,700.0 | 7.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 240.0 | 7.38× faster |
| isneginf | 3 elements | 835.5 | 112.5 | 7.43× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,860.0 | 250.0 | 7.44× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,000.0 | 7.50× faster |
| argsort | 3 elements, non-monotonic | 936.5 | 124.5 | 7.52× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,365.0 | 180.0 | 7.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 400.0 | 7.67× faster |
| any | 3 elements | 1,197.0 | 155.0 | 7.72× faster |
| prod | 3 elements | 957.0 | 123.5 | 7.75× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| cumprod | 3 elements | 1,019.8 | 124.1 | 8.22× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.0 | 220.0 | 8.27× faster |
| cumsum | 3 elements | 1,062.0 | 126.5 | 8.40× faster |
| amax | 3 elements | 929.6 | 110.6 | 8.41× faster |
| amin | 3 elements | 930.5 | 108.5 | 8.58× faster |
| sum | 3 elements | 960.4 | 111.5 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| any | 1,024 elements | 1,346.5 | 153.5 | 8.77× faster |
| 2D vector squared distance | pre-existing rows | 647.2 | 73.1 | 8.85× faster |
| 3D vector squared distance | pre-existing rows | 658.8 | 74.3 | 8.87× faster |
| mean | 1,024 elements | 1,890.5 | 213.0 | 8.88× faster |
| ptp | 3 elements | 1,452.5 | 163.5 | 8.88× faster |
| 2D vector length (norm) | pre-existing rows | 754.3 | 84.6 | 8.92× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,410.0 | 270.0 | 8.93× faster |
| squared distance | 3 elements | 656.6 | 73.2 | 8.97× faster |
| isposinf | 3 elements | 1,029.5 | 113.5 | 9.07× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,850.0 | 750.0 | 9.13× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,840.0 | 200.0 | 9.20× faster |
| 3D vector length (norm) | pre-existing rows | 746.6 | 81.0 | 9.22× faster |
| clip | 3 elements | 1,317.8 | 142.0 | 9.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| indices | 2 × 2 | 1,727.0 | 185.5 | 9.31× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 520.0 | 9.38× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,785.0 | 190.0 | 9.39× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| distance | 3 elements | 1,031.9 | 109.3 | 9.44× faster |
| linalg.norm | 3 elements | 746.8 | 79.1 | 9.44× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,390.0 | 250.0 | 9.56× faster |
| all | 3 elements | 1,123.0 | 114.7 | 9.79× faster |
| roll | 1,024 elements | 4,522.5 | 458.0 | 9.87× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,950.0 | 600.0 | 9.92× faster |
| 2D vector distance | pre-existing rows | 1,092.2 | 109.4 | 9.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,440.0 | 240.0 | 10.17× faster |
| interp.periodic | 3 elements | 5,653.5 | 556.0 | 10.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,490.0 | 830.0 | 10.23× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,300.0 | 700.0 | 10.43× faster |
| Output reuse: all | 512 × 3, float64 | 5,020.0 | 480.0 | 10.46× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,616.5 | 1,937.5 | 10.64× faster |
| 3D vector distance | pre-existing rows | 1,104.8 | 103.6 | 10.66× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,500.0 | 600.0 | 10.83× faster |
| determinant | 3 × 3 | 1,479.6 | 136.2 | 10.86× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,550.0 | 600.0 | 10.92× faster |
| mean | 3 elements | 1,661.0 | 149.0 | 11.15× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,120.0 | 190.0 | 11.16× faster |
| linalg.det | 3 × 3 | 1,489.0 | 131.3 | 11.34× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,672.0 | 1,689.0 | 11.65× faster |
| nansum | 3 elements, finite/NaN | 2,371.5 | 203.0 | 11.68× faster |
| unique: axis=0, return counts | 512 × 2 | 136,860.1 | 11,540.0 | 11.86× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,730.0 | 230.0 | 11.87× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,150.0 | 600.0 | 11.92× faster |
| Output reuse: std | 8 × 3, float64 | 5,545.0 | 450.0 | 12.32× faster |
| unique: return counts | 8 elements | 5,080.0 | 410.0 | 12.39× faster |
| linspace | 3 elements | 2,450.8 | 196.3 | 12.48× faster |
| Output reuse: var | 8 × 3, float64 | 5,265.0 | 420.0 | 12.54× faster |
| 3D vector normalization | pre-existing rows | 1,177.1 | 91.1 | 12.92× faster |
| Arguments: unique equal nan | 8 elements | 4,965.0 | 380.0 | 13.07× faster |
| 2D vector normalization | pre-existing rows | 1,182.6 | 89.6 | 13.20× faster |
| normalize | 3 elements | 1,214.4 | 91.2 | 13.32× faster |
| argwhere | 3 elements | 1,623.7 | 121.8 | 13.33× faster |
| unique: axis=0, return index | 512 × 2 | 140,130.0 | 10,510.0 | 13.33× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 151,455.0 | 11,280.0 | 13.43× faster |
| random.randint | 3 elements | 3,015.5 | 220.5 | 13.68× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,820.0 | 570.0 | 13.72× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,825.0 | 610.0 | 14.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,390.0 | 370.0 | 14.57× faster |
| roll | 3 elements | 4,309.0 | 288.5 | 14.94× faster |
| tile | 3 elements | 1,958.5 | 129.5 | 15.12× faster |
| Arguments: unique options | 8 elements | 8,840.0 | 580.0 | 15.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,645.0 | 360.0 | 15.68× faster |
| Arguments: var correction | 8 × 3, float64 | 5,350.0 | 340.0 | 15.74× faster |
| Array protocol: contains | 3 int64 elements | 1,024.2 | 64.7 | 15.83× faster |
| nanmin | 3 elements, finite/NaN | 1,692.0 | 106.0 | 15.96× faster |
| Arguments: std correction | 8 × 3, float64 | 5,605.0 | 350.0 | 16.01× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,560.0 | 340.0 | 16.35× faster |
| nanmax | 3 elements, finite/NaN | 1,749.0 | 106.5 | 16.42× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,305.0 | 310.0 | 17.11× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 201,925.1 | 11,510.0 | 17.54× faster |
| unique | 3 elements | 4,800.0 | 224.0 | 21.43× faster |
| std | 3 elements | 5,232.5 | 209.0 | 25.04× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,555.0 | 675.0 | 28.97× faster |
| unique: axis=0, return index | 8 × 2 | 15,915.0 | 520.0 | 30.61× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,285.1 | 730.0 | 31.90× faster |
| unique: axis=0, return counts | 8 × 2 | 18,155.0 | 530.0 | 34.25× faster |
| isclose | 3 elements | 8,370.5 | 239.5 | 34.95× faster |
| allclose | 3 elements | 9,556.0 | 143.0 | 66.83× faster |
| 3D vector cross product | pre-existing rows | 10,971.0 | 100.1 | 109.60× faster |
| cross | 3 elements | 10,996.0 | 94.1 | 116.85× faster |
| Array protocol: repr | 3 int64 elements | 13,160.5 | 109.4 | 120.30× faster |
| coplanar | 4 points | 14,483.5 | 53.0 | 273.27× faster |
| coplanar | 1,024 points | 685,226.6 | 977.0 | 701.36× faster |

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
