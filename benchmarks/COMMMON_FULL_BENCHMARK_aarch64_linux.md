# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 18:23 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1976/1997**
Median nvarray vs NumPy: **2.14× faster** · Average nvarray vs NumPy: **3.61× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: min **NumPy wins** | 1,024 elements | 469.2 | 882.5 | 1.88× slower |
| Array method: max **NumPy wins** | 1,024 elements | 460.9 | 850.8 | 1.85× slower |
| divide **NumPy wins** | 1,024 elements | 458.1 | 678.0 | 1.48× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,379.8 | 1,974.8 | 1.43× slower |
| true divide **NumPy wins** | 1,024 elements | 458.4 | 647.4 | 1.41× slower |
| ptp **NumPy wins** | 1,024 elements | 1,594.0 | 2,069.5 | 1.30× slower |
| fmin **NumPy wins** | 1,024 elements | 461.5 | 555.5 | 1.20× slower |
| fmin.different **NumPy wins** | 1,024 elements | 430.5 | 513.5 | 1.19× slower |
| fmax **NumPy wins** | 1,024 elements | 462.5 | 545.5 | 1.18× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,300.0 | 1,496.4 | 1.15× slower |
| minimum **NumPy wins** | 1,024 elements | 429.4 | 487.7 | 1.14× slower |
| maximum **NumPy wins** | 1,024 elements | 427.8 | 458.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 72.0 | 1.07× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 790.0 | 840.0 | 1.06× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 56.2 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 68.0 | 71.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 70.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 69.0 | 71.0 | 1.03× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, float64/int64, reversed inputs, strided output | 9,050.0 | 9,300.0 | 1.03× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 11,950.0 | 12,000.0 | 1.00× slower |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 13,300.0 | same speed |
| Array protocol: len | 3 int64 elements | 53.5 | 53.4 | 1.00× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 11,300.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 19,800.0 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,400.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 21,550.0 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,600.0 | 15,400.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 12,200.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 9,590.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 11,900.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 10,345.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 7,425.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 19,900.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,800.0 | 1.02× faster |
| arccos | 1,024 elements | 4,279.0 | 4,192.1 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 16,750.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 7,175.0 | 1.02× faster |
| Array method: tolist | 3 elements | 128.3 | 125.5 | 1.02× faster |
| arctan2 | 1,024 elements | 8,393.4 | 8,205.7 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 21,700.0 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 210.3 | 205.4 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 6,060.0 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,835.0 | 5,690.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 6,270.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 9,100.0 | 1.03× faster |
| sinh | 1,024 elements | 6,418.0 | 6,245.0 | 1.03× faster |
| cos | 1,024 elements | 4,274.4 | 4,155.8 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 16,800.0 | 1.03× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,010.0 | 10,670.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 4,810.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,000.0 | 1.03× faster |
| log10 | 1,024 elements | 5,242.0 | 5,072.5 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,530.0 | 5,345.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 11,000.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,058.0 | 3,915.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 10,900.0 | 1.04× faster |
| arcsinh | 1,024 elements | 6,901.5 | 6,647.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,250.0 | 8,900.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,800.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,350.0 | 11,850.0 | 1.04× faster |
| log1p | 1,024 elements | 4,976.0 | 4,773.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 11,200.0 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 5,530.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 5,570.0 | 1.05× faster |
| sqrt | 1,024 elements | 576.0 | 547.8 | 1.05× faster |
| expm1 | 1,024 elements | 3,854.5 | 3,662.5 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,400.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,275.0 | 15,345.0 | 1.06× faster |
| Array method: tobytes | 3 elements | 96.7 | 91.1 | 1.06× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 850.0 | 800.0 | 1.06× faster |
| sin | 1,024 elements | 3,911.1 | 3,677.6 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 92,207.0 | 86,252.5 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,900.0 | 1.07× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,960.0 | 1.08× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,600.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,500.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 10,900.0 | 1.08× faster |
| sin out | 512 elements | 2,240.0 | 2,065.0 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 285.8 | 263.1 | 1.09× faster |
| tan | 1,024 elements | 4,655.0 | 4,285.1 | 1.09× faster |
| arctan | 1,024 elements | 3,526.0 | 3,227.5 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 8,500.0 | 1.09× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,100.0 | 14,700.0 | 1.10× faster |
| Output reuse: trunc | 512 × 3, float64 | 460.0 | 420.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 8,500.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,245.5 | 69,313.0 | 1.10× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 390.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,500.0 | 1.11× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 425.0 | 1.11× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 885.0 | 800.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.5 | 199.5 | 1.12× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,775.0 | 65,232.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 900.0 | 800.0 | 1.12× faster |
| Arguments: bincount weights | 512 elements | 980.0 | 870.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,174.0 | 51,544.5 | 1.13× faster |
| bincount | 1,024 elements | 1,262.0 | 1,105.5 | 1.14× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,050.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,300.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,300.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 2,700.0 | 1.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,080.0 | 11,390.0 | 1.15× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| pow | 1,024 elements | 6,797.3 | 5,882.3 | 1.16× faster |
| power | 1,024 elements | 6,794.6 | 5,875.7 | 1.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,135.0 | 11,295.0 | 1.16× faster |
| Output reuse: power | 512 × 3, float64 | 10,110.0 | 8,685.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,300.0 | 1.17× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 385.0 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,300.0 | 1.17× faster |
| random.rand | 1,024 elements | 3,851.0 | 3,280.0 | 1.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,300.0 | 11,320.0 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 4,000.0 | 1.18× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,250.0 | 1.18× faster |
| Array method: reshape | 1,024 elements | 164.2 | 139.5 | 1.18× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 830.0 | 1.18× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,000.0 | 9,300.0 | 1.18× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,600.0 | 1.19× faster |
| Arguments: asarray copy | 8 × 3, float64 | 155.0 | 130.0 | 1.19× faster |
| logical and | 1,024 elements | 778.9 | 652.1 | 1.19× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 500.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 152.5 | 127.0 | 1.20× faster |
| Array method: ravel | 3 elements | 111.8 | 93.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,950.0 | 2,450.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 4,380.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,300.0 | 1.22× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,725.0 | 6,350.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| sqrt out | 512 elements | 500.0 | 410.0 | 1.22× faster |
| log2 | 1,024 elements | 3,617.0 | 2,965.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| interp | 1,024 elements | 3,366.0 | 2,745.5 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,664.5 | 1,353.0 | 1.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,600.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 9,000.0 | 1.23× faster |
| right shift | 1,024 elements | 543.0 | 438.7 | 1.24× faster |
| zeros | 1,024 elements | 209.9 | 168.6 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 4,240.0 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 830.0 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 9,000.0 | 1.26× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,343.1 | 1,068.0 | 1.26× faster |
| Array method: transpose | 1,024 elements | 200.5 | 158.5 | 1.26× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 750.0 | 1.27× faster |
| nvarray | 3 elements | 128.5 | 101.4 | 1.27× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 2,200.0 | 1.27× faster |
| log | 1,024 elements | 3,659.0 | 2,873.5 | 1.27× faster |
| multiply | 1,024 elements | 424.0 | 332.6 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,000.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 320.0 | 1.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,965.1 | 20,220.0 | 1.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.4 | 179.3 | 1.28× faster |
| exp | 1,024 elements | 3,155.5 | 2,455.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| operator.right shift | 1,024 elements | 558.8 | 433.9 | 1.29× faster |
| negative | 1,024 elements | 370.0 | 287.1 | 1.29× faster |
| Arguments: fromiter count | 512 Python integers | 7,340.0 | 5,685.0 | 1.29× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,135.0 | 20,220.1 | 1.29× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| amax | 1,024 elements | 1,059.7 | 812.6 | 1.30× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 1,380.0 | 1.30× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 360.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,450.0 | 1.31× faster |
| Array method: transpose | 3 elements | 202.5 | 155.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,375.0 | 20,180.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| unique | 1,024 elements | 8,127.0 | 6,211.7 | 1.31× faster |
| amin | 1,024 elements | 1,051.2 | 800.3 | 1.31× faster |
| Array method: ravel | 1,024 elements | 116.5 | 88.5 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,500.0 | 1.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,000.0 | 21,205.0 | 1.32× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,655.0 | 20,170.0 | 1.32× faster |
| ceil | 1,024 elements | 381.9 | 288.9 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 710.0 | 1.32× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,400.0 | 1.32× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 450.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 450.0 | 1.33× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 450.0 | 1.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,025.0 | 20,240.1 | 1.34× faster |
| floor | 1,024 elements | 387.8 | 290.4 | 1.34× faster |
| subtract | 1,024 elements | 430.7 | 322.1 | 1.34× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,440.0 | 5,560.0 | 1.34× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,365.0 | 1,020.0 | 1.34× faster |
| zeros | 3 elements | 128.4 | 95.9 | 1.34× faster |
| empty | 1,024 elements | 151.3 | 112.7 | 1.34× faster |
| trunc | 1,024 elements | 394.5 | 293.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,450.0 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,300.0 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 850.0 | 1.35× faster |
| Output reuse: exp | 512 × 3, float64 | 4,605.0 | 3,400.0 | 1.35× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,850.0 | 8,000.0 | 1.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.0 | 530.0 | 1.36× faster |
| add | 1,024 elements | 437.9 | 322.2 | 1.36× faster |
| hypot | 1,024 elements | 4,217.9 | 3,102.9 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,045.1 | 21,330.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 2,200.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| arange | 1,024 elements | 622.0 | 455.5 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,090.0 | 21,270.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,800.0 | 1.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,300.0 | 1.37× faster |
| square | 1,024 elements | 390.5 | 285.0 | 1.37× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 270.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,650.0 | 1,200.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| abs | 1,024 elements | 362.5 | 263.3 | 1.38× faster |
| Output reuse: sign | 512 × 3, float64 | 950.0 | 690.0 | 1.38× faster |
| nvarray | 1,024 elements | 209.3 | 151.6 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 275.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.5 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 260.0 | 1.38× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 735.0 | 530.0 | 1.39× faster |
| divmod | 1,024 elements | 5,182.7 | 3,729.6 | 1.39× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 280.0 | 1.39× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 280.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| count nonzero | 1,024 elements | 511.0 | 364.5 | 1.40× faster |
| empty | 3 elements | 130.1 | 92.8 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 920.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 8,050.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 850.0 | 600.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 8,400.0 | 1.42× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 740.0 | 1.42× faster |
| isfinite | 1,024 elements | 358.5 | 252.5 | 1.42× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 400.0 | 1.43× faster |
| integer divmod | 1,024 elements, int64 | 1,891.5 | 1,326.7 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,180.5 | 825.0 | 1.43× faster |
| rint | 1,024 elements | 398.0 | 278.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,950.0 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| isinf | 1,024 elements | 368.0 | 255.5 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 605.0 | 420.0 | 1.44× faster |
| Array method: reshape | 3 elements | 164.2 | 113.9 | 1.44× faster |
| argmax | 1,024 elements | 1,047.5 | 726.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,400.0 | 7,900.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 403.1 | 279.0 | 1.44× faster |
| Output reuse: divmod | 8 × 3, float64 | 825.0 | 570.0 | 1.45× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,900.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| logical xor | 1,024 elements | 898.4 | 617.9 | 1.45× faster |
| fromiter | 1,024 elements | 13,571.0 | 9,330.5 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| concatenate | 3 elements | 395.0 | 271.0 | 1.46× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,830.0 | 1.46× faster |
| absolute | 1,024 elements | 384.8 | 263.4 | 1.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 650.0 | 1.46× faster |
| random.seed | seed value | 1,393.0 | 951.0 | 1.46× faster |
| squeeze | 1 × 3 | 230.0 | 157.0 | 1.46× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| isnan | 1,024 elements | 372.0 | 253.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,080.0 | 730.0 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,282.1 | 861.3 | 1.49× faster |
| flip | 3 elements | 347.0 | 233.0 | 1.49× faster |
| Output reuse: fmin | 512 × 3, float64 | 830.0 | 555.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 1,910.1 | 1,276.4 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,340.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 8,200.0 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 8,400.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 375.0 | 250.0 | 1.50× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 560.0 | 1.50× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 560.0 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| add | 3 elements | 241.2 | 160.4 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,870.0 | 1.51× faster |
| concatenate | 1,024 elements | 712.5 | 472.0 | 1.51× faster |
| array | 3 elements | 229.4 | 151.8 | 1.51× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,915.0 | 2,590.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 8,400.0 | 1.51× faster |
| float64 | scalar 3 | 124.0 | 82.0 | 1.51× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,360.0 | 1,560.0 | 1.51× faster |
| atleast 1d | 3 elements | 204.5 | 135.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,100.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,815.0 | 3,830.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| integer remainder | 1,024 elements, int64 | 1,612.8 | 1,060.9 | 1.52× faster |
| Output reuse: log2 | 8 × 3, float64 | 365.0 | 240.0 | 1.52× faster |
| logical not | 1,024 elements | 671.5 | 441.3 | 1.52× faster |
| integer mod | 1,024 elements, int64 | 1,701.9 | 1,117.2 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 960.0 | 630.0 | 1.52× faster |
| flip | 1,024 elements | 347.5 | 228.0 | 1.52× faster |
| integer equal | 1,024 elements, int64 | 418.4 | 274.4 | 1.52× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,732.0 | 1,135.9 | 1.52× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 550.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,650.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,160.0 | 4,680.0 | 1.53× faster |
| float64 | scalar 1,024 | 124.0 | 81.0 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,960.0 | 1,280.0 | 1.53× faster |
| rad2deg | 3 elements | 222.6 | 145.3 | 1.53× faster |
| integer less equal | 1,024 elements, int64 | 397.0 | 258.9 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 430.0 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,700.0 | 1.54× faster |
| integer greater | 1,024 elements, int64 | 418.9 | 272.3 | 1.54× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| remainder | 3 elements | 247.4 | 160.8 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 385.0 | 250.0 | 1.54× faster |
| equal | 1,024 elements | 420.1 | 272.7 | 1.54× faster |
| integer less | 1,024 elements, int64 | 422.3 | 274.1 | 1.54× faster |
| less equal | 1,024 elements | 401.0 | 260.0 | 1.54× faster |
| radians | 3 elements | 211.7 | 137.2 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 800.0 | 1.55× faster |
| integer operator.greater | 1,024 elements, int64 | 415.1 | 267.8 | 1.55× faster |
| mod | 3 elements | 251.3 | 162.1 | 1.55× faster |
| iterable | 3 elements | 114.0 | 73.5 | 1.55× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,010.0 | 1,940.0 | 1.55× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,927.9 | 1,886.0 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 295.0 | 190.0 | 1.55× faster |
| atleast 1d | 1,024 elements | 206.5 | 133.0 | 1.55× faster |
| pow | 3 elements | 257.0 | 165.5 | 1.55× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 515.0 | 1.55× faster |
| power | 3 elements | 256.9 | 165.3 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.0 | 500.0 | 1.56× faster |
| Array method: flatten | 1,024 elements | 324.7 | 208.1 | 1.56× faster |
| iterable | 1,024 elements | 115.5 | 74.0 | 1.56× faster |
| degrees | 3 elements | 221.0 | 141.5 | 1.56× faster |
| Array method: copy | 3 elements | 175.9 | 112.6 | 1.56× faster |
| integer greater equal | 1,024 elements, int64 | 425.8 | 272.5 | 1.56× faster |
| Array method: astype | 1,024 elements | 455.8 | 291.4 | 1.56× faster |
| greater equal | 1,024 elements | 404.0 | 258.2 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,500.0 | 1.57× faster |
| greater | 1,024 elements | 421.4 | 268.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 2,000.0 | 1.58× faster |
| sign | 1,024 elements | 719.6 | 456.6 | 1.58× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,310.0 | 830.0 | 1.58× faster |
| round.decimals | 1,024 elements | 2,125.0 | 1,345.5 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,200.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,150.0 | 1.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 4,469.9 | 1.58× faster |
| left shift | 1,024 elements | 502.5 | 316.8 | 1.59× faster |
| var | 3 elements | 5,023.0 | 3,166.0 | 1.59× faster |
| around.decimals | 1,024 elements | 2,111.0 | 1,330.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 6,300.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| deg2rad | 3 elements | 225.4 | 141.8 | 1.59× faster |
| indices | 32 × 32 | 2,372.0 | 1,491.0 | 1.59× faster |
| integer operator.less equal | 1,024 elements, int64 | 414.6 | 260.6 | 1.59× faster |
| operator.left shift | 1,024 elements | 531.1 | 333.7 | 1.59× faster |
| 2D vector component-wise multiplication | pre-existing rows | 267.5 | 167.8 | 1.59× faster |
| integer operator.negative | 1,024 elements, int64 | 444.3 | 278.6 | 1.59× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.4 | 166.2 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| 2D vector subtraction | pre-existing rows | 265.2 | 165.7 | 1.60× faster |
| Array method: flatten | 3 elements | 173.6 | 108.4 | 1.60× faster |
| var | 1,024 elements | 5,589.0 | 3,484.5 | 1.60× faster |
| Array method: all | 1,024 elements | 784.9 | 489.1 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| less | 1,024 elements | 419.0 | 260.4 | 1.61× faster |
| subtract | 3 elements | 241.4 | 150.0 | 1.61× faster |
| multiply | 3 elements | 242.6 | 150.7 | 1.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| 3D vector addition | pre-existing rows | 265.7 | 164.7 | 1.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 750.0 | 1.61× faster |
| floor divide | 1,024 elements | 4,809.0 | 2,978.8 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,635.9 | 1,631.9 | 1.62× faster |
| integer absolute | 1,024 elements, int64 | 450.2 | 278.7 | 1.62× faster |
| 2D vector addition | pre-existing rows | 264.7 | 163.8 | 1.62× faster |
| bitwise xor | 1,024 elements | 480.5 | 297.3 | 1.62× faster |
| integer operator.equal | 1,024 elements, int64 | 420.7 | 260.1 | 1.62× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 290.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 7,200.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 7,200.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 215.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,900.0 | 1.63× faster |
| sin out | 8 elements | 310.0 | 190.0 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,900.0 | 1.63× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 114.0 | 1.63× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| frombuffer.writable | 3 elements | 187.5 | 114.5 | 1.64× faster |
| operator.xor | 1,024 elements | 494.7 | 301.5 | 1.64× faster |
| remainder | 1,024 elements | 4,863.7 | 2,962.5 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 3D vector subtraction | pre-existing rows | 265.8 | 161.7 | 1.64× faster |
| integer multiply | 1,024 elements, int64 | 617.3 | 374.8 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,800.0 | 1.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| integer operator.not equal | 1,024 elements, int64 | 470.6 | 285.1 | 1.65× faster |
| bitwise invert | 1,024 elements | 441.9 | 267.7 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| integer add | 1,024 elements, int64 | 487.6 | 295.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,600.0 | 1.66× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,150.0 | 1,900.0 | 1.66× faster |
| bincount | 3 elements | 240.5 | 144.5 | 1.66× faster |
| bitwise or | 1,024 elements | 477.1 | 286.5 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 455.8 | 273.7 | 1.67× faster |
| mod | 1,024 elements | 4,900.7 | 2,940.7 | 1.67× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.1 | 930.0 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 436.1 | 260.9 | 1.67× faster |
| bitwise not | 1,024 elements | 444.7 | 265.9 | 1.67× faster |
| integer abs | 1,024 elements, int64 | 463.8 | 277.2 | 1.67× faster |
| invert | 1,024 elements | 448.2 | 267.7 | 1.67× faster |
| sqrt out | 8 elements | 285.0 | 170.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 437.4 | 260.8 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 3,100.0 | 1.68× faster |
| Array method: copy | 1,024 elements | 339.1 | 201.6 | 1.68× faster |
| fromiter | 3 elements | 427.5 | 254.0 | 1.68× faster |
| prod | 1,024 elements | 2,188.0 | 1,299.5 | 1.68× faster |
| not equal | 1,024 elements | 436.1 | 258.7 | 1.69× faster |
| argmin | 1,024 elements | 1,060.5 | 628.5 | 1.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,750.0 | 4,000.0 | 1.69× faster |
| bitwise and | 1,024 elements | 489.2 | 289.4 | 1.69× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 575.0 | 340.0 | 1.69× faster |
| integer operator.subtract | 1,024 elements, int64 | 501.0 | 296.2 | 1.69× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: take wrap | 8 × 3, float64 | 830.0 | 490.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 5,900.0 | 1.69× faster |
| integer subtract | 1,024 elements, int64 | 479.0 | 282.4 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 640.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,050.0 | 1.71× faster |
| take | 1,024 elements | 1,343.5 | 786.5 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 240.0 | 1.71× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 385.0 | 225.0 | 1.71× faster |
| random.uniform | 1,024 elements | 5,394.0 | 3,149.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,800.0 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,120.0 | 1.72× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 2,000.0 | 1.72× faster |
| vecdot | 1,024 elements | 853.5 | 494.0 | 1.73× faster |
| integer operator.add | 1,024 elements, int64 | 490.1 | 283.4 | 1.73× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 3,000.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.5 | 1,500.0 | 1.73× faster |
| floor divide | 3 elements | 251.4 | 144.9 | 1.73× faster |
| Output reuse: rint | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 6,500.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,300.0 | 1.74× faster |
| integer operator.invert | 1,024 elements, int64 | 462.0 | 264.7 | 1.75× faster |
| logical xor | 3 elements | 243.1 | 139.2 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,216.5 | 2,410.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 505.1 | 288.5 | 1.75× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 285.0 | 1.75× faster |
| fabs | 3 elements | 235.5 | 134.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 165.0 | 1.76× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 6,800.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 170.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| unique: return counts | 512 elements | 7,260.0 | 4,090.0 | 1.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,340.0 | 4,130.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 2,250.0 | 1.78× faster |
| logical or | 3 elements | 247.4 | 139.0 | 1.78× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,294.9 | 9,155.0 | 1.78× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,150.0 | 1.78× faster |
| integer maximum | 1,024 elements, int64 | 429.8 | 240.6 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 7,200.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 472.7 | 263.0 | 1.80× faster |
| logical or | 1,024 elements | 747.1 | 415.6 | 1.80× faster |
| trunc | 3 elements | 240.0 | 133.5 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 595.0 | 330.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 524.1 | 288.1 | 1.82× faster |
| ndim | 3 elements | 161.0 | 88.5 | 1.82× faster |
| integer minimum | 1,024 elements, int64 | 438.8 | 240.9 | 1.82× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 225.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| ndim | 1,024 elements | 160.5 | 88.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 2,000.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| fmin | 3 elements | 267.0 | 146.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 605.0 | 330.0 | 1.83× faster |
| arctan2 | 3 elements | 256.2 | 139.7 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,050.0 | 6,000.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| divide | 3 elements | 237.0 | 128.4 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,300.0 | 7,200.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 6,000.0 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,185.0 | 15,230.0 | 1.85× faster |
| logical and | 3 elements | 244.1 | 131.9 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 6,800.0 | 1.85× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,820.0 | 4,220.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,599.5 | 1,400.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| copysign | 3 elements | 260.5 | 140.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,100.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| integer operator.multiply | 1,024 elements, int64 | 676.1 | 362.3 | 1.87× faster |
| array split | 3 elements | 3,845.5 | 2,057.5 | 1.87× faster |
| square | 3 elements | 240.5 | 128.5 | 1.87× faster |
| true divide | 3 elements | 236.2 | 126.2 | 1.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,735.0 | 15,345.0 | 1.87× faster |
| arange | 3 elements | 270.5 | 144.4 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| sinh | 3 elements | 252.0 | 134.0 | 1.88× faster |
| fmax | 3 elements | 267.5 | 142.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,450.0 | 1,300.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,200.0 | 5,400.0 | 1.89× faster |
| arcsinh | 3 elements | 257.0 | 136.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,050.0 | 3,200.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| integer divmod | 3 elements, int64 | 537.9 | 284.0 | 1.89× faster |
| signbit | 1,024 elements | 340.5 | 179.5 | 1.90× faster |
| array split | 1,024 elements | 5,057.0 | 2,665.5 | 1.90× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 1,270.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,600.0 | 1.91× faster |
| floor | 3 elements | 216.2 | 113.4 | 1.91× faster |
| operator.divmod | 3 elements | 569.7 | 298.7 | 1.91× faster |
| integer true divide | 1,024 elements, int64 | 1,275.3 | 668.1 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 340.0 | 1.91× faster |
| integer operator.power | 1,024 elements, int64 | 1,541.3 | 805.9 | 1.91× faster |
| integer power | 1,024 elements, int64 | 1,478.9 | 771.7 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| atleast 2d | 3 elements | 378.5 | 197.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| integer pow | 1,024 elements, int64 | 1,485.6 | 771.4 | 1.93× faster |
| integer divide | 1,024 elements, int64 | 1,224.2 | 635.1 | 1.93× faster |
| atleast 2d | 1,024 elements | 397.5 | 206.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 5,800.0 | 1.93× faster |
| Array method: astype | 3 elements | 221.1 | 114.4 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,229.8 | 633.7 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: remainder | 8 × 3, float64 | 505.0 | 260.0 | 1.94× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,850.0 | 6,100.0 | 1.94× faster |
| less | 3 elements | 247.6 | 127.4 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| greater | 3 elements | 246.7 | 126.8 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,600.0 | 1.95× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 630.0 | 1.95× faster |
| copy | 1,024 elements | 454.5 | 232.5 | 1.95× faster |
| linalg.norm | 1,024 elements | 1,270.6 | 648.8 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,050.0 | 6,150.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| interp.periodic | 1,024 elements | 24,816.0 | 12,522.5 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,800.0 | 1.98× faster |
| hypot | 3 elements | 242.7 | 122.3 | 1.98× faster |
| minimum | 3 elements | 245.1 | 123.5 | 1.98× faster |
| right shift | 3 elements | 240.1 | 120.8 | 1.99× faster |
| maximum | 3 elements | 246.1 | 123.7 | 1.99× faster |
| log1p | 3 elements | 245.0 | 123.0 | 1.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,835.0 | 920.0 | 1.99× faster |
| empty like | 3 elements | 213.5 | 107.0 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,080.0 | 16,065.1 | 2.00× faster |
| integer floor divide | 3 elements, int64 | 239.3 | 119.7 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| Output reuse: negative | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| rint | 3 elements | 236.0 | 118.0 | 2.00× faster |
| bitwise and | 3 elements | 249.1 | 124.3 | 2.00× faster |
| split | 1,024 elements | 4,924.5 | 2,444.5 | 2.01× faster |
| less equal | 3 elements | 254.9 | 126.3 | 2.02× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 510.0 | 2.02× faster |
| integer not equal | 3 elements, int64 | 256.5 | 127.0 | 2.02× faster |
| log10 | 3 elements | 248.5 | 123.0 | 2.02× faster |
| ceil | 3 elements | 216.6 | 107.2 | 2.02× faster |
| integer greater | 3 elements, int64 | 243.5 | 120.5 | 2.02× faster |
| equal | 3 elements | 245.6 | 121.5 | 2.02× faster |
| integer less | 3 elements, int64 | 257.2 | 127.2 | 2.02× faster |
| integer equal | 3 elements, int64 | 256.1 | 126.5 | 2.02× faster |
| Output reuse: take | 512 × 3, float64 | 2,025.0 | 1,000.0 | 2.02× faster |
| arcsin | 3 elements | 243.0 | 120.0 | 2.02× faster |
| integer power | 3 elements, int64 | 240.1 | 118.4 | 2.03× faster |
| expm1 | 3 elements | 243.5 | 120.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,400.0 | 2.03× faster |
| log2 | 3 elements | 237.5 | 117.0 | 2.03× faster |
| arctan | 3 elements | 236.5 | 116.5 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 6,200.0 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 377.5 | 185.5 | 2.04× faster |
| 3D vector component-wise division | pre-existing rows | 259.6 | 127.5 | 2.04× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,350.0 | 2.04× faster |
| bitwise or | 3 elements | 253.5 | 124.2 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 4,035.9 | 1,976.9 | 2.04× faster |
| normalize | 1,024 elements | 1,891.9 | 926.2 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| diagonal | 32 × 32 | 554.5 | 271.0 | 2.05× faster |
| integer operator.less | 3 elements, int64 | 263.0 | 128.3 | 2.05× faster |
| integer less equal | 3 elements, int64 | 256.4 | 124.8 | 2.05× faster |
| greater equal | 3 elements | 247.2 | 120.3 | 2.05× faster |
| bitwise xor | 3 elements | 239.6 | 116.6 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| tan | 3 elements | 217.5 | 105.7 | 2.06× faster |
| cos | 3 elements | 230.2 | 111.8 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 250.4 | 121.5 | 2.06× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 990.0 | 480.0 | 2.06× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 6,200.0 | 2.06× faster |
| 2D vector component-wise division | pre-existing rows | 261.6 | 126.5 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| integer mod | 3 elements, int64 | 239.5 | 115.5 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 6,000.0 | 2.08× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| signbit | 3 elements | 237.5 | 114.0 | 2.08× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,405.0 | 16,025.0 | 2.08× faster |
| not equal | 3 elements | 248.4 | 119.1 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| diagonal | 1 × 3 | 557.0 | 266.0 | 2.09× faster |
| sin | 3 elements | 219.8 | 104.9 | 2.10× faster |
| left shift | 3 elements | 250.2 | 119.2 | 2.10× faster |
| log | 3 elements | 242.0 | 115.0 | 2.10× faster |
| arccos | 3 elements | 218.7 | 103.9 | 2.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,600.0 | 2.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| integer operator.equal | 3 elements, int64 | 268.9 | 127.7 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,050.0 | 7,600.0 | 2.11× faster |
| size | 3 elements | 197.5 | 93.5 | 2.11× faster |
| integer multiply | 3 elements, int64 | 238.8 | 112.9 | 2.12× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,750.0 | 1,300.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| integer pow | 3 elements, int64 | 251.0 | 118.5 | 2.12× faster |
| integer maximum | 3 elements, int64 | 238.9 | 112.7 | 2.12× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,420.0 | 1,140.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 5,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| size | 1,024 elements | 199.0 | 93.5 | 2.13× faster |
| isinf | 3 elements | 243.0 | 114.0 | 2.13× faster |
| where | 1,024 elements | 1,113.2 | 522.0 | 2.13× faster |
| column stack | 1,024 elements | 1,667.0 | 781.0 | 2.13× faster |
| frombuffer | 1,024 elements | 222.5 | 104.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| invert | 3 elements | 212.9 | 99.3 | 2.14× faster |
| isnan | 3 elements | 242.5 | 113.0 | 2.15× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 390.2 | 181.8 | 2.15× faster |
| integer add | 3 elements, int64 | 243.7 | 113.4 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 3,300.0 | 2.15× faster |
| exp | 3 elements | 247.5 | 115.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| frombuffer | 3 elements | 222.0 | 103.0 | 2.16× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,450.0 | 1,600.0 | 2.16× faster |
| integer minimum | 3 elements, int64 | 241.3 | 111.9 | 2.16× faster |
| fmin.different | 3 elements | 238.5 | 110.5 | 2.16× faster |
| integer operator.greater equal | 3 elements, int64 | 264.5 | 122.5 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 6,850.0 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| operator.floordiv | 3 elements | 271.3 | 125.1 | 2.17× faster |
| copy | 3 elements | 298.5 | 137.5 | 2.17× faster |
| integer operator.less equal | 3 elements, int64 | 263.4 | 121.3 | 2.17× faster |
| isfinite | 3 elements | 246.5 | 113.5 | 2.17× faster |
| bitwise invert | 3 elements | 227.4 | 104.7 | 2.17× faster |
| positive | 3 elements | 227.0 | 104.5 | 2.17× faster |
| logical not | 3 elements | 224.5 | 103.2 | 2.18× faster |
| bitwise not | 3 elements | 225.0 | 103.4 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,400.0 | 2.18× faster |
| isscalar | 3 elements | 535.0 | 245.5 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,100.0 | 2.18× faster |
| sign | 3 elements | 218.8 | 100.1 | 2.19× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 106.5 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,950.0 | 1,800.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 7,200.0 | 2.19× faster |
| sqrt | 3 elements | 211.2 | 96.2 | 2.20× faster |
| integer operator.not equal | 3 elements, int64 | 266.2 | 121.2 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 510.0 | 2.21× faster |
| isscalar | 1,024 elements | 533.5 | 241.5 | 2.21× faster |
| Output reuse: subtract | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,625.0 | 735.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| integer positive | 3 elements, int64 | 221.3 | 99.7 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| integer remainder | 3 elements, int64 | 252.6 | 113.6 | 2.22× faster |
| integer negative | 3 elements, int64 | 218.4 | 98.2 | 2.22× faster |
| integer operator.bitwise or | 3 elements, int64 | 265.0 | 119.1 | 2.23× faster |
| integer subtract | 3 elements, int64 | 253.8 | 113.7 | 2.23× faster |
| absolute | 3 elements | 219.6 | 98.3 | 2.23× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,700.0 | 2.24× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.8 | 119.8 | 2.24× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 425.0 | 190.0 | 2.24× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,235.0 | 550.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| empty like | 1,024 elements | 238.5 | 106.0 | 2.25× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 195.0 | 2.26× faster |
| integer operator.greater | 3 elements, int64 | 271.0 | 120.1 | 2.26× faster |
| 2D vector unary plus | pre-existing rows | 237.2 | 105.1 | 2.26× faster |
| operator.xor | 3 elements | 265.2 | 117.5 | 2.26× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.0 | 2,090.0 | 2.26× faster |
| 3D vector absolute value | pre-existing rows | 218.3 | 96.4 | 2.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 750.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| integer abs | 3 elements, int64 | 219.3 | 96.4 | 2.27× faster |
| operator.right shift | 3 elements | 267.8 | 117.5 | 2.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,600.0 | 2.28× faster |
| split | 3 elements | 4,398.5 | 1,928.0 | 2.28× faster |
| integer positive | 1,024 elements, int64 | 442.9 | 194.0 | 2.28× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 690.0 | 2.29× faster |
| operator.left shift | 3 elements | 270.9 | 118.1 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| integer operator.power | 3 elements, int64 | 273.4 | 119.1 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,150.0 | 500.0 | 2.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 930.0 | 2.30× faster |
| 2D vector absolute value | pre-existing rows | 230.5 | 99.8 | 2.31× faster |
| integer operator.multiply | 3 elements, int64 | 265.4 | 114.9 | 2.31× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 865.0 | 2.31× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,920.0 | 830.0 | 2.31× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| negative | 3 elements | 217.4 | 93.8 | 2.32× faster |
| integer operator.remainder | 3 elements, int64 | 261.3 | 112.3 | 2.33× faster |
| integer operator.invert | 3 elements, int64 | 230.1 | 98.8 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 450.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 320.0 | 2.34× faster |
| 3D vector unary plus | pre-existing rows | 234.6 | 100.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,965.0 | 1,260.0 | 2.35× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,580.0 | 670.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.5 | 1,100.0 | 2.36× faster |
| integer operator.subtract | 3 elements, int64 | 266.9 | 112.8 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer absolute | 3 elements, int64 | 231.3 | 97.5 | 2.37× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,450.0 | 4,400.0 | 2.38× faster |
| result type | 1,024 elements | 165.8 | 69.8 | 2.38× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| around | 1,024 elements | 895.0 | 376.0 | 2.38× faster |
| Arguments: tobytes order | 512 × 3, float64 | 810.0 | 340.0 | 2.38× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 730.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,400.0 | 2.39× faster |
| 2D vector negation | pre-existing rows | 235.5 | 98.6 | 2.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| copysign | 1,024 elements | 724.5 | 303.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| result type | 3 elements | 167.3 | 69.7 | 2.40× faster |
| integer operator.positive | 3 elements, int64 | 236.1 | 98.2 | 2.40× faster |
| integer operator.add | 3 elements, int64 | 273.7 | 113.8 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,100.0 | 2.41× faster |
| Array method: max | 3 elements | 362.1 | 150.1 | 2.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,720.0 | 710.0 | 2.42× faster |
| Array method: min | 3 elements | 358.9 | 148.0 | 2.42× faster |
| vstack | 1,024 elements | 1,604.5 | 661.5 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,183.5 | 3,757.5 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.0 | 970.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,900.0 | 2.46× faster |
| integer operator.positive | 1,024 elements, int64 | 465.5 | 188.8 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,435.0 | 2.47× faster |
| bool | scalar 1,024 | 182.0 | 73.5 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| 3D vector negation | pre-existing rows | 246.0 | 99.0 | 2.48× faster |
| abs | 3 elements | 232.0 | 93.2 | 2.49× faster |
| integer operator.absolute | 3 elements, int64 | 240.8 | 96.5 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,050.0 | 4,000.0 | 2.51× faster |
| repeat | 1,024 elements | 1,886.0 | 747.0 | 2.52× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 470.0 | 2.53× faster |
| bool | scalar 3 | 187.5 | 74.0 | 2.53× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,765.0 | 1,480.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,110.0 | 435.0 | 2.55× faster |
| Array method: prod | 3 elements | 445.5 | 174.5 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 840.0 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,945.0 | 1,540.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 480.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,110.0 | 1,600.0 | 2.57× faster |
| shape | 3 elements | 182.5 | 71.0 | 2.57× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 630.0 | 2.57× faster |
| integer operator.negative | 3 elements, int64 | 251.7 | 97.8 | 2.57× faster |
| shape | 1,024 elements | 184.5 | 71.5 | 2.58× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,900.0 | 4,200.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 11,950.0 | 4,600.0 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,170.0 | 3,140.0 | 2.60× faster |
| unravel index | 3 elements | 512.5 | 196.5 | 2.61× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 650.0 | 2.62× faster |
| nonzero | 3 elements | 435.5 | 166.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,900.0 | 4,150.0 | 2.63× faster |
| unravel index | 1,024 elements | 1,822.5 | 692.5 | 2.63× faster |
| around.decimals | 3 elements | 1,562.5 | 593.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,200.0 | 4,250.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,200.0 | 4,250.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| column stack | 3 elements | 1,146.0 | 434.5 | 2.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 690.0 | 2.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 820.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,650.0 | 1,000.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,900.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| diag | 32 elements | 1,027.0 | 384.5 | 2.67× faster |
| squared distance | 1,024 elements | 1,270.9 | 475.3 | 2.67× faster |
| array equiv | 1,024 elements | 1,284.0 | 479.0 | 2.68× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 1,100.0 | 2.68× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,100.0 | 2.68× faster |
| array equal | 1,024 elements | 1,055.5 | 393.5 | 2.68× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 850.0 | 2.68× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,150.0 | 4,900.0 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| full | 1,024 elements | 717.5 | 266.5 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,075.0 | 770.0 | 2.69× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 300.0 | 2.70× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,700.0 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| ones | 1,024 elements | 780.6 | 287.4 | 2.72× faster |
| Arguments: unique equal nan | 512 elements | 7,385.0 | 2,710.0 | 2.73× faster |
| Array protocol: iter | 3 int64 elements | 441.5 | 161.9 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,510.0 | 550.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: index range | 512 × 3, float64 | 17,505.0 | 6,360.0 | 2.75× faster |
| Output reuse: std | 512 × 3, float64 | 14,755.0 | 5,340.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,700.0 | 2.76× faster |
| round.decimals | 3 elements | 1,654.5 | 598.0 | 2.77× faster |
| Output reuse: sum | 512 × 3, float64 | 4,735.0 | 1,710.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,100.0 | 2,200.0 | 2.77× faster |
| divmod | 3 elements | 546.7 | 197.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,250.0 | 2,600.0 | 2.79× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.0 | 800.0 | 2.79× faster |
| count nonzero | 3 elements | 233.5 | 83.5 | 2.80× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| stack | 1,024 elements | 1,743.6 | 621.5 | 2.81× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 590.0 | 2.81× faster |
| reshape | 1,024 elements | 517.5 | 183.5 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| nonzero | 1,024 elements | 2,410.5 | 852.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,150.0 | 2.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,000.0 | 2.85× faster |
| vstack | 3 elements | 1,283.0 | 449.5 | 2.85× faster |
| outer | 1,024 elements | 6,486.5 | 2,272.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| diag | 3 elements | 792.0 | 277.0 | 2.86× faster |
| full like | 1,024 elements | 846.5 | 296.0 | 2.86× faster |
| clip | 1,024 elements | 1,767.7 | 617.2 | 2.86× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 490.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| nanmax | 1,024 elements, finite/NaN | 1,778.5 | 615.0 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 298.0 | 103.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,786.5 | 613.5 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| int64 | scalar 1,024 | 212.0 | 72.5 | 2.92× faster |
| int64 | scalar 3 | 213.5 | 73.0 | 2.92× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 700.0 | 2.93× faster |
| intp | scalar 3 | 211.0 | 72.0 | 2.93× faster |
| Arguments: reshape copy | 8 × 3, float64 | 850.0 | 290.0 | 2.93× faster |
| eye | 32 × 32 | 987.0 | 336.5 | 2.93× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,650.0 | 2,600.0 | 2.94× faster |
| array equiv | 3 elements | 1,022.5 | 347.0 | 2.95× faster |
| Array method: any | 3 elements | 728.5 | 247.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| transpose | 16 × 64 | 312.0 | 105.5 | 2.96× faster |
| random.randint | 1,024 elements | 8,908.0 | 3,007.0 | 2.96× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 610.0 | 2.98× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 710.0 | 2.99× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.0 | 760.0 | 2.99× faster |
| eye | 2 × 2 | 738.5 | 247.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 630.0 | 3.00× faster |
| all | 1,024 elements | 1,339.4 | 446.1 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 5,300.0 | 3.02× faster |
| intp | scalar 1,024 | 217.5 | 72.0 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,050.0 | 3.02× faster |
| flatnonzero | 1,024 elements | 2,808.5 | 925.0 | 3.04× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,300.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| isneginf | 1,024 elements | 1,114.5 | 365.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 900.0 | 3.06× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 1,080.0 | 3.06× faster |
| transpose | 1 × 3 | 324.0 | 105.5 | 3.07× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| Array method: sum | 1,024 elements | 518.9 | 168.9 | 3.07× faster |
| Arguments: interp period | 512 elements | 10,160.0 | 3,305.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 8,000.0 | 2,600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,500.0 | 3.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 23,336.0 | 7,573.7 | 3.08× faster |
| positive | 1,024 elements | 640.2 | 207.7 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| stack | 3 elements | 1,361.6 | 439.2 | 3.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,420.0 | 780.0 | 3.10× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 590.0 | 190.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 620.0 | 3.11× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 800.0 | 3.12× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 650.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| Array protocol: iter | 1,024 int64 elements | 23,340.0 | 7,361.1 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| matmul | 3 elements | 472.4 | 148.4 | 3.18× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,280.0 | 715.0 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| diff | 1,024 elements | 1,711.0 | 535.5 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,000.0 | 5,000.0 | 3.20× faster |
| sort | 3 elements, non-monotonic | 559.0 | 174.5 | 3.20× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 501.9 | 156.6 | 3.20× faster |
| round | 1,024 elements | 847.9 | 264.0 | 3.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 470.0 | 3.21× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,990.0 | 4,970.0 | 3.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 665.0 | 3.22× faster |
| random.rand | 3 elements | 397.5 | 123.5 | 3.22× faster |
| reshape | 3 elements | 538.5 | 167.0 | 3.22× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| trace | 32 × 32 | 795.5 | 246.0 | 3.23× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 470.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| array equal | 3 elements | 850.0 | 261.0 | 3.26× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,020.0 | 620.0 | 3.26× faster |
| Arguments: std correction | 512 × 3, float64 | 15,305.0 | 4,690.0 | 3.26× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,250.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| fliplr | 1,024 elements | 276.0 | 84.0 | 3.29× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 518.7 | 157.8 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 18,055.0 | 5,491.4 | 3.29× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,950.0 | 1,200.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Array method: sum | 3 elements | 373.1 | 112.8 | 3.31× faster |
| trace | 1 × 3 | 787.5 | 238.0 | 3.31× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.2 | 153.3 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.0 | 540.0 | 3.34× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.0 | 540.0 | 3.34× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 527.9 | 157.7 | 3.35× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 310.0 | 3.35× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,250.0 | 3.36× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.0 | 500.0 | 3.36× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 533.4 | 158.7 | 3.36× faster |
| fliplr | 3 elements | 279.5 | 83.0 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 505.7 | 149.9 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 502.7 | 149.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 3D vector addition | indexed row, tuple as left operand | 567.4 | 167.5 | 3.39× faster |
| cumprod | 1,024 elements | 4,449.7 | 1,311.4 | 3.39× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.3 | 152.6 | 3.40× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,965.0 | 4,690.0 | 3.40× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 320.0 | 3.41× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,995.0 | 2,640.0 | 3.41× faster |
| matmul | 1,024 elements | 927.3 | 272.0 | 3.41× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 514.2 | 149.7 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 526.6 | 152.8 | 3.45× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,660.0 | 1,350.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| Output reuse: mean | 512 × 3, float64 | 5,910.0 | 1,710.0 | 3.46× faster |
| 2D vector addition | indexed row, tuple as left operand | 530.5 | 152.8 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,250.0 | 1,800.0 | 3.47× faster |
| linspace: dtype=int64 | 512 samples | 4,000.0 | 1,150.0 | 3.48× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.6 | 124.1 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 700.0 | 3.50× faster |
| 3D vector addition | indexed row, tuple as right operand | 524.5 | 149.7 | 3.50× faster |
| Array method: any | 1,024 elements | 876.0 | 249.0 | 3.52× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 17,250.0 | 4,900.0 | 3.52× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 1,900.0 | 3.53× faster |
| flatnonzero | 3 elements | 793.0 | 224.5 | 3.53× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 557.2 | 157.7 | 3.53× faster |
| vecdot | 3 elements | 403.0 | 114.0 | 3.54× faster |
| distance | 1,024 elements | 1,801.4 | 509.5 | 3.54× faster |
| ix  | 1,024 elements | 1,681.7 | 475.4 | 3.54× faster |
| frombuffer.offset | 3 elements | 414.5 | 117.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,725.0 | 1,330.0 | 3.55× faster |
| Output reuse: var | 512 × 3, float64 | 14,140.0 | 3,980.0 | 3.55× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 556.1 | 156.4 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 800.0 | 3.56× faster |
| frombuffer.offset | 1,024 elements | 417.0 | 117.0 | 3.56× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 535.6 | 150.1 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 210.0 | 3.57× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 421.0 | 117.8 | 3.57× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 429.9 | 120.0 | 3.58× faster |
| 2D vector subtraction | existing row, tuple as right operand | 428.0 | 119.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 590.0 | 3.61× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,035.0 | 840.0 | 3.61× faster |
| integer operator.matmul | 3 elements, int64 | 454.9 | 125.7 | 3.62× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 250.0 | 3.64× faster |
| integer divide | 3 elements, int64 | 520.7 | 142.7 | 3.65× faster |
| Arguments: searchsorted right | 512 elements | 840.0 | 230.0 | 3.65× faster |
| broadcast arrays | 1,024 elements | 904.0 | 247.5 | 3.65× faster |
| ones like | 1,024 elements | 1,018.5 | 278.5 | 3.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,925.0 | 1,620.0 | 3.66× faster |
| where | 3 elements | 480.6 | 131.3 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 460.0 | 3.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.0 | 770.0 | 3.68× faster |
| broadcast arrays | 3 elements | 924.5 | 251.5 | 3.68× faster |
| moveaxis | 16 × 64 | 2,023.5 | 547.5 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| ix  | 3 elements | 1,765.3 | 476.5 | 3.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 414.8 | 111.8 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| moveaxis | 1 × 3 | 2,041.5 | 547.5 | 3.73× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 449.0 | 120.4 | 3.73× faster |
| 2D vector addition | existing row, tuple as left operand | 428.6 | 114.8 | 3.73× faster |
| broadcast shapes | 1,024 elements | 882.0 | 236.0 | 3.74× faster |
| deg2rad | 1,024 elements | 1,192.8 | 319.1 | 3.74× faster |
| hstack | 1,024 elements | 1,364.3 | 364.6 | 3.74× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 820.0 | 3.74× faster |
| linspace: dtype=bool | 512 samples | 3,595.0 | 960.0 | 3.74× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,310.0 | 1,415.0 | 3.75× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,425.0 | 3.75× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.0 | 4,300.0 | 3.77× faster |
| meshgrid | two 32-element vectors | 7,832.0 | 2,078.0 | 3.77× faster |
| identity | 32 × 32 | 1,381.5 | 366.5 | 3.77× faster |
| 2D vector addition | existing row, tuple as right operand | 430.0 | 114.0 | 3.77× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 360.0 | 3.78× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 365.0 | 3.78× faster |
| diff | 3 elements | 1,423.5 | 376.5 | 3.78× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,970.0 | 1,050.0 | 3.78× faster |
| operator.matmul | 1,024 elements | 869.5 | 229.5 | 3.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| isposinf | 1,024 elements | 1,381.5 | 363.5 | 3.80× faster |
| ravel multi index | 3 elements | 620.0 | 162.5 | 3.82× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,910.0 | 500.0 | 3.82× faster |
| broadcast shapes | 3 elements | 900.0 | 235.5 | 3.82× faster |
| 3D vector addition | existing row, tuple as right operand | 456.4 | 119.4 | 3.82× faster |
| integer true divide | 3 elements, int64 | 518.6 | 135.0 | 3.84× faster |
| inner | 1,024 elements | 884.0 | 230.0 | 3.84× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 451.3 | 116.9 | 3.86× faster |
| dot | 1,024 elements | 791.0 | 204.2 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| integer operator.true divide | 3 elements, int64 | 538.8 | 138.9 | 3.88× faster |
| 3D vector subtraction | existing row, tuple as left operand | 445.9 | 114.9 | 3.88× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector addition | existing row, tuple as left operand | 453.9 | 116.0 | 3.91× faster |
| 2D vector subtraction | existing row, tuple as left operand | 449.2 | 114.7 | 3.92× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,700.0 | 1,200.0 | 3.92× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,160.0 | 3.93× faster |
| radians | 1,024 elements | 1,195.9 | 304.5 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,000.0 | 760.0 | 3.95× faster |
| Array method: all | 3 elements | 651.8 | 164.3 | 3.97× faster |
| 3D vector subtraction | existing row, tuple as right operand | 470.4 | 118.5 | 3.97× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 456.3 | 114.0 | 4.00× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 448.3 | 111.4 | 4.02× faster |
| rollaxis | 16 × 64 | 499.0 | 123.0 | 4.06× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,230.0 | 1,040.0 | 4.07× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,450.0 | 7,455.0 | 4.08× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| rollaxis | 1 × 3 | 503.0 | 122.5 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| identity | 2 × 2 | 1,108.0 | 269.0 | 4.12× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,360.0 | 330.0 | 4.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| Arguments: ones like shape | 8 × 3, float64 | 1,000.0 | 240.0 | 4.17× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,400.0 | 570.0 | 4.21× faster |
| take | 3 elements | 662.0 | 157.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| unique: return index | 512 elements | 8,565.0 | 2,020.0 | 4.24× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,465.0 | 580.0 | 4.25× faster |
| squared length | 1,024 elements | 867.4 | 203.5 | 4.26× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,995.0 | 700.0 | 4.28× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,100.0 | 7,005.0 | 4.30× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 390.0 | 4.31× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,380.0 | 3,560.0 | 4.32× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,505.0 | 1,735.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| Arguments: var correction | 512 × 3, float64 | 14,690.0 | 3,360.0 | 4.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 180.0 | 4.39× faster |
| cumsum | 1,024 elements | 4,436.0 | 1,010.0 | 4.39× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,520.1 | 6,260.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,360.1 | 5,990.0 | 4.40× faster |
| expand dims | 3 elements | 1,179.5 | 267.0 | 4.42× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,650.0 | 1,500.0 | 4.43× faster |
| operator.matmul | 3 elements | 435.0 | 98.0 | 4.44× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,500.0 | 4.44× faster |
| expand dims | 1,024 elements | 1,182.0 | 265.0 | 4.46× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,400.0 | 760.0 | 4.47× faster |
| 2D vector cross product | pre-existing rows | 332.2 | 74.1 | 4.48× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 350.0 | 4.49× faster |
| linspace: endpoint=False | 512 samples | 2,875.0 | 640.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| Output reuse: prod | 512 × 3, float64 | 4,320.0 | 960.0 | 4.50× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 1,085.0 | 240.0 | 4.52× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 370.0 | 4.54× faster |
| full like | 3 elements | 617.0 | 135.5 | 4.55× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 175.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,575.0 | 344.0 | 4.58× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.0 | 1,080.0 | 4.59× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,470.0 | 3,330.0 | 4.65× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,795.0 | 1,030.0 | 4.66× faster |
| full | 3 elements | 491.0 | 105.0 | 4.68× faster |
| std | 1,024 elements | 6,004.0 | 1,282.0 | 4.68× faster |
| argwhere | 1,024 elements | 3,469.9 | 739.7 | 4.69× faster |
| broadcast to | 3 elements | 1,598.0 | 340.5 | 4.69× faster |
| interp.unordered | 3 elements | 553.5 | 117.5 | 4.71× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| dot | 3 elements | 348.0 | 72.9 | 4.77× faster |
| repeat | 3 elements | 634.0 | 132.5 | 4.78× faster |
| 2D vector dot product | pre-existing rows | 367.5 | 76.7 | 4.79× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,655.0 | 970.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,825.0 | 5,710.0 | 4.87× faster |
| rad2deg | 1,024 elements | 1,247.4 | 255.1 | 4.89× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 200.0 | 4.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 210.0 | 4.90× faster |
| array | 1,024 elements | 19,546.0 | 3,979.6 | 4.91× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 200.0 | 4.95× faster |
| interp | 3 elements | 566.0 | 114.0 | 4.96× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,000.0 | 5,840.0 | 4.97× faster |
| degrees | 1,024 elements | 1,238.7 | 249.2 | 4.97× faster |
| meshgrid | two 3-element vectors | 7,160.5 | 1,440.5 | 4.97× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,810.0 | 4.97× faster |
| inner | 3 elements | 457.5 | 92.0 | 4.97× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,895.0 | 380.0 | 4.99× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,370.0 | 5,030.0 | 5.04× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,330.1 | 5,810.0 | 5.05× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,670.0 | 925.0 | 5.05× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,100.0 | 5,555.0 | 5.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 170.0 | 5.06× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 640.0 | 5.08× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,600.0 | 510.0 | 5.10× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 190.0 | 5.11× faster |
| Output reuse: logical xor | 8 × 3, float64 | 970.0 | 190.0 | 5.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,855.0 | 5,040.0 | 5.13× faster |
| Array method: mean | 1,024 elements | 1,586.5 | 306.5 | 5.18× faster |
| linalg.det | 32 × 32 | 6,201.2 | 1,197.4 | 5.18× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| cross | 1,024 × 3 | 16,319.0 | 3,136.4 | 5.20× faster |
| determinant | 32 × 32 | 6,292.5 | 1,208.0 | 5.21× faster |
| 3D vector dot product | pre-existing rows | 384.3 | 73.5 | 5.23× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,875.0 | 540.0 | 5.32× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,725.0 | 510.0 | 5.34× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,255.0 | 5,010.0 | 5.44× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,220.0 | 590.0 | 5.46× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 340.0 | 5.47× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,550.0 | 5.48× faster |
| hstack | 3 elements | 961.7 | 175.2 | 5.49× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,930.0 | 1,260.0 | 5.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,875.0 | 340.0 | 5.51× faster |
| Output reuse: all | 8 × 3, float64 | 1,290.0 | 230.0 | 5.61× faster |
| Output reuse: sum | 8 × 3, float64 | 1,295.0 | 230.0 | 5.63× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,415.1 | 2,325.0 | 5.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,178.1 | 203.7 | 5.78× faster |
| squared length | 3 elements | 402.7 | 69.6 | 5.79× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,155.0 | 1,740.0 | 5.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,155.0 | 1,740.0 | 5.84× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,410.1 | 1,780.0 | 5.85× faster |
| Array method: mean | 3 elements | 1,460.0 | 249.5 | 5.85× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,945.0 | 3,060.0 | 5.86× faster |
| ones | 3 elements | 572.4 | 97.3 | 5.88× faster |
| ravel multi index | 1,024 elements | 3,736.0 | 631.5 | 5.92× faster |
| isclose | 1,024 elements | 10,379.5 | 1,745.0 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 180.0 | 6.00× faster |
| diagflat | 32 elements | 2,738.0 | 449.5 | 6.09× faster |
| nansum | 1,024 elements, finite/NaN | 4,376.5 | 709.5 | 6.17× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 225.0 | 6.22× faster |
| Arguments: unique options | 512 elements | 17,930.0 | 2,880.0 | 6.23× faster |
| argmax | 3 elements | 782.0 | 125.0 | 6.26× faster |
| unique: return index | 8 elements | 2,785.0 | 445.0 | 6.26× faster |
| Output reuse: any | 8 × 3, float64 | 1,315.0 | 210.0 | 6.26× faster |
| zeros like | 1,024 elements | 919.0 | 146.3 | 6.28× faster |
| linspace | 1,024 elements | 3,159.8 | 502.2 | 6.29× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,265.0 | 200.0 | 6.33× faster |
| linspace: dtype=int64 | 8 samples | 3,290.0 | 520.0 | 6.33× faster |
| 3D vector squared length | pre-existing rows | 445.1 | 70.2 | 6.34× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 33,565.1 | 5,280.0 | 6.36× faster |
| argmin | 3 elements | 784.0 | 122.5 | 6.40× faster |
| sum | 1,024 elements | 1,119.2 | 174.6 | 6.41× faster |
| around | 3 elements | 729.0 | 113.5 | 6.42× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,800.0 | 280.0 | 6.43× faster |
| 2D vector squared length | pre-existing rows | 443.6 | 68.8 | 6.45× faster |
| random.uniform | 3 elements | 1,282.0 | 197.5 | 6.49× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,235.0 | 190.0 | 6.50× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,020.0 | 310.0 | 6.52× faster |
| linspace: dtype=float64 | 8 samples | 2,865.0 | 430.0 | 6.66× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,280.0 | 190.0 | 6.74× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,545.0 | 815.0 | 6.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 260.0 | 6.81× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,105.0 | 160.0 | 6.91× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 445.0 | 6.92× faster |
| Arguments: interp period | 8 elements | 5,830.0 | 840.0 | 6.94× faster |
| allclose | 1,024 elements | 11,402.5 | 1,641.5 | 6.95× faster |
| ones like | 3 elements | 770.5 | 110.5 | 6.97× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| linspace: retstep=True | 8 samples | 2,660.0 | 380.0 | 7.00× faster |
| tile | 1,024 elements | 2,254.0 | 321.5 | 7.01× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,650.0 | 1,800.0 | 7.03× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| outer | 3 elements | 1,094.5 | 152.5 | 7.18× faster |
| fabs | 1,024 elements | 2,125.0 | 296.0 | 7.18× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,215.0 | 1,700.0 | 7.19× faster |
| searchsorted | 3 elements | 662.0 | 92.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| round | 3 elements | 681.4 | 94.3 | 7.23× faster |
| linspace: endpoint=False | 8 samples | 2,465.0 | 340.0 | 7.25× faster |
| zeros like | 3 elements | 688.7 | 94.4 | 7.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| isneginf | 3 elements | 832.0 | 113.5 | 7.33× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,785.0 | 240.0 | 7.44× faster |
| any | 3 elements | 1,184.0 | 158.5 | 7.47× faster |
| diagflat | 3 elements | 2,489.5 | 333.0 | 7.48× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,750.0 | 1,700.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| argsort | 3 elements, non-monotonic | 951.0 | 126.5 | 7.52× faster |
| prod | 3 elements | 942.5 | 124.5 | 7.57× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 400.0 | 7.67× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,480.0 | 190.0 | 7.79× faster |
| cumsum | 3 elements | 988.5 | 126.5 | 7.81× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 800.0 | 8.06× faster |
| cumprod | 3 elements | 941.1 | 116.5 | 8.08× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,925.0 | 230.0 | 8.37× faster |
| ptp | 3 elements | 1,382.0 | 165.0 | 8.38× faster |
| interp.unordered | 1,024 elements | 48,954.0 | 5,843.0 | 8.38× faster |
| sum | 3 elements | 950.0 | 111.8 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D vector squared distance | pre-existing rows | 629.2 | 73.5 | 8.56× faster |
| mean | 1,024 elements | 1,875.0 | 218.5 | 8.58× faster |
| squared distance | 3 elements | 623.3 | 72.4 | 8.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| any | 1,024 elements | 1,355.5 | 157.0 | 8.63× faster |
| amin | 3 elements | 939.1 | 108.5 | 8.66× faster |
| amax | 3 elements | 972.8 | 112.0 | 8.69× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,290.0 | 260.0 | 8.81× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,290.0 | 260.0 | 8.81× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 700.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| indices | 2 × 2 | 1,687.5 | 187.0 | 9.02× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 200.0 | 9.10× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 180.0 | 9.22× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 800.0 | 9.25× faster |
| isposinf | 3 elements | 1,050.0 | 113.5 | 9.25× faster |
| Output reuse: any | 512 × 3, float64 | 4,895.0 | 520.0 | 9.41× faster |
| clip | 3 elements | 1,364.7 | 142.9 | 9.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| 2D vector distance | pre-existing rows | 1,065.6 | 111.0 | 9.60× faster |
| 2D vector length (norm) | pre-existing rows | 764.8 | 79.4 | 9.63× faster |
| 3D vector length (norm) | pre-existing rows | 765.3 | 79.4 | 9.64× faster |
| linalg.norm | 3 elements | 766.2 | 79.2 | 9.67× faster |
| roll | 1,024 elements | 4,554.5 | 469.5 | 9.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,500.0 | 850.0 | 10.00× faster |
| 3D vector distance | pre-existing rows | 1,046.4 | 104.3 | 10.03× faster |
| interp.periodic | 3 elements | 5,767.5 | 573.5 | 10.06× faster |
| all | 3 elements | 1,145.2 | 113.8 | 10.06× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 7,100.0 | 700.0 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 230.0 | 10.22× faster |
| distance | 3 elements | 1,058.0 | 103.3 | 10.24× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 700.0 | 10.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,583.5 | 1,856.5 | 10.55× faster |
| 3D vector squared distance | pre-existing rows | 806.4 | 75.7 | 10.65× faster |
| determinant | 3 × 3 | 1,482.1 | 135.7 | 10.92× faster |
| mean | 3 elements | 1,704.0 | 154.0 | 11.06× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| unique: axis=0, return counts | 512 × 2 | 135,405.1 | 12,155.0 | 11.14× faster |
| Output reuse: std | 8 × 3, float64 | 5,540.0 | 495.0 | 11.19× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,750.0 | 600.0 | 11.25× faster |
| nansum | 3 elements, finite/NaN | 2,308.0 | 204.5 | 11.29× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,737.5 | 1,642.0 | 11.41× faster |
| linalg.det | 3 × 3 | 1,560.9 | 134.4 | 11.61× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,390.1 | 12,445.0 | 12.00× faster |
| Output reuse: all | 512 × 3, float64 | 5,830.0 | 480.0 | 12.15× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,810.0 | 230.0 | 12.22× faster |
| Output reuse: var | 8 × 3, float64 | 5,275.0 | 430.0 | 12.27× faster |
| unique: axis=0, return index | 512 × 2 | 147,830.1 | 11,705.1 | 12.63× faster |
| normalize | 3 elements | 1,163.9 | 91.2 | 12.76× faster |
| unique: return counts | 8 elements | 5,120.1 | 400.0 | 12.80× faster |
| linspace | 3 elements | 2,570.4 | 198.9 | 12.92× faster |
| random.randint | 3 elements | 2,871.5 | 218.5 | 13.14× faster |
| 2D vector normalization | pre-existing rows | 1,209.5 | 91.4 | 13.23× faster |
| argwhere | 3 elements | 1,559.3 | 116.7 | 13.36× faster |
| 3D vector normalization | pre-existing rows | 1,237.7 | 91.8 | 13.48× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,855.0 | 565.0 | 13.90× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,465.0 | 390.0 | 14.01× faster |
| Arguments: unique equal nan | 8 elements | 5,354.9 | 380.0 | 14.09× faster |
| roll | 3 elements | 4,218.5 | 295.0 | 14.30× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,350.0 | 650.0 | 14.38× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,740.0 | 390.0 | 14.72× faster |
| nanmax | 3 elements, finite/NaN | 1,652.0 | 109.0 | 15.16× faster |
| tile | 3 elements | 2,012.0 | 132.0 | 15.24× faster |
| Arguments: unique options | 8 elements | 9,315.0 | 610.0 | 15.27× faster |
| nanmin | 3 elements, finite/NaN | 1,711.0 | 107.0 | 15.99× faster |
| Arguments: var correction | 8 × 3, float64 | 5,635.0 | 350.0 | 16.10× faster |
| Array protocol: contains | 3 int64 elements | 1,051.6 | 64.6 | 16.28× faster |
| Arguments: std correction | 8 × 3, float64 | 5,950.0 | 350.0 | 17.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,890.0 | 340.0 | 17.32× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,625.0 | 320.0 | 17.58× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 205,195.0 | 11,450.0 | 17.92× faster |
| unique | 3 elements | 4,900.0 | 220.5 | 22.22× faster |
| std | 3 elements | 5,169.0 | 209.5 | 24.67× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,765.0 | 670.0 | 29.50× faster |
| unique: axis=0, return index | 8 × 2 | 16,905.1 | 540.0 | 31.31× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,110.0 | 690.0 | 32.04× faster |
| unique: axis=0, return counts | 8 × 2 | 18,225.0 | 550.0 | 33.14× faster |
| isclose | 3 elements | 8,442.0 | 242.5 | 34.81× faster |
| allclose | 3 elements | 9,473.5 | 143.0 | 66.25× faster |
| 3D vector cross product | pre-existing rows | 10,897.0 | 96.8 | 112.57× faster |
| cross | 3 elements | 10,931.0 | 95.6 | 114.34× faster |
| Array protocol: repr | 3 int64 elements | 13,005.0 | 108.3 | 120.08× faster |
| coplanar | 4 points | 13,702.5 | 50.0 | 274.05× faster |
| coplanar | 1,024 points | 687,822.8 | 981.0 | 701.14× faster |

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
