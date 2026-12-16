# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 18:58 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1978/1997**
Median nvarray vs NumPy: **2.17× faster** · Average nvarray vs NumPy: **3.67× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| divide **NumPy wins** | 1,024 elements | 458.0 | 631.7 | 1.38× slower |
| true divide **NumPy wins** | 1,024 elements | 492.3 | 665.5 | 1.35× slower |
| fmin.different **NumPy wins** | 1,024 elements | 419.5 | 525.5 | 1.25× slower |
| fmin **NumPy wins** | 1,024 elements | 454.0 | 561.0 | 1.24× slower |
| fmax **NumPy wins** | 1,024 elements | 517.5 | 564.5 | 1.09× slower |
| maximum **NumPy wins** | 1,024 elements | 429.1 | 458.4 | 1.07× slower |
| floor **NumPy wins** | 1,024 elements | 386.7 | 412.6 | 1.07× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,211.5 | 1,290.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 70.0 | 73.5 | 1.05× slower |
| minimum **NumPy wins** | 1,024 elements | 446.6 | 468.9 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.5 | 73.0 | 1.04× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 6,205.1 | 6,380.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 70.5 | 72.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 71.0 | 72.0 | 1.01× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 11,900.0 | 12,050.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.8 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.5 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 470.0 | same speed |
| expm1 | 1,024 elements | 3,852.0 | 3,851.0 | 1.00× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.1 | 10,500.1 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,300.0 | 1.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.5 | 12,000.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 15,900.0 | 1.01× faster |
| sinh | 1,024 elements | 6,765.6 | 6,660.1 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,800.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,740.1 | 9,585.1 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.5 | 11,950.5 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 20,450.5 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,300.0 | 16,000.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,301.0 | 18,900.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,300.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 7,420.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 7,165.1 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.1 | 6,280.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,081.1 | 70,332.6 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.1 | 5,685.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.5 | 9,100.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 14,500.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.1 | 5,365.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 13,100.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 4,810.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,000.0 | 1.03× faster |
| arctan2 | 1,024 elements | 8,842.0 | 8,550.9 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,800.0 | 1.03× faster |
| log10 | 1,024 elements | 5,266.5 | 5,088.5 | 1.03× faster |
| log1p | 1,024 elements | 4,980.5 | 4,811.5 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,300.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,200.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 11,000.0 | 1.04× faster |
| Output reuse: sqrt | 512 × 3, float64 | 790.0 | 760.0 | 1.04× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 5,595.0 | 1.04× faster |
| arccos | 1,024 elements | 4,517.7 | 4,340.8 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,600.0 | 1.04× faster |
| Array method: min | 1,024 elements | 467.7 | 448.7 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 11,200.0 | 1.04× faster |
| sin | 1,024 elements | 4,058.5 | 3,881.5 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| Array method: tolist | 3 elements | 129.7 | 124.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,348.5 | 4,156.5 | 1.05× faster |
| arctan | 1,024 elements | 3,630.0 | 3,469.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 210.9 | 201.3 | 1.05× faster |
| Array method: tobytes | 3 elements | 96.8 | 92.3 | 1.05× faster |
| cos | 1,024 elements | 4,219.1 | 4,018.6 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,663.7 | 83,409.7 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,855.0 | 5,570.1 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,225.2 | 15,419.6 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,898.6 | 70,154.6 | 1.05× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 8,600.0 | 1.06× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,600.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,400.0 | 1.06× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 800.0 | 1.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 11,000.0 | 1.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 10,950.5 | 1.07× faster |
| Array method: max | 1,024 elements | 469.2 | 438.9 | 1.07× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,500.5 | 1.07× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 750.0 | 700.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| tan | 1,024 elements | 4,641.9 | 4,320.1 | 1.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,550.5 | 1.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,500.5 | 1.08× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,640.1 | 10,685.1 | 1.09× faster |
| sin out | 512 elements | 2,250.0 | 2,060.0 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.5 | 8,400.0 | 1.11× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 415.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| bincount | 1,024 elements | 1,266.5 | 1,136.0 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 8,400.0 | 1.12× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 885.0 | 790.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 890.0 | 790.1 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,400.0 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,400.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 241.0 | 213.0 | 1.13× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,070.1 | 11,470.1 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| sqrt out | 512 elements | 480.0 | 420.0 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.1 | 1,950.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,414.0 | 51,740.9 | 1.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,100.1 | 11,400.1 | 1.15× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,310.1 | 11,580.1 | 1.15× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| pow | 1,024 elements | 6,809.4 | 5,881.5 | 1.16× faster |
| Array method: transpose | 1,024 elements | 205.0 | 177.0 | 1.16× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,295.1 | 6,295.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| power | 1,024 elements | 7,158.9 | 6,167.8 | 1.16× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.1 | 8,675.1 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 4,100.0 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 268.7 | 228.9 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,300.0 | 1.17× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| sqrt | 1,024 elements | 611.2 | 518.0 | 1.18× faster |
| Array method: transpose | 3 elements | 209.5 | 177.5 | 1.18× faster |
| logical and | 1,024 elements | 755.2 | 635.8 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 145.5 | 122.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 4,100.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,250.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.5 | 8,900.0 | 1.20× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.1 | 4,380.0 | 1.21× faster |
| interp | 1,024 elements | 3,379.0 | 2,801.5 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| Arguments: bincount weights | 512 elements | 970.0 | 800.0 | 1.21× faster |
| right shift | 1,024 elements | 542.4 | 447.0 | 1.21× faster |
| log2 | 1,024 elements | 3,664.0 | 2,998.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,700.0 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| fromiter | 1,024 elements | 14,185.1 | 11,517.6 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.1 | 4,240.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,775.5 | 1,423.5 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 750.0 | 1.25× faster |
| unique | 1,024 elements | 8,170.0 | 6,507.9 | 1.26× faster |
| operator.right shift | 1,024 elements | 564.3 | 449.1 | 1.26× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 455.0 | 360.0 | 1.26× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,345.6 | 1,063.4 | 1.27× faster |
| zeros | 1,024 elements | 211.0 | 166.4 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,690.3 | 20,200.2 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,710.3 | 20,170.2 | 1.27× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,150.0 | 900.0 | 1.28× faster |
| log | 1,024 elements | 3,656.0 | 2,854.5 | 1.28× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,445.6 | 1,127.3 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 114.3 | 88.7 | 1.29× faster |
| trunc | 1,024 elements | 415.0 | 322.0 | 1.29× faster |
| ptp | 1,024 elements | 1,598.5 | 1,239.0 | 1.29× faster |
| arcsinh | 1,024 elements | 9,096.6 | 7,043.6 | 1.29× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,700.0 | 1.29× faster |
| square | 1,024 elements | 390.5 | 301.5 | 1.30× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,150.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,600.5 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,405.3 | 20,180.2 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,465.3 | 20,140.2 | 1.31× faster |
| Array method: reshape | 1,024 elements | 167.7 | 127.4 | 1.32× faster |
| negative | 1,024 elements | 376.6 | 285.7 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,500.0 | 1.32× faster |
| squeeze | 1 × 3 | 243.0 | 183.5 | 1.32× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,340.0 | 1,010.0 | 1.33× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.9 | 168.6 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,000.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,250.5 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 450.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 450.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 450.0 | 1.33× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| isnan | 1,024 elements | 368.0 | 275.0 | 1.34× faster |
| hypot | 1,024 elements | 4,224.7 | 3,155.5 | 1.34× faster |
| random.rand | 1,024 elements | 3,963.5 | 2,959.0 | 1.34× faster |
| concatenate | 3 elements | 399.5 | 298.0 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,125.3 | 20,210.2 | 1.34× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 715.0 | 1.34× faster |
| Array method: ravel | 3 elements | 113.5 | 84.3 | 1.35× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,210.2 | 20,190.2 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 290.0 | 215.0 | 1.35× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,450.0 | 5,520.1 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 420.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,450.3 | 20,220.2 | 1.36× faster |
| isfinite | 1,024 elements | 362.5 | 267.0 | 1.36× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 950.5 | 700.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,500.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,500.0 | 1.36× faster |
| Output reuse: round | 512 × 3, float64 | 940.1 | 690.0 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,380.0 | 1.36× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 730.0 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,625.3 | 20,160.2 | 1.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| count nonzero | 1,024 elements | 506.0 | 368.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| Output reuse: log10 | 8 × 3, float64 | 415.0 | 300.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 3,900.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| exp | 1,024 elements | 3,170.5 | 2,287.5 | 1.39× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 310.0 | 1.39× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,650.0 | 2,630.0 | 1.39× faster |
| ceil | 1,024 elements | 368.4 | 265.4 | 1.39× faster |
| Output reuse: expm1 | 8 × 3, float64 | 375.0 | 270.0 | 1.39× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 280.0 | 1.39× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,150.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 2,400.0 | 1.40× faster |
| flip | 3 elements | 365.0 | 261.0 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 8,000.0 | 1.40× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 8,500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 750.0 | 1.40× faster |
| arange | 1,024 elements | 624.7 | 446.0 | 1.40× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 920.0 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 7,700.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,700.0 | 1.41× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 270.0 | 1.41× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 270.0 | 1.41× faster |
| abs | 1,024 elements | 363.3 | 257.7 | 1.41× faster |
| integer negative | 1,024 elements, int64 | 376.8 | 266.9 | 1.41× faster |
| Output reuse: clip | 512 × 3, float64 | 1,830.1 | 1,290.0 | 1.42× faster |
| logical xor | 1,024 elements | 861.7 | 607.0 | 1.42× faster |
| isinf | 1,024 elements | 375.0 | 264.0 | 1.42× faster |
| var | 3 elements | 4,838.0 | 3,401.5 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,550.0 | 8,100.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 560.0 | 1.43× faster |
| multiply | 1,024 elements | 432.6 | 302.8 | 1.43× faster |
| subtract | 1,024 elements | 431.6 | 301.9 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| rint | 1,024 elements | 414.0 | 288.5 | 1.44× faster |
| flip | 1,024 elements | 378.0 | 263.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| Output reuse: isinf | 512 × 3, float64 | 460.0 | 320.0 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 4,820.0 | 1.44× faster |
| concatenate | 1,024 elements | 716.5 | 496.5 | 1.44× faster |
| absolute | 1,024 elements | 390.6 | 270.5 | 1.44× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| float64 | scalar 1,024 | 126.5 | 87.5 | 1.45× faster |
| Output reuse: arccos | 8 × 3, float64 | 405.0 | 280.0 | 1.45× faster |
| add | 1,024 elements | 438.2 | 302.4 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| atleast 1d | 1,024 elements | 208.5 | 143.5 | 1.45× faster |
| integer operator.negative | 1,024 elements, int64 | 375.0 | 257.9 | 1.45× faster |
| empty | 1,024 elements | 150.1 | 103.2 | 1.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 715.0 | 1.45× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,185.2 | 814.6 | 1.45× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 2,300.0 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 260.0 | 1.46× faster |
| atleast 1d | 3 elements | 209.0 | 143.0 | 1.46× faster |
| empty | 3 elements | 124.4 | 85.0 | 1.46× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| nvarray | 3 elements | 135.2 | 92.1 | 1.47× faster |
| sign | 1,024 elements | 698.1 | 474.6 | 1.47× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,500.0 | 1.48× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,746.5 | 1,851.8 | 1.48× faster |
| random.seed | seed value | 1,418.0 | 952.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,209.7 | 812.1 | 1.49× faster |
| divmod | 1,024 elements | 5,193.4 | 3,484.6 | 1.49× faster |
| var | 1,024 elements | 5,674.6 | 3,799.0 | 1.49× faster |
| zeros | 3 elements | 135.2 | 90.4 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,340.1 | 1.50× faster |
| float64 | scalar 3 | 126.5 | 84.5 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,400.0 | 3,600.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 560.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,050.5 | 700.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,870.0 | 1,910.0 | 1.50× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,810.0 | 3,860.0 | 1.51× faster |
| nvarray | 1,024 elements | 208.6 | 138.2 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 785.0 | 520.0 | 1.51× faster |
| Array method: astype | 1,024 elements | 450.8 | 297.7 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,850.0 | 1.51× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 560.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,900.0 | 1.53× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,850.1 | 4,480.1 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| copysign | 1,024 elements | 705.0 | 460.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,155.1 | 4,660.1 | 1.54× faster |
| Output reuse: add | 512 × 3, float64 | 645.0 | 420.0 | 1.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 690.0 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,615.3 | 1,050.8 | 1.54× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,250.5 | 1.54× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 650.0 | 1.54× faster |
| greater | 1,024 elements | 406.0 | 263.6 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,704.6 | 1,106.6 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,730.0 | 1.54× faster |
| operator.divmod | 1,024 elements | 1,920.0 | 1,242.9 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,300.0 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 1,899.5 | 1,228.4 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 420.0 | 1.55× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 510.0 | 1.55× faster |
| floor divide | 1,024 elements | 4,832.6 | 3,118.5 | 1.55× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 470.0 | 1.55× faster |
| iterable | 3 elements | 115.0 | 74.0 | 1.55× faster |
| logical not | 1,024 elements | 673.6 | 433.3 | 1.55× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 450.0 | 1.56× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,245.0 | 800.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,653.9 | 1,057.4 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| around.decimals | 1,024 elements | 2,286.5 | 1,459.5 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 420.0 | 1.57× faster |
| iterable | 1,024 elements | 115.5 | 73.5 | 1.57× faster |
| frombuffer.writable | 1,024 elements | 195.5 | 124.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 7,800.0 | 1.58× faster |
| indices | 32 × 32 | 2,339.0 | 1,482.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 7,600.0 | 1.58× faster |
| Array method: reshape | 3 elements | 175.7 | 111.2 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 397.2 | 251.2 | 1.58× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| round.decimals | 1,024 elements | 2,193.0 | 1,384.5 | 1.58× faster |
| left shift | 1,024 elements | 523.9 | 330.7 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,500.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 8,000.0 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 397.4 | 250.3 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| pow | 3 elements | 257.3 | 161.9 | 1.59× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 560.0 | 1.59× faster |
| Output reuse: fmax | 512 × 3, float64 | 890.0 | 560.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,600.0 | 1.59× faster |
| greater equal | 1,024 elements | 403.8 | 253.1 | 1.60× faster |
| Array method: all | 1,024 elements | 828.6 | 519.2 | 1.60× faster |
| integer less | 1,024 elements, int64 | 408.2 | 255.7 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 401.4 | 251.4 | 1.60× faster |
| vecdot | 1,024 elements | 863.5 | 540.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,250.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 1,905.0 | 1,190.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,100.0 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 406.7 | 253.1 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,800.0 | 1.61× faster |
| random.uniform | 1,024 elements | 4,960.0 | 3,085.0 | 1.61× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| equal | 1,024 elements | 402.5 | 250.2 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,400.0 | 7,700.0 | 1.61× faster |
| take | 1,024 elements | 1,320.0 | 819.5 | 1.61× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 2,900.0 | 1,800.0 | 1.61× faster |
| Arguments: astype dtype | 512 × 3, float64 | 580.0 | 360.0 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| operator.left shift | 1,024 elements | 529.6 | 328.2 | 1.61× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 650.0 | 1.62× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 650.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,350.0 | 1.62× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 760.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| Output reuse: fmin | 512 × 3, float64 | 900.0 | 555.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.5 | 5,850.5 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 6,150.5 | 1.63× faster |
| less equal | 1,024 elements | 409.9 | 251.8 | 1.63× faster |
| fromiter | 3 elements | 453.5 | 278.5 | 1.63× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 485.0 | 1.63× faster |
| where(condition): 1d | 8 elements | 310.0 | 190.0 | 1.63× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,900.0 | 1.63× faster |
| frombuffer.writable | 3 elements | 202.0 | 123.5 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| copysign | 3 elements | 262.0 | 160.0 | 1.64× faster |
| Arguments: fromiter count | 8 Python integers | 590.0 | 360.0 | 1.64× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 250.0 | 1.64× faster |
| bincount | 3 elements | 257.5 | 157.0 | 1.64× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,450.5 | 2,100.0 | 1.64× faster |
| power | 3 elements | 256.9 | 156.3 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 420.2 | 255.4 | 1.65× faster |
| subtract | 3 elements | 243.1 | 147.6 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,800.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| integer operator.equal | 1,024 elements, int64 | 415.5 | 252.1 | 1.65× faster |
| argmax | 1,024 elements | 1,275.0 | 773.5 | 1.65× faster |
| rad2deg | 3 elements | 228.1 | 138.3 | 1.65× faster |
| integer operator.greater equal | 1,024 elements, int64 | 421.4 | 255.4 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 7,000.0 | 1.65× faster |
| Array method: flatten | 1,024 elements | 323.3 | 195.9 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,150.0 | 2,500.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 450.0 | 1.67× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,000.5 | 6,600.0 | 1.67× faster |
| degrees | 3 elements | 215.3 | 129.1 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 2,750.0 | 1.67× faster |
| deg2rad | 3 elements | 214.0 | 127.9 | 1.67× faster |
| Array method: copy | 1,024 elements | 320.1 | 191.0 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,550.0 | 1.68× faster |
| Array protocol: unpickle | 3 int64 elements | 2,566.8 | 1,529.5 | 1.68× faster |
| integer absolute | 1,024 elements, int64 | 431.9 | 257.3 | 1.68× faster |
| less | 1,024 elements | 428.2 | 254.9 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 505.0 | 300.0 | 1.68× faster |
| remainder | 1,024 elements | 4,881.1 | 2,899.5 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,920.0 | 4,110.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,300.0 | 6,700.0 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 425.0 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.5 | 1,800.0 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,560.0 | 920.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 200.0 | 1.70× faster |
| prod | 1,024 elements | 2,215.5 | 1,303.0 | 1.70× faster |
| add | 3 elements | 245.3 | 144.2 | 1.70× faster |
| trunc | 3 elements | 263.0 | 154.5 | 1.70× faster |
| fabs | 3 elements | 238.5 | 140.0 | 1.70× faster |
| invert | 1,024 elements | 444.3 | 260.8 | 1.70× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: isnan | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 170.0 | 1.71× faster |
| Array method: copy | 3 elements | 171.0 | 100.1 | 1.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 505.0 | 295.0 | 1.71× faster |
| bitwise invert | 1,024 elements | 442.7 | 258.6 | 1.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 4,200.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.5 | 700.0 | 1.71× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,465.1 | 8,990.1 | 1.72× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 370.0 | 215.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| multiply | 3 elements | 253.3 | 146.7 | 1.73× faster |
| integer operator.less | 1,024 elements, int64 | 438.1 | 253.7 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| bitwise not | 1,024 elements | 450.5 | 260.7 | 1.73× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 260.0 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.2 | 280.9 | 1.73× faster |
| diagonal | 32 × 32 | 498.5 | 288.0 | 1.73× faster |
| Array method: flatten | 3 elements | 173.5 | 100.2 | 1.73× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.1 | 153.1 | 1.73× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,300.0 | 750.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.5 | 3,000.0 | 1.73× faster |
| integer subtract | 1,024 elements, int64 | 497.3 | 286.1 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.5 | 2,100.0 | 1.74× faster |
| not equal | 1,024 elements | 440.1 | 252.7 | 1.74× faster |
| Output reuse: concatenate | 8 × 3, float64 | 575.0 | 330.0 | 1.74× faster |
| array split | 1,024 elements | 4,454.0 | 2,555.0 | 1.74× faster |
| array | 3 elements | 230.4 | 132.1 | 1.74× faster |
| square | 3 elements | 246.0 | 141.0 | 1.74× faster |
| integer operator.less equal | 1,024 elements, int64 | 443.0 | 253.5 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.5 | 1,600.0 | 1.75× faster |
| fmin | 3 elements | 283.0 | 161.5 | 1.75× faster |
| diagonal | 1 × 3 | 497.5 | 283.5 | 1.75× faster |
| mod | 1,024 elements | 5,107.9 | 2,904.2 | 1.76× faster |
| fmax | 3 elements | 274.5 | 156.0 | 1.76× faster |
| integer operator.invert | 1,024 elements, int64 | 479.7 | 272.6 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 450.7 | 256.1 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 639.0 | 360.8 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.9 | 255.9 | 1.77× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,453.9 | 2,510.5 | 1.77× faster |
| operator.xor | 1,024 elements | 498.0 | 280.6 | 1.77× faster |
| bitwise xor | 1,024 elements | 494.8 | 278.5 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D vector component-wise multiplication | pre-existing rows | 272.5 | 153.2 | 1.78× faster |
| integer multiply | 1,024 elements, int64 | 614.7 | 345.5 | 1.78× faster |
| Output reuse: vecdot | 8 × 3, float64 | 570.0 | 320.0 | 1.78× faster |
| bitwise and | 1,024 elements | 495.7 | 277.9 | 1.78× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| integer not equal | 1,024 elements, int64 | 471.0 | 263.1 | 1.79× faster |
| logical or | 1,024 elements | 783.6 | 437.6 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,080.0 | 1.80× faster |
| radians | 3 elements | 229.4 | 127.6 | 1.80× faster |
| ndim | 1,024 elements | 165.5 | 92.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 750.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| mod | 3 elements | 251.5 | 139.6 | 1.80× faster |
| argmin | 1,024 elements | 1,118.0 | 619.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,550.0 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 470.0 | 260.0 | 1.81× faster |
| ndim | 3 elements | 165.5 | 91.5 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| atleast 2d | 3 elements | 393.5 | 217.0 | 1.81× faster |
| integer operator.add | 1,024 elements, int64 | 494.7 | 272.3 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 610.0 | 1.82× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,400.0 | 1.82× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,950.0 | 1.82× faster |
| integer add | 1,024 elements, int64 | 497.4 | 272.7 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| unique: return counts | 512 elements | 8,145.1 | 4,450.1 | 1.83× faster |
| integer operator.subtract | 1,024 elements, int64 | 499.7 | 272.9 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| bitwise or | 1,024 elements | 511.9 | 279.2 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 490.0 | 1.84× faster |
| atleast 2d | 1,024 elements | 390.5 | 212.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| integer power | 1,024 elements, int64 | 1,493.2 | 809.2 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 3D vector addition | pre-existing rows | 280.7 | 151.9 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 6,650.5 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| remainder | 3 elements | 257.0 | 138.9 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| signbit | 1,024 elements | 351.0 | 189.5 | 1.85× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 518.1 | 279.4 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 7,000.0 | 1.86× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D vector addition | pre-existing rows | 279.6 | 150.1 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,900.0 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,315.3 | 15,180.2 | 1.87× faster |
| split | 1,024 elements | 4,940.5 | 2,647.5 | 1.87× faster |
| exp | 3 elements | 246.5 | 132.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,300.0 | 1.87× faster |
| Output reuse: right shift | 8 × 3, int64 | 505.0 | 270.0 | 1.87× faster |
| empty like | 3 elements | 215.5 | 115.0 | 1.87× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,600.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| copy | 1,024 elements | 465.0 | 248.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.5 | 1,600.0 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 431.7 | 230.1 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,880.1 | 4,200.1 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 340.0 | 1.88× faster |
| integer operator.not equal | 1,024 elements, int64 | 483.8 | 256.6 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.5 | 5,600.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,700.0 | 6,700.0 | 1.90× faster |
| frombuffer | 3 elements | 230.5 | 121.5 | 1.90× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 950.0 | 500.0 | 1.90× faster |
| integer minimum | 1,024 elements, int64 | 446.0 | 234.6 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,050.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 374.0 | 196.5 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 2,100.0 | 1.90× faster |
| log10 | 3 elements | 253.5 | 133.0 | 1.91× faster |
| expm1 | 3 elements | 247.0 | 129.5 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 3,300.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| 3D vector subtraction | pre-existing rows | 284.3 | 148.9 | 1.91× faster |
| frombuffer | 1,024 elements | 233.0 | 122.0 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 6,700.0 | 1.91× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,350.5 | 2,800.0 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,935.3 | 15,140.2 | 1.91× faster |
| floor divide | 3 elements | 260.6 | 136.2 | 1.91× faster |
| arctan | 3 elements | 255.5 | 133.5 | 1.91× faster |
| log2 | 3 elements | 246.0 | 128.5 | 1.91× faster |
| sinh | 3 elements | 280.5 | 146.5 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 5,900.0 | 1.92× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 6,200.0 | 1.92× faster |
| arcsin | 3 elements | 252.5 | 131.5 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,550.0 | 6,000.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| array split | 3 elements | 3,853.0 | 2,000.5 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,800.0 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,600.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D vector subtraction | pre-existing rows | 282.8 | 146.4 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,201.2 | 621.0 | 1.93× faster |
| true divide | 3 elements | 236.8 | 122.4 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,450.5 | 5,900.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,545.0 | 1,310.1 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| floor | 3 elements | 216.2 | 111.1 | 1.95× faster |
| log | 3 elements | 243.5 | 125.0 | 1.95× faster |
| divide | 3 elements | 236.8 | 121.3 | 1.95× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,300.0 | 2,200.0 | 1.95× faster |
| signbit | 3 elements | 242.5 | 124.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 246.5 | 126.0 | 1.96× faster |
| log1p | 3 elements | 257.5 | 131.5 | 1.96× faster |
| integer divide | 1,024 elements, int64 | 1,278.1 | 651.6 | 1.96× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.5 | 1,550.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,150.0 | 1,600.0 | 1.97× faster |
| rint | 3 elements | 253.0 | 128.5 | 1.97× faster |
| interp.periodic | 1,024 elements | 26,239.2 | 13,322.1 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,508.6 | 761.3 | 1.98× faster |
| arctan2 | 3 elements | 271.8 | 137.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,135.1 | 570.0 | 1.99× faster |
| integer less | 3 elements, int64 | 242.2 | 121.3 | 2.00× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,232.6 | 617.1 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.5 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.5 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 290.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.5 | 550.0 | 2.00× faster |
| fmin.different | 3 elements | 243.5 | 121.5 | 2.00× faster |
| linalg.norm | 1,024 elements | 1,200.9 | 596.5 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,809.2 | 1,888.1 | 2.02× faster |
| Output reuse: remainder | 8 × 3, float64 | 545.0 | 270.0 | 2.02× faster |
| isinf | 3 elements | 252.5 | 125.0 | 2.02× faster |
| logical or | 3 elements | 250.3 | 123.2 | 2.03× faster |
| isnan | 3 elements | 251.0 | 123.5 | 2.03× faster |
| operator.divmod | 3 elements | 572.7 | 281.3 | 2.04× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,945.3 | 15,160.2 | 2.04× faster |
| logical xor | 3 elements | 255.8 | 125.3 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| integer pow | 3 elements, int64 | 240.7 | 117.1 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| empty like | 1,024 elements | 234.5 | 114.0 | 2.06× faster |
| integer divmod | 3 elements, int64 | 545.9 | 265.0 | 2.06× faster |
| isfinite | 3 elements | 261.0 | 126.5 | 2.06× faster |
| column stack | 1,024 elements | 1,722.0 | 834.0 | 2.06× faster |
| copy | 3 elements | 317.0 | 153.5 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,450.5 | 2.07× faster |
| arange | 3 elements | 270.0 | 130.2 | 2.07× faster |
| integer greater | 3 elements, int64 | 244.7 | 117.7 | 2.08× faster |
| integer pow | 1,024 elements, int64 | 1,587.9 | 763.0 | 2.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,915.0 | 920.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| isscalar | 1,024 elements | 530.0 | 254.0 | 2.09× faster |
| minimum | 3 elements | 244.4 | 116.9 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 410.0 | 2.10× faster |
| integer floor divide | 3 elements, int64 | 240.0 | 114.1 | 2.10× faster |
| Array method: astype | 3 elements | 230.1 | 109.3 | 2.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| maximum | 3 elements | 256.8 | 121.9 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| bitwise or | 3 elements | 239.9 | 113.7 | 2.11× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,090.0 | 2.11× faster |
| split | 3 elements | 4,436.0 | 2,097.5 | 2.11× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,750.0 | 1,300.0 | 2.12× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,205.3 | 15,210.2 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| hypot | 3 elements | 244.1 | 115.2 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 575.0 | 2.12× faster |
| sin | 3 elements | 219.5 | 103.4 | 2.12× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,030.0 | 485.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| bitwise and | 3 elements | 242.5 | 113.8 | 2.13× faster |
| integer less equal | 3 elements, int64 | 241.2 | 113.1 | 2.13× faster |
| equal | 3 elements | 246.0 | 115.3 | 2.13× faster |
| integer not equal | 3 elements, int64 | 253.7 | 118.8 | 2.14× faster |
| less equal | 3 elements | 248.0 | 116.1 | 2.14× faster |
| size | 3 elements | 203.0 | 95.0 | 2.14× faster |
| not equal | 3 elements | 259.6 | 121.4 | 2.14× faster |
| where | 1,024 elements | 1,091.9 | 510.6 | 2.14× faster |
| integer greater equal | 3 elements, int64 | 256.0 | 119.7 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| greater equal | 3 elements | 248.5 | 115.6 | 2.15× faster |
| ceil | 3 elements | 216.5 | 100.7 | 2.15× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 1,000.0 | 2.15× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| isscalar | 3 elements | 530.0 | 246.5 | 2.15× faster |
| Output reuse: not equal | 512 × 3, float64 | 710.0 | 330.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer equal | 3 elements, int64 | 242.7 | 112.6 | 2.16× faster |
| logical not | 3 elements | 219.8 | 101.8 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.5 | 7,400.0 | 2.16× faster |
| less | 3 elements | 264.8 | 122.4 | 2.16× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,450.0 | 670.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| size | 1,024 elements | 213.5 | 98.5 | 2.17× faster |
| Output reuse: take | 512 × 3, float64 | 2,040.0 | 940.0 | 2.17× faster |
| greater | 3 elements | 248.6 | 114.5 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 7,000.0 | 2.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,450.5 | 2.17× faster |
| Output reuse: stack | 512 × 3, float64 | 4,720.1 | 2,170.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| right shift | 3 elements | 244.3 | 112.0 | 2.18× faster |
| bitwise not | 3 elements | 218.0 | 99.7 | 2.19× faster |
| integer negative | 3 elements, int64 | 217.3 | 99.1 | 2.19× faster |
| cos | 3 elements | 218.7 | 99.5 | 2.20× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 500.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,100.0 | 5,500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,650.5 | 7,100.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 1,950.5 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 5,800.0 | 2.21× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,810.0 | 820.0 | 2.21× faster |
| tan | 3 elements | 229.7 | 103.8 | 2.21× faster |
| absolute | 3 elements | 217.3 | 97.8 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.5 | 1,350.0 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 7,100.0 | 2.23× faster |
| integer subtract | 3 elements, int64 | 245.6 | 110.2 | 2.23× faster |
| integer positive | 3 elements, int64 | 215.5 | 96.6 | 2.23× faster |
| Arguments: tobytes order | 512 × 3, float64 | 805.0 | 360.0 | 2.24× faster |
| arccos | 3 elements | 219.7 | 98.2 | 2.24× faster |
| logical and | 3 elements | 257.4 | 115.0 | 2.24× faster |
| bitwise xor | 3 elements | 255.4 | 114.1 | 2.24× faster |
| positive | 3 elements | 227.1 | 101.2 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 120.0 | 2.25× faster |
| left shift | 3 elements | 258.7 | 114.9 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,500.0 | 2.25× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| invert | 3 elements | 213.3 | 94.2 | 2.26× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 225.0 | 2.27× faster |
| integer remainder | 3 elements, int64 | 256.0 | 112.8 | 2.27× faster |
| bitwise invert | 3 elements | 213.6 | 94.0 | 2.27× faster |
| integer mod | 3 elements, int64 | 242.3 | 106.6 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,550.0 | 2,000.0 | 2.27× faster |
| integer add | 3 elements, int64 | 257.3 | 112.9 | 2.28× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.5 | 1,050.0 | 2.29× faster |
| 3D vector component-wise division | pre-existing rows | 268.7 | 117.5 | 2.29× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.5 | 118.2 | 2.29× faster |
| sign | 3 elements | 217.7 | 95.1 | 2.29× faster |
| Output reuse: add | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| normalize | 1,024 elements | 2,043.4 | 889.6 | 2.30× faster |
| integer operator.not equal | 3 elements, int64 | 278.7 | 121.2 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D vector component-wise division | pre-existing rows | 272.2 | 117.8 | 2.31× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 386.4 | 167.0 | 2.31× faster |
| vstack | 1,024 elements | 1,636.0 | 707.0 | 2.31× faster |
| sqrt | 3 elements | 221.5 | 95.7 | 2.31× faster |
| integer power | 3 elements, int64 | 260.0 | 112.0 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.1 | 120.0 | 2.33× faster |
| integer absolute | 3 elements, int64 | 214.2 | 92.0 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 436.2 | 187.1 | 2.33× faster |
| integer abs | 3 elements, int64 | 226.0 | 96.9 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| integer minimum | 3 elements, int64 | 240.6 | 103.1 | 2.33× faster |
| integer operator.greater | 3 elements, int64 | 265.2 | 113.5 | 2.34× faster |
| integer operator.remainder | 3 elements, int64 | 262.5 | 112.3 | 2.34× faster |
| integer operator.power | 3 elements, int64 | 261.3 | 111.6 | 2.34× faster |
| operator.floordiv | 3 elements | 262.4 | 111.8 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,160.0 | 920.0 | 2.35× faster |
| integer operator.equal | 3 elements, int64 | 267.0 | 113.5 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| integer maximum | 3 elements, int64 | 242.8 | 102.7 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| integer operator.less equal | 3 elements, int64 | 269.2 | 113.2 | 2.38× faster |
| integer operator.less | 3 elements, int64 | 277.8 | 116.7 | 2.38× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,595.0 | 670.0 | 2.38× faster |
| column stack | 3 elements | 1,160.0 | 486.5 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 220.3 | 92.2 | 2.39× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,990.0 | 830.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.5 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,250.5 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 231.1 | 96.3 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| full | 1,024 elements | 706.5 | 294.0 | 2.40× faster |
| result type | 1,024 elements | 165.7 | 68.9 | 2.40× faster |
| operator.right shift | 3 elements | 282.6 | 117.5 | 2.41× faster |
| integer multiply | 3 elements, int64 | 254.5 | 105.7 | 2.41× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.5 | 1,100.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,150.1 | 2.42× faster |
| operator.left shift | 3 elements | 286.6 | 118.5 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| result type | 3 elements | 166.9 | 68.9 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,380.1 | 980.0 | 2.43× faster |
| integer operator.greater equal | 3 elements, int64 | 279.9 | 115.2 | 2.43× faster |
| operator.xor | 3 elements | 272.1 | 111.8 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| abs | 3 elements | 216.7 | 88.8 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,750.0 | 5,200.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,121.6 | 3,719.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| diag | 32 elements | 972.0 | 395.5 | 2.46× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,950.0 | 1,200.0 | 2.46× faster |
| unravel index | 3 elements | 523.0 | 212.5 | 2.46× faster |
| integer operator.positive | 1,024 elements, int64 | 473.1 | 192.2 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,350.0 | 4,200.0 | 2.46× faster |
| nonzero | 3 elements | 412.0 | 167.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 850.0 | 2.47× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,050.0 | 425.0 | 2.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 170.0 | 2.47× faster |
| amax | 1,024 elements | 1,088.5 | 439.8 | 2.47× faster |
| negative | 3 elements | 233.0 | 94.1 | 2.48× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 690.0 | 2.48× faster |
| integer operator.positive | 3 elements, int64 | 228.0 | 91.8 | 2.48× faster |
| 3D vector absolute value | pre-existing rows | 222.8 | 89.6 | 2.49× faster |
| repeat | 1,024 elements | 1,889.5 | 758.0 | 2.49× faster |
| bool | scalar 1,024 | 187.0 | 75.0 | 2.49× faster |
| amin | 1,024 elements | 1,027.8 | 411.3 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| integer operator.negative | 3 elements, int64 | 244.8 | 97.9 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,420.0 | 2.51× faster |
| Output reuse: round | 8 × 3, float64 | 790.0 | 315.0 | 2.51× faster |
| Array method: max | 3 elements | 359.8 | 143.2 | 2.51× faster |
| bool | scalar 3 | 188.5 | 75.0 | 2.51× faster |
| shape | 1,024 elements | 187.5 | 74.5 | 2.52× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 4,000.0 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| Array method: prod | 3 elements | 449.0 | 177.0 | 2.54× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 185.0 | 2.54× faster |
| Arguments: unique equal nan | 512 elements | 6,945.1 | 2,730.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| integer operator.multiply | 3 elements, int64 | 267.6 | 105.0 | 2.55× faster |
| unravel index | 1,024 elements | 1,802.5 | 706.0 | 2.55× faster |
| shape | 3 elements | 198.0 | 77.5 | 2.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 480.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| diag | 3 elements | 754.0 | 294.0 | 2.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| reshape | 1,024 elements | 505.5 | 196.5 | 2.57× faster |
| array equiv | 1,024 elements | 1,294.5 | 503.0 | 2.57× faster |
| integer operator.add | 3 elements, int64 | 266.2 | 103.2 | 2.58× faster |
| 2D vector negation | pre-existing rows | 238.6 | 92.5 | 2.58× faster |
| integer operator.subtract | 3 elements, int64 | 271.1 | 104.8 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| vstack | 3 elements | 1,304.5 | 503.0 | 2.59× faster |
| around.decimals | 3 elements | 1,693.5 | 652.5 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D vector unary plus | pre-existing rows | 240.5 | 92.1 | 2.61× faster |
| array equal | 1,024 elements | 1,083.5 | 414.5 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| Output reuse: less | 8 × 3, float64 | 445.0 | 170.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,135.1 | 1,570.0 | 2.63× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 660.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,900.0 | 2.64× faster |
| Array method: min | 3 elements | 368.5 | 139.4 | 2.64× faster |
| array equiv | 3 elements | 1,032.5 | 390.5 | 2.64× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,750.1 | 2,910.0 | 2.66× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,050.0 | 2.67× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,920.0 | 720.0 | 2.67× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,600.0 | 600.0 | 2.67× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,360.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 680.0 | 2.68× faster |
| transpose | 1 × 3 | 325.5 | 121.5 | 2.68× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,555.0 | 580.0 | 2.68× faster |
| 3D vector negation | pre-existing rows | 240.8 | 89.7 | 2.68× faster |
| integer operator.absolute | 3 elements, int64 | 243.7 | 90.4 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,040.2 | 6,320.1 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| count nonzero | 3 elements | 223.0 | 82.5 | 2.70× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 440.0 | 2.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Array method: any | 3 elements | 749.5 | 276.0 | 2.72× faster |
| transpose | 16 × 64 | 330.0 | 121.5 | 2.72× faster |
| Output reuse: positive | 512 × 3, float64 | 815.0 | 300.0 | 2.72× faster |
| eye | 2 × 2 | 747.5 | 275.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,450.0 | 900.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 3D vector unary plus | pre-existing rows | 251.0 | 92.0 | 2.73× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 410.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,800.0 | 1,750.5 | 2.74× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,125.1 | 410.0 | 2.74× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,925.1 | 1,430.0 | 2.74× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| full like | 1,024 elements | 839.5 | 305.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| round.decimals | 3 elements | 1,798.5 | 652.5 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 650.5 | 2.77× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,135.0 | 410.0 | 2.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 780.0 | 2.77× faster |
| squared distance | 1,024 elements | 1,297.1 | 468.3 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,050.5 | 4,700.0 | 2.78× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,680.0 | 605.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 270.0 | 2.78× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| intp | scalar 3 | 213.5 | 76.5 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.1 | 800.0 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 311.0 | 111.0 | 2.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 770.0 | 2.81× faster |
| outer | 1,024 elements | 6,466.6 | 2,303.5 | 2.81× faster |
| ones | 1,024 elements | 768.5 | 273.1 | 2.81× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,700.0 | 4,500.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.5 | 600.0 | 2.83× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.5 | 600.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,550.5 | 4,400.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.5 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.5 | 700.0 | 2.86× faster |
| eye | 32 × 32 | 1,049.5 | 367.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 566.5 | 198.0 | 2.86× faster |
| clip | 1,024 elements | 1,661.6 | 580.6 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| nonzero | 1,024 elements | 2,294.0 | 799.5 | 2.87× faster |
| Output reuse: stack | 8 × 3, float64 | 1,670.0 | 580.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,350.0 | 2,200.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.0 | 660.0 | 2.91× faster |
| Output reuse: sum | 512 × 3, float64 | 4,980.0 | 1,710.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,798.0 | 616.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.5 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 650.5 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 650.0 | 2.92× faster |
| Arguments: reshape copy | 8 × 3, float64 | 820.0 | 280.0 | 2.93× faster |
| all | 1,024 elements | 1,301.1 | 442.3 | 2.94× faster |
| Arguments: interp period | 512 elements | 9,490.1 | 3,220.1 | 2.95× faster |
| trace | 32 × 32 | 747.0 | 253.0 | 2.95× faster |
| diff | 1,024 elements | 1,646.5 | 557.5 | 2.95× faster |
| isneginf | 1,024 elements | 1,115.5 | 375.5 | 2.97× faster |
| reshape | 3 elements | 523.5 | 175.0 | 2.99× faster |
| intp | scalar 1,024 | 221.5 | 74.0 | 2.99× faster |
| nanmin | 1,024 elements, finite/NaN | 1,850.5 | 617.5 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.5 | 700.0 | 3.00× faster |
| fliplr | 3 elements | 287.5 | 95.5 | 3.01× faster |
| int64 | scalar 1,024 | 223.5 | 74.0 | 3.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 740.0 | 3.03× faster |
| fliplr | 1,024 elements | 288.0 | 95.0 | 3.03× faster |
| trace | 1 × 3 | 736.5 | 242.5 | 3.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.0 | 740.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 14,915.1 | 4,860.1 | 3.07× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,818.7 | 7,067.6 | 3.09× faster |
| int64 | scalar 3 | 227.0 | 73.5 | 3.09× faster |
| Array method: sum | 1,024 elements | 522.1 | 169.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,200.0 | 3.10× faster |
| around | 1,024 elements | 919.0 | 296.5 | 3.10× faster |
| divmod | 3 elements | 567.2 | 182.6 | 3.11× faster |
| flatnonzero | 1,024 elements | 2,682.5 | 861.5 | 3.11× faster |
| random.randint | 1,024 elements | 9,151.1 | 2,937.5 | 3.12× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,050.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,150.0 | 3.13× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,815.1 | 580.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.5 | 2,300.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| Arguments: std correction | 512 × 3, float64 | 14,915.1 | 4,750.0 | 3.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,925.1 | 4,750.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| Output reuse: clip | 8 × 3, float64 | 1,510.0 | 480.0 | 3.15× faster |
| Array protocol: iter | 1,024 int64 elements | 21,989.7 | 6,973.7 | 3.15× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| positive | 1,024 elements | 643.9 | 203.9 | 3.16× faster |
| arcsinh | 3 elements | 475.5 | 150.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| array equal | 3 elements | 874.0 | 275.5 | 3.17× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 635.0 | 200.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 470.0 | 3.19× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,110.0 | 660.0 | 3.20× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,035.1 | 4,700.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| stack | 1,024 elements | 1,866.6 | 581.3 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 4,900.0 | 3.22× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.5 | 650.0 | 3.23× faster |
| Array protocol: iter | 3 int64 elements | 447.9 | 138.6 | 3.23× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 250.0 | 3.24× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| flatnonzero | 3 elements | 745.5 | 229.0 | 3.26× faster |
| broadcast arrays | 1,024 elements | 912.0 | 280.0 | 3.26× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.5 | 2,300.0 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,850.0 | 2,100.0 | 3.26× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,990.0 | 610.0 | 3.26× faster |
| frombuffer.offset | 3 elements | 439.5 | 134.5 | 3.27× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,250.0 | 1,300.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,550.5 | 2,000.0 | 3.28× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,350.0 | 3.28× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,150.0 | 4,600.0 | 3.29× faster |
| broadcast arrays | 3 elements | 912.0 | 276.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| matmul | 3 elements | 466.7 | 140.8 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.5 | 3.33× faster |
| stack | 3 elements | 1,315.9 | 395.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Array method: any | 1,024 elements | 918.5 | 275.5 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.5 | 600.0 | 3.33× faster |
| frombuffer.offset | 1,024 elements | 446.5 | 133.5 | 3.34× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,000.0 | 3.35× faster |
| Array protocol: repr | 1,024 int64 elements | 18,518.2 | 5,522.2 | 3.35× faster |
| random.rand | 3 elements | 448.5 | 133.5 | 3.36× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 610.0 | 3.36× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| linspace: dtype=int64 | 512 samples | 3,980.1 | 1,180.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,230.0 | 660.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| cumprod | 1,024 elements | 4,435.3 | 1,303.6 | 3.40× faster |
| Array method: sum | 3 elements | 365.2 | 107.1 | 3.41× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.0 | 710.0 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| Arguments: index range | 8 × 3, float64 | 1,440.0 | 420.0 | 3.43× faster |
| moveaxis | 16 × 64 | 2,136.0 | 622.5 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,100.0 | 3.48× faster |
| moveaxis | 1 × 3 | 2,154.5 | 618.5 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 550.0 | 3.49× faster |
| identity | 32 × 32 | 1,368.0 | 391.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| diff | 3 elements | 1,382.5 | 395.0 | 3.50× faster |
| round | 1,024 elements | 893.6 | 255.3 | 3.50× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 610.0 | 3.51× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| matmul | 1,024 elements | 991.8 | 281.3 | 3.53× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.5 | 1,900.0 | 3.53× faster |
| meshgrid | two 32-element vectors | 7,900.1 | 2,233.5 | 3.54× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 240.0 | 3.54× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 510.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,550.5 | 1,000.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| ones like | 1,024 elements | 1,020.5 | 286.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,100.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 500.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D vector addition | indexed row, tuple as right operand | 516.6 | 144.1 | 3.59× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,685.0 | 470.0 | 3.59× faster |
| Output reuse: argmin | 8 × 3, float64 | 825.0 | 230.0 | 3.59× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 220.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| distance | 1,024 elements | 1,790.3 | 496.7 | 3.60× faster |
| vecdot | 3 elements | 415.5 | 114.5 | 3.63× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 460.0 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 536.2 | 146.5 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: searchsorted right | 512 elements | 770.0 | 210.0 | 3.67× faster |
| Output reuse: mean | 512 × 3, float64 | 6,290.1 | 1,705.0 | 3.69× faster |
| dot | 1,024 elements | 793.0 | 214.9 | 3.69× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.2 | 137.6 | 3.69× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 507.6 | 137.3 | 3.70× faster |
| ravel multi index | 3 elements | 632.5 | 171.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| identity | 2 × 2 | 1,102.5 | 297.5 | 3.71× faster |
| take | 3 elements | 644.0 | 173.5 | 3.71× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 280.0 | 3.71× faster |
| integer operator.matmul | 3 elements, int64 | 459.6 | 123.7 | 3.72× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 230.0 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 533.1 | 142.5 | 3.74× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 411.3 | 109.9 | 3.74× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 280.0 | 3.75× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 533.7 | 142.0 | 3.76× faster |
| isposinf | 1,024 elements | 1,421.0 | 378.0 | 3.76× faster |
| ix  | 3 elements | 1,688.7 | 449.1 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.5 | 1,700.0 | 3.77× faster |
| operator.matmul | 1,024 elements | 868.0 | 230.5 | 3.77× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,675.0 | 710.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.7 | 138.4 | 3.77× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 515.6 | 136.7 | 3.77× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.1 | 1,330.0 | 3.78× faster |
| rollaxis | 1 × 3 | 526.5 | 139.0 | 3.79× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,610.0 | 1,480.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 523.7 | 137.8 | 3.80× faster |
| inner | 1,024 elements | 885.5 | 232.5 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,175.0 | 570.0 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,080.0 | 1,330.0 | 3.82× faster |
| ix  | 1,024 elements | 1,799.3 | 471.0 | 3.82× faster |
| hstack | 1,024 elements | 1,356.9 | 355.0 | 3.82× faster |
| rollaxis | 16 × 64 | 532.5 | 139.0 | 3.83× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 1,800.0 | 3.83× faster |
| radians | 1,024 elements | 1,178.7 | 307.2 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 520.9 | 135.5 | 3.84× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 531.6 | 138.2 | 3.85× faster |
| linspace: retstep=True | 512 samples | 3,195.0 | 830.0 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 529.3 | 136.9 | 3.87× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,060.0 | 790.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,755.1 | 1,225.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,745.1 | 1,220.0 | 3.89× faster |
| linspace: dtype=bool | 512 samples | 3,610.1 | 925.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,470.1 | 2,420.0 | 3.91× faster |
| broadcast shapes | 3 elements | 916.5 | 234.0 | 3.92× faster |
| broadcast shapes | 1,024 elements | 925.0 | 236.0 | 3.92× faster |
| 3D vector addition | indexed row, tuple as right operand | 564.1 | 143.7 | 3.93× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 540.0 | 3.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,150.0 | 800.0 | 3.94× faster |
| where | 3 elements | 482.4 | 122.3 | 3.94× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 451.6 | 113.9 | 3.96× faster |
| 3D vector addition | indexed row, tuple as left operand | 552.6 | 139.3 | 3.97× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 439.4 | 110.6 | 3.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 650.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| squared length | 1,024 elements | 823.2 | 204.7 | 4.02× faster |
| unique: return index | 512 elements | 9,400.1 | 2,330.0 | 4.03× faster |
| expand dims | 3 elements | 1,241.5 | 307.5 | 4.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 445.0 | 4.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| expand dims | 1,024 elements | 1,245.5 | 306.5 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as right operand | 449.1 | 110.2 | 4.08× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 543.6 | 133.2 | 4.08× faster |
| deg2rad | 1,024 elements | 1,181.7 | 289.1 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 426.8 | 104.2 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.0 | 300.0 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 443.6 | 108.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 561.3 | 136.3 | 4.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 1,600.0 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,905.3 | 6,985.1 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 441.6 | 106.7 | 4.14× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 436.7 | 105.1 | 4.16× faster |
| Arguments: searchsorted right | 8 elements | 790.0 | 190.0 | 4.16× faster |
| Output reuse: amax | 512 × 3, float64 | 8,930.0 | 2,145.0 | 4.16× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.1 | 680.0 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 443.0 | 105.7 | 4.19× faster |
| 3D vector subtraction | existing row, tuple as right operand | 466.7 | 111.1 | 4.20× faster |
| Array method: all | 3 elements | 646.4 | 153.6 | 4.21× faster |
| broadcast to | 3 elements | 1,621.5 | 384.5 | 4.22× faster |
| Arguments: var correction | 512 × 3, float64 | 14,320.1 | 3,395.1 | 4.22× faster |
| 2D vector addition | existing row, tuple as left operand | 449.7 | 106.6 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| integer true divide | 3 elements, int64 | 524.3 | 124.1 | 4.22× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 300.0 | 4.23× faster |
| 2D vector subtraction | existing row, tuple as left operand | 450.1 | 106.3 | 4.23× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 340.0 | 4.24× faster |
| 3D vector addition | existing row, tuple as right operand | 446.2 | 105.3 | 4.24× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,055.2 | 4,020.0 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,380.2 | 6,910.0 | 4.25× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 340.0 | 4.26× faster |
| full like | 3 elements | 608.0 | 141.5 | 4.30× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,460.2 | 3,355.0 | 4.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=bool | 8 elements | 780.1 | 180.0 | 4.33× faster |
| full | 3 elements | 492.5 | 113.5 | 4.34× faster |
| Output reuse: var | 512 × 3, float64 | 15,045.1 | 3,460.0 | 4.35× faster |
| operator.matmul | 3 elements | 429.0 | 98.5 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as left operand | 467.7 | 107.3 | 4.36× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,990.0 | 915.0 | 4.36× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,065.0 | 1,620.1 | 4.36× faster |
| cumsum | 1,024 elements | 4,439.0 | 1,014.0 | 4.38× faster |
| 2D vector cross product | pre-existing rows | 332.8 | 76.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 473.2 | 107.8 | 4.39× faster |
| broadcast to | 1,024 elements | 1,675.5 | 380.5 | 4.40× faster |
| 3D vector addition | existing row, tuple as left operand | 472.3 | 107.0 | 4.41× faster |
| integer divide | 3 elements, int64 | 544.9 | 123.4 | 4.42× faster |
| repeat | 3 elements | 630.0 | 141.5 | 4.45× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,115.1 | 3,380.1 | 4.47× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 515.0 | 4.52× faster |
| Output reuse: prod | 512 × 3, float64 | 4,525.1 | 1,000.0 | 4.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 620.0 | 4.56× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,335.1 | 730.0 | 4.57× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,320.2 | 5,755.0 | 4.57× faster |
| meshgrid | two 3-element vectors | 7,329.1 | 1,599.0 | 4.58× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,200.1 | 915.0 | 4.59× faster |
| 3D vector dot product | pre-existing rows | 354.4 | 77.2 | 4.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,105.2 | 5,900.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| linspace: endpoint=False | 512 samples | 2,830.0 | 615.0 | 4.60× faster |
| integer operator.true divide | 3 elements, int64 | 565.1 | 122.5 | 4.61× faster |
| zeros like: dtype=int | 8 elements | 785.0 | 170.0 | 4.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.1 | 500.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,400.0 | 4.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,400.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| 2D vector dot product | pre-existing rows | 353.9 | 76.5 | 4.63× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| std | 1,024 elements | 6,010.6 | 1,288.5 | 4.66× faster |
| zeros like: dtype=bool | 512 elements | 840.0 | 180.0 | 4.67× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 360.0 | 4.67× faster |
| interp | 3 elements | 545.0 | 116.5 | 4.68× faster |
| interp.unordered | 3 elements | 552.5 | 118.0 | 4.68× faster |
| Output reuse: logical xor | 8 × 3, float64 | 990.0 | 210.0 | 4.71× faster |
| inner | 3 elements | 446.0 | 94.5 | 4.72× faster |
| zeros like: dtype=float | 8 elements | 810.0 | 170.0 | 4.76× faster |
| Array method: mean | 1,024 elements | 1,615.0 | 337.0 | 4.79× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 305.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,610.0 | 950.0 | 4.85× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| dot | 3 elements | 356.9 | 73.1 | 4.88× faster |
| argwhere | 1,024 elements | 3,801.8 | 776.5 | 4.90× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 200.0 | 4.90× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.1 | 960.0 | 4.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,640.3 | 5,810.0 | 4.93× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 310.0 | 4.94× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,990.0 | 1,010.0 | 4.94× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,485.2 | 5,530.0 | 4.97× faster |
| degrees | 1,024 elements | 1,207.4 | 242.7 | 4.97× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,005.0 | 200.0 | 5.02× faster |
| array | 1,024 elements | 19,475.2 | 3,873.6 | 5.03× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.1 | 170.0 | 5.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,835.2 | 5,500.0 | 5.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,805.3 | 5,490.0 | 5.06× faster |
| rad2deg | 1,024 elements | 1,247.7 | 244.6 | 5.10× faster |
| Array protocol: contains | 1,024 int64 elements | 1,197.4 | 234.2 | 5.11× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,790.3 | 5,030.0 | 5.13× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,745.0 | 920.1 | 5.16× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 190.0 | 5.16× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,900.3 | 5,010.1 | 5.17× faster |
| determinant | 32 × 32 | 6,568.0 | 1,252.9 | 5.24× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,330.2 | 5,000.0 | 5.27× faster |
| linalg.det | 32 × 32 | 6,232.9 | 1,175.5 | 5.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,500.2 | 4,995.0 | 5.31× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 190.0 | 5.32× faster |
| squared length | 3 elements | 388.6 | 73.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.1 | 230.0 | 5.44× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 600.0 | 5.47× faster |
| cross | 1,024 × 3 | 17,049.2 | 3,116.6 | 5.47× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,970.1 | 540.0 | 5.50× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,990.1 | 360.0 | 5.53× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 490.0 | 5.55× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,500.0 | 1,710.0 | 5.56× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,470.1 | 2,420.0 | 5.57× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,740.1 | 310.0 | 5.61× faster |
| diagflat | 32 elements | 2,646.5 | 469.5 | 5.64× faster |
| 3D vector squared length | pre-existing rows | 394.4 | 69.8 | 5.65× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 310.0 | 5.71× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,695.1 | 470.0 | 5.73× faster |
| Arguments: unique options | 512 elements | 16,580.2 | 2,885.0 | 5.75× faster |
| 2D vector squared length | pre-existing rows | 393.1 | 68.3 | 5.76× faster |
| Output reuse: amin | 512 × 3, float64 | 8,940.1 | 1,550.0 | 5.77× faster |
| Array method: mean | 3 elements | 1,510.0 | 260.0 | 5.81× faster |
| ravel multi index | 1,024 elements | 3,732.5 | 642.0 | 5.81× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 250.0 | 5.84× faster |
| isclose | 1,024 elements | 10,379.6 | 1,769.5 | 5.87× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,335.1 | 1,250.0 | 5.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,355.0 | 230.0 | 5.89× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,360.1 | 1,740.0 | 5.95× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.1 | 1,690.0 | 5.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,100.1 | 1,690.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| hstack | 3 elements | 895.3 | 148.8 | 6.02× faster |
| nansum | 1,024 elements, finite/NaN | 4,395.0 | 725.0 | 6.06× faster |
| ones | 3 elements | 538.1 | 88.4 | 6.09× faster |
| Output reuse: all | 8 × 3, float64 | 1,370.0 | 220.0 | 6.23× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 430.0 | 6.28× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,670.1 | 265.0 | 6.30× faster |
| Output reuse: any | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,900.0 | 300.0 | 6.33× faster |
| Output reuse: amin | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| unique: return index, return counts, return inverse | 512 elements | 19,385.2 | 3,040.0 | 6.38× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| around | 3 elements | 781.0 | 122.0 | 6.40× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,250.0 | 195.0 | 6.41× faster |
| zeros like | 1,024 elements | 925.6 | 144.3 | 6.41× faster |
| argmax | 3 elements | 858.5 | 133.5 | 6.43× faster |
| linspace | 1,024 elements | 3,297.7 | 512.1 | 6.44× faster |
| random.uniform | 3 elements | 1,187.5 | 184.0 | 6.45× faster |
| outer | 3 elements | 1,105.5 | 171.0 | 6.46× faster |
| ones like | 3 elements | 797.5 | 123.0 | 6.48× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,190.1 | 800.0 | 6.49× faster |
| allclose | 1,024 elements | 12,323.6 | 1,897.0 | 6.50× faster |
| argsort | 3 elements, non-monotonic | 911.5 | 139.0 | 6.56× faster |
| sum | 1,024 elements | 1,123.0 | 170.4 | 6.59× faster |
| diagflat | 3 elements | 2,320.5 | 351.5 | 6.60× faster |
| searchsorted | 3 elements | 642.5 | 96.0 | 6.69× faster |
| isneginf | 3 elements | 840.5 | 122.0 | 6.89× faster |
| unique: return index | 8 elements | 2,765.0 | 400.0 | 6.91× faster |
| tile | 1,024 elements | 2,273.0 | 327.5 | 6.94× faster |
| fabs | 1,024 elements | 2,122.0 | 304.5 | 6.97× faster |
| argmin | 3 elements | 933.0 | 133.5 | 6.99× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 1,700.0 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| linspace: dtype=float64 | 8 samples | 2,870.1 | 400.0 | 7.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| any | 3 elements | 1,222.5 | 168.5 | 7.26× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,075.1 | 420.0 | 7.32× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,310.1 | 1,680.0 | 7.33× faster |
| linspace: dtype=int64 | 8 samples | 3,455.0 | 470.0 | 7.35× faster |
| cumsum | 3 elements | 1,011.0 | 137.5 | 7.35× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,850.0 | 250.0 | 7.40× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 1,600.0 | 7.44× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 250.0 | 7.48× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.0 | 140.1 | 7.57× faster |
| linspace: dtype=bool | 8 samples | 3,110.0 | 410.0 | 7.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| indices | 2 × 2 | 1,667.0 | 218.0 | 7.65× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| prod | 3 elements | 978.0 | 127.5 | 7.67× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,000.0 | 7.70× faster |
| linspace: endpoint=False | 8 samples | 2,480.0 | 320.0 | 7.75× faster |
| round | 3 elements | 741.9 | 95.7 | 7.75× faster |
| interp.unordered | 1,024 elements | 41,812.8 | 5,390.0 | 7.76× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 340.0 | 7.85× faster |
| any | 1,024 elements | 1,359.0 | 172.5 | 7.88× faster |
| ptp | 3 elements | 1,439.5 | 180.0 | 8.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| amax | 3 elements | 904.9 | 113.0 | 8.01× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,445.1 | 180.0 | 8.03× faster |
| zeros like | 3 elements | 718.8 | 89.0 | 8.08× faster |
| 2D vector squared distance | pre-existing rows | 613.0 | 75.0 | 8.17× faster |
| isposinf | 3 elements | 1,037.5 | 124.5 | 8.33× faster |
| mean | 1,024 elements | 1,870.0 | 222.5 | 8.40× faster |
| 3D vector squared distance | pre-existing rows | 614.0 | 73.0 | 8.41× faster |
| interp.periodic | 3 elements | 5,693.5 | 676.0 | 8.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.5 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,850.5 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 270.0 | 8.63× faster |
| Arguments: interp period | 8 elements | 6,135.0 | 710.0 | 8.64× faster |
| squared distance | 3 elements | 624.3 | 72.1 | 8.66× faster |
| cumprod | 3 elements | 943.9 | 108.2 | 8.72× faster |
| amin | 3 elements | 925.5 | 104.7 | 8.84× faster |
| sum | 3 elements | 952.0 | 106.9 | 8.91× faster |
| roll | 1,024 elements | 4,792.0 | 532.5 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,200.5 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,201.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,350.0 | 800.0 | 9.19× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,930.0 | 210.0 | 9.19× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,930.0 | 210.0 | 9.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 800.0 | 9.25× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,320.0 | 250.0 | 9.28× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 250.0 | 9.36× faster |
| clip | 3 elements | 1,313.9 | 140.2 | 9.37× faster |
| linalg.norm | 3 elements | 750.7 | 79.6 | 9.43× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,660.0 | 170.0 | 9.76× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 650.0 | 9.85× faster |
| 2D vector length (norm) | pre-existing rows | 804.5 | 81.7 | 9.85× faster |
| 3D vector length (norm) | pre-existing rows | 791.6 | 79.9 | 9.91× faster |
| Output reuse: any | 512 × 3, float64 | 5,135.0 | 510.0 | 10.07× faster |
| 2D vector distance | pre-existing rows | 1,040.1 | 103.2 | 10.08× faster |
| 3D vector distance | pre-existing rows | 1,046.9 | 103.2 | 10.14× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| distance | 3 elements | 1,046.6 | 102.8 | 10.18× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.5 | 600.0 | 10.58× faster |
| mean | 3 elements | 1,680.5 | 158.5 | 10.60× faster |
| all | 3 elements | 1,180.9 | 109.8 | 10.76× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,757.2 | 1,834.0 | 10.77× faster |
| random.randint | 3 elements | 2,765.5 | 254.5 | 10.87× faster |
| nansum | 3 elements, finite/NaN | 2,415.0 | 221.0 | 10.93× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 180.1 | 11.05× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,515.1 | 770.0 | 11.06× faster |
| Output reuse: all | 512 × 3, float64 | 5,290.1 | 470.0 | 11.26× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,812.7 | 1,667.0 | 11.29× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 600.0 | 11.58× faster |
| determinant | 3 × 3 | 1,473.7 | 123.2 | 11.96× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,920.0 | 240.0 | 12.17× faster |
| unique: axis=0, return counts | 512 × 2 | 135,851.4 | 11,050.1 | 12.29× faster |
| linalg.det | 3 × 3 | 1,479.7 | 117.0 | 12.65× faster |
| 3D vector normalization | pre-existing rows | 1,187.4 | 92.3 | 12.86× faster |
| Output reuse: var | 8 × 3, float64 | 5,540.0 | 430.0 | 12.88× faster |
| Output reuse: std | 8 × 3, float64 | 5,830.1 | 450.0 | 12.96× faster |
| normalize | 3 elements | 1,195.9 | 92.1 | 12.98× faster |
| 2D vector normalization | pre-existing rows | 1,182.6 | 90.0 | 13.14× faster |
| linspace | 3 elements | 2,470.7 | 185.9 | 13.29× faster |
| roll | 3 elements | 4,347.5 | 325.5 | 13.36× faster |
| argwhere | 3 elements | 1,541.8 | 113.3 | 13.61× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,196.6 | 11,350.1 | 13.85× faster |
| unique: axis=0, return index | 512 × 2 | 148,341.5 | 10,670.1 | 13.90× faster |
| tile | 3 elements | 2,007.5 | 142.0 | 14.14× faster |
| Arguments: unique equal nan | 8 elements | 4,980.0 | 350.0 | 14.23× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,885.1 | 540.0 | 14.60× faster |
| nanmax | 3 elements, finite/NaN | 1,704.5 | 111.5 | 15.29× faster |
| Array protocol: contains | 3 int64 elements | 1,048.3 | 68.0 | 15.42× faster |
| unique: return counts | 8 elements | 5,720.0 | 370.0 | 15.46× faster |
| nanmin | 3 elements, finite/NaN | 1,796.0 | 115.5 | 15.55× faster |
| Arguments: var correction | 8 × 3, float64 | 5,370.0 | 330.0 | 16.27× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,730.1 | 340.0 | 16.85× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,590.0 | 330.0 | 16.94× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,995.1 | 350.0 | 17.13× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,330.0 | 310.0 | 17.19× faster |
| Arguments: unique options | 8 elements | 9,450.0 | 540.0 | 17.50× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,416.6 | 11,420.1 | 17.72× faster |
| unique: return index, return counts, return inverse | 8 elements | 10,630.1 | 590.0 | 18.02× faster |
| Arguments: std correction | 8 × 3, float64 | 5,970.1 | 330.0 | 18.09× faster |
| std | 3 elements | 5,163.5 | 217.0 | 23.79× faster |
| unique | 3 elements | 5,100.0 | 198.9 | 25.64× faster |
| isclose | 3 elements | 8,434.1 | 271.0 | 31.12× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,660.1 | 610.0 | 33.87× faster |
| unique: axis=0, return index | 8 × 2 | 17,825.1 | 515.0 | 34.61× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,240.2 | 650.0 | 35.75× faster |
| unique: axis=0, return counts | 8 × 2 | 18,070.2 | 480.0 | 37.65× faster |
| allclose | 3 elements | 9,565.6 | 153.0 | 62.52× faster |
| 3D vector cross product | pre-existing rows | 10,877.1 | 96.2 | 113.07× faster |
| cross | 3 elements | 10,963.1 | 96.4 | 113.73× faster |
| Array protocol: repr | 3 int64 elements | 13,604.6 | 109.9 | 123.79× faster |
| coplanar | 4 points | 13,696.1 | 50.5 | 271.21× faster |
| coplanar | 1,024 points | 698,719.7 | 979.0 | 713.71× faster |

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
