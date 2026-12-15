# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 16:55 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1962/1997**
Median nvarray vs NumPy: **2.12× faster** · Average nvarray vs NumPy: **3.57× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 418.0 | 795.5 | 1.90× slower |
| Array method: min **NumPy wins** | 1,024 elements | 454.0 | 847.0 | 1.87× slower |
| fmax **NumPy wins** | 1,024 elements | 449.5 | 828.5 | 1.84× slower |
| Array method: max **NumPy wins** | 1,024 elements | 463.2 | 852.8 | 1.84× slower |
| fmin **NumPy wins** | 1,024 elements | 456.0 | 829.5 | 1.82× slower |
| maximum **NumPy wins** | 1,024 elements | 435.7 | 638.2 | 1.46× slower |
| minimum **NumPy wins** | 1,024 elements | 460.7 | 664.1 | 1.44× slower |
| true divide **NumPy wins** | 1,024 elements | 454.3 | 648.9 | 1.43× slower |
| divide **NumPy wins** | 1,024 elements | 485.6 | 682.9 | 1.41× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,380.3 | 1,934.7 | 1.40× slower |
| ptp **NumPy wins** | 1,024 elements | 1,597.0 | 2,108.0 | 1.32× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 840.0 | 1,080.0 | 1.29× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 830.0 | 1,020.0 | 1.23× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 920.0 | 1,130.0 | 1.23× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,238.4 | 1,506.5 | 1.22× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 900.0 | 1,080.0 | 1.20× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 790.0 | 890.0 | 1.13× slower |
| arctan **NumPy wins** | 1,024 elements | 3,444.0 | 3,664.5 | 1.06× slower |
| asarray **NumPy wins** | 3 elements | 69.5 | 73.0 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 71.0 | 73.5 | 1.04× slower |
| Array method: tolist **NumPy wins** | 3 elements | 127.5 | 131.8 | 1.03× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 7,320.0 | 7,540.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 70.5 | 72.5 | 1.03× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 6,420.0 | 6,600.0 | 1.03× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 5,510.0 | 5,630.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 71.0 | 72.0 | 1.01× slower |
| log10 **NumPy wins** | 1,024 elements | 5,284.5 | 5,337.5 | 1.01× slower |
| 2D sin finite-domain **NumPy wins** | 48 × 64, float64, reversed | 11,900.0 | 12,000.0 | 1.01× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,850.0 | 5,875.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 53.6 | 1.00× slower |
| Output reuse: tan **NumPy wins** | 512 × 3, float64 | 5,810.0 | 5,820.0 | 1.00× slower |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 11,900.0 | same speed |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 800.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 12,100.0 | 1.01× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 12,000.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,500.0 | 1.01× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 1,000.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,200.0 | 19,000.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 9,300.0 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 9,350.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 10,100.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 11,500.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,085.0 | 10,890.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 16,100.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.0 | 7,820.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,700.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,800.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,700.0 | 1.02× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 14,500.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,392.6 | 8,221.0 | 1.02× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 6,380.0 | 1.02× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 5,990.0 | 1.03× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 15,900.0 | 1.03× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 11,900.0 | 1.03× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,000.0 | 11,700.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,300.0 | 1.03× faster |
| sinh | 1,024 elements | 6,432.0 | 6,257.5 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 8,900.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 209.8 | 203.6 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,750.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 13,100.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,240.0 | 5,070.0 | 1.03× faster |
| log1p | 1,024 elements | 5,029.5 | 4,864.0 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,914.0 | 69,407.0 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,050.0 | 10,660.0 | 1.04× faster |
| Array protocol: len | 3 int64 elements | 56.3 | 54.3 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,249.0 | 15,627.0 | 1.04× faster |
| cos | 1,024 elements | 4,211.5 | 4,048.4 | 1.04× faster |
| arccos | 1,024 elements | 4,279.2 | 4,108.4 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 12,000.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,750.0 | 13,200.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,300.0 | 1.04× faster |
| Output reuse: square | 512 × 3, float64 | 460.0 | 440.0 | 1.05× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,550.0 | 1.05× faster |
| arcsinh | 1,024 elements | 7,019.0 | 6,684.0 | 1.05× faster |
| expm1 | 1,024 elements | 3,869.0 | 3,682.5 | 1.05× faster |
| arcsin | 1,024 elements | 4,083.5 | 3,872.5 | 1.05× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,650.0 | 1.06× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,038.5 | 67,150.0 | 1.06× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 8,500.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,502.0 | 81,433.5 | 1.06× faster |
| sin | 1,024 elements | 3,982.0 | 3,740.9 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 9,100.0 | 1.07× faster |
| tan | 1,024 elements | 4,383.0 | 4,109.6 | 1.07× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 19,000.0 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,900.0 | 1.07× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 400.0 | 1.07× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,960.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,500.0 | 1.08× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,400.0 | 1.09× faster |
| sin out | 512 elements | 2,360.0 | 2,170.0 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 8,900.0 | 1.09× faster |
| Array method: transpose | 3 elements | 181.0 | 165.0 | 1.10× faster |
| pow | 1,024 elements | 6,870.6 | 6,255.8 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| random.uniform | 1,024 elements | 4,763.0 | 4,323.5 | 1.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,185.0 | 11,950.0 | 1.10× faster |
| bincount | 1,024 elements | 1,264.0 | 1,141.0 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,390.0 | 6,670.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| sign | 1,024 elements | 702.1 | 631.0 | 1.11× faster |
| sqrt | 1,024 elements | 612.6 | 550.1 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 8,800.0 | 1.11× faster |
| Output reuse: trunc | 512 × 3, float64 | 490.0 | 440.0 | 1.11× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,360.0 | 11,970.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 290.9 | 257.1 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 218.0 | 192.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,500.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 4,620.0 | 1.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,105.0 | 11,465.0 | 1.14× faster |
| Output reuse: abs | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| Output reuse: isnan | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 730.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,550.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,200.0 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,200.0 | 1.16× faster |
| power | 1,024 elements | 6,796.3 | 5,860.7 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Arguments: fromiter count | 512 Python integers | 6,960.0 | 5,990.0 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 1,000.0 | 860.0 | 1.16× faster |
| Array method: tobytes | 3 elements | 101.4 | 87.2 | 1.16× faster |
| Array method: transpose | 1,024 elements | 183.0 | 157.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| Output reuse: ceil | 512 × 3, float64 | 490.0 | 420.0 | 1.17× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 420.0 | 1.17× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 720.0 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 8,680.0 | 1.17× faster |
| logical and | 1,024 elements | 752.9 | 644.3 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,700.0 | 8,300.0 | 1.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 4,460.0 | 1.18× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,170.5 | 50,591.5 | 1.19× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 420.0 | 1.19× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 385.0 | 1.19× faster |
| interp | 1,024 elements | 3,326.5 | 2,769.5 | 1.20× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 1,070.0 | 1.21× faster |
| fromiter | 1,024 elements | 13,417.5 | 11,108.5 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 144.0 | 119.0 | 1.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 225.2 | 185.8 | 1.21× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 850.0 | 700.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,800.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,100.0 | 1.22× faster |
| sqrt out | 512 elements | 500.0 | 410.0 | 1.22× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 360.0 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,550.0 | 1.23× faster |
| log2 | 1,024 elements | 3,620.5 | 2,947.5 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,658.5 | 1,349.5 | 1.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,600.0 | 1.23× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,050.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 330.0 | 1.24× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,250.0 | 1.24× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,250.0 | 9,000.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: reshape | 1,024 elements | 166.8 | 133.2 | 1.25× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,040.0 | 830.0 | 1.25× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 750.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 2,500.0 | 1.26× faster |
| concatenate | 3 elements | 399.5 | 317.0 | 1.26× faster |
| log | 1,024 elements | 3,646.5 | 2,892.0 | 1.26× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 8,800.0 | 1.26× faster |
| amin | 1,024 elements | 1,065.8 | 841.3 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,950.0 | 3,900.0 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,064.9 | 21,280.0 | 1.27× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,200.0 | 1.27× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,300.0 | 1.27× faster |
| right shift | 1,024 elements | 550.2 | 431.7 | 1.27× faster |
| Output reuse: expm1 | 8 × 3, float64 | 370.0 | 290.0 | 1.28× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 290.0 | 1.28× faster |
| amax | 1,024 elements | 1,037.0 | 811.3 | 1.28× faster |
| random.rand | 1,024 elements | 3,744.5 | 2,927.5 | 1.28× faster |
| operator.right shift | 1,024 elements | 595.2 | 465.0 | 1.28× faster |
| zeros | 1,024 elements | 209.2 | 163.2 | 1.28× faster |
| Output reuse: exp | 512 × 3, float64 | 4,600.0 | 3,580.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: round | 512 × 3, float64 | 940.0 | 730.0 | 1.29× faster |
| squeeze | 1 × 3 | 228.0 | 176.5 | 1.29× faster |
| Array method: ravel | 1,024 elements | 113.5 | 87.4 | 1.30× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,435.0 | 20,355.0 | 1.30× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 300.0 | 1.30× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,300.0 | 1.30× faster |
| floor | 1,024 elements | 374.1 | 287.1 | 1.30× faster |
| square | 1,024 elements | 388.5 | 298.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| Array method: ravel | 3 elements | 114.3 | 87.5 | 1.31× faster |
| trunc | 1,024 elements | 394.5 | 302.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,405.0 | 20,185.0 | 1.31× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 785.0 | 1.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 800.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,300.0 | 2,500.0 | 1.32× faster |
| unique | 1,024 elements | 8,261.7 | 6,254.9 | 1.32× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,300.0 | 4,000.0 | 1.32× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,175.0 | 20,400.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,352.9 | 1,015.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| in-place power | 1,024 elements | 1,000.0 | 750.0 | 1.33× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 270.0 | 1.33× faster |
| negative | 1,024 elements | 376.1 | 281.8 | 1.33× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,045.0 | 20,235.0 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,505.0 | 21,320.0 | 1.34× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,435.0 | 5,560.0 | 1.34× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,210.0 | 1,650.0 | 1.34× faster |
| rint | 1,024 elements | 380.5 | 284.0 | 1.34× faster |
| add | 1,024 elements | 431.3 | 321.8 | 1.34× faster |
| multiply | 1,024 elements | 432.8 | 322.8 | 1.34× faster |
| arange | 1,024 elements | 623.1 | 464.5 | 1.34× faster |
| ceil | 1,024 elements | 373.0 | 276.9 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,150.0 | 850.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,500.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,960.0 | 21,290.0 | 1.36× faster |
| Output reuse: radians | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,860.0 | 2,830.0 | 1.36× faster |
| subtract | 1,024 elements | 438.7 | 321.4 | 1.36× faster |
| divmod | 1,024 elements | 5,195.9 | 3,805.1 | 1.37× faster |
| Output reuse: invert | 512 × 3, int64 | 575.0 | 420.0 | 1.37× faster |
| Output reuse: degrees | 8 × 3, float64 | 315.0 | 230.0 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,150.0 | 21,275.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| isfinite | 1,024 elements | 361.0 | 262.0 | 1.38× faster |
| hypot | 1,024 elements | 4,471.9 | 3,245.5 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| nvarray | 3 elements | 139.8 | 101.2 | 1.38× faster |
| exp | 1,024 elements | 3,198.5 | 2,314.0 | 1.38× faster |
| empty | 1,024 elements | 162.0 | 117.2 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,345.0 | 970.0 | 1.39× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 280.0 | 1.39× faster |
| Output reuse: clip | 512 × 3, float64 | 1,910.0 | 1,370.0 | 1.39× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,800.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| Output reuse: log2 | 8 × 3, float64 | 365.0 | 260.0 | 1.40× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 270.0 | 1.41× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| concatenate | 1,024 elements | 738.0 | 523.5 | 1.41× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,100.0 | 780.0 | 1.41× faster |
| flip | 1,024 elements | 347.0 | 246.0 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,850.0 | 8,400.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 290.0 | 1.41× faster |
| isnan | 1,024 elements | 372.0 | 263.0 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 7,700.0 | 1.42× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 2,020.0 | 1.42× faster |
| atleast 1d | 3 elements | 204.0 | 144.0 | 1.42× faster |
| isinf | 1,024 elements | 370.5 | 261.0 | 1.42× faster |
| count nonzero | 1,024 elements | 514.0 | 362.0 | 1.42× faster |
| flip | 3 elements | 352.0 | 246.5 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 420.0 | 1.43× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 560.0 | 1.43× faster |
| argmax | 1,024 elements | 1,042.0 | 729.0 | 1.43× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,260.0 | 880.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| integer negative | 1,024 elements, int64 | 381.6 | 265.4 | 1.44× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| Output reuse: add | 512 × 3, float64 | 650.0 | 450.0 | 1.44× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 450.0 | 1.44× faster |
| absolute | 1,024 elements | 380.7 | 262.7 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| atleast 1d | 1,024 elements | 209.0 | 144.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,145.0 | 4,920.0 | 1.45× faster |
| var | 3 elements | 4,851.0 | 3,335.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,195.4 | 819.5 | 1.46× faster |
| random.seed | seed value | 1,461.5 | 1,001.5 | 1.46× faster |
| abs | 1,024 elements | 383.9 | 262.8 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,250.0 | 7,700.0 | 1.46× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 450.0 | 1.47× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 785.0 | 535.0 | 1.47× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,200.0 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,800.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 760.0 | 1.47× faster |
| logical xor | 1,024 elements | 909.6 | 616.3 | 1.48× faster |
| empty | 3 elements | 130.8 | 88.6 | 1.48× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| Output reuse: exp | 8 × 3, float64 | 355.0 | 240.0 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 845.0 | 570.0 | 1.48× faster |
| var | 1,024 elements | 5,528.0 | 3,728.5 | 1.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,810.0 | 1.49× faster |
| integer operator.negative | 1,024 elements, int64 | 395.7 | 266.1 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,650.0 | 8,500.0 | 1.49× faster |
| integer less | 1,024 elements, int64 | 401.6 | 269.8 | 1.49× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 490.0 | 1.49× faster |
| zeros | 3 elements | 134.3 | 90.0 | 1.49× faster |
| nvarray | 1,024 elements | 219.3 | 146.8 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,335.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 1,913.2 | 1,276.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| where(condition): 1d | 8 elements | 330.0 | 220.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,050.0 | 700.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| fromiter | 3 elements | 413.0 | 275.0 | 1.50× faster |
| array | 3 elements | 217.3 | 144.6 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,898.0 | 1,260.3 | 1.51× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 265.0 | 1.51× faster |
| float64 | scalar 3 | 124.0 | 82.0 | 1.51× faster |
| logical not | 1,024 elements | 680.7 | 448.8 | 1.52× faster |
| indices | 32 × 32 | 2,342.5 | 1,541.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,855.0 | 3,850.0 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 480.0 | 1.52× faster |
| Array method: reshape | 3 elements | 174.8 | 114.9 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,300.0 | 1.52× faster |
| float64 | scalar 1,024 | 123.5 | 81.0 | 1.52× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 840.0 | 550.0 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,960.0 | 1,280.0 | 1.53× faster |
| Arguments: astype dtype | 512 × 3, float64 | 605.0 | 395.0 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,725.6 | 1,126.4 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,870.0 | 3,830.0 | 1.53× faster |
| operator.floordiv | 1,024 elements | 1,278.9 | 831.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,400.0 | 1.54× faster |
| round.decimals | 1,024 elements | 2,291.5 | 1,485.0 | 1.54× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,824.1 | 1,828.9 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| frombuffer.writable | 1,024 elements | 195.5 | 126.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 2,100.0 | 1.55× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 510.0 | 1.55× faster |
| frombuffer.writable | 3 elements | 196.0 | 126.5 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| integer remainder | 1,024 elements, int64 | 1,707.6 | 1,101.3 | 1.55× faster |
| integer greater equal | 1,024 elements, int64 | 422.8 | 272.5 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| iterable | 3 elements | 112.5 | 72.5 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 8,100.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| power | 3 elements | 256.5 | 164.8 | 1.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,230.0 | 790.0 | 1.56× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 610.0 | 1.56× faster |
| less | 1,024 elements | 403.8 | 258.8 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,600.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,050.0 | 1.56× faster |
| greater equal | 1,024 elements | 408.4 | 261.5 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,650.0 | 6,800.0 | 1.57× faster |
| remainder | 1,024 elements | 4,860.4 | 3,098.2 | 1.57× faster |
| Array method: astype | 1,024 elements | 456.6 | 291.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,000.0 | 6,350.0 | 1.57× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 260.0 | 1.58× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 450.0 | 1.58× faster |
| remainder | 3 elements | 249.1 | 157.8 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 500.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 8,100.0 | 1.58× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,400.0 | 1.58× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,400.0 | 1.58× faster |
| multiply | 3 elements | 245.1 | 154.7 | 1.58× faster |
| vecdot | 1,024 elements | 847.5 | 534.5 | 1.59× faster |
| pow | 3 elements | 262.4 | 165.4 | 1.59× faster |
| greater | 1,024 elements | 430.9 | 271.6 | 1.59× faster |
| integer operator.greater equal | 1,024 elements, int64 | 434.2 | 273.6 | 1.59× faster |
| mod | 3 elements | 250.5 | 157.7 | 1.59× faster |
| diagonal | 32 × 32 | 527.0 | 331.5 | 1.59× faster |
| deg2rad | 3 elements | 215.6 | 135.5 | 1.59× faster |
| Array method: all | 1,024 elements | 808.5 | 507.7 | 1.59× faster |
| less equal | 1,024 elements | 410.0 | 257.4 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 412.3 | 258.8 | 1.59× faster |
| add | 3 elements | 242.4 | 152.1 | 1.59× faster |
| integer add | 1,024 elements, int64 | 475.1 | 297.7 | 1.60× faster |
| radians | 3 elements | 217.8 | 136.4 | 1.60× faster |
| equal | 1,024 elements | 434.2 | 271.5 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| integer operator.greater | 1,024 elements, int64 | 418.3 | 261.4 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 420.3 | 262.4 | 1.60× faster |
| rad2deg | 3 elements | 228.9 | 142.9 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 422.7 | 263.8 | 1.60× faster |
| integer operator.less equal | 1,024 elements, int64 | 417.6 | 260.5 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,650.0 | 2,900.0 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 2,469.5 | 1,540.1 | 1.60× faster |
| Output reuse: square | 8 × 3, float64 | 305.0 | 190.0 | 1.61× faster |
| iterable | 1,024 elements | 115.0 | 71.5 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 7,200.0 | 1.61× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 310.0 | 1.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 750.0 | 1.61× faster |
| integer absolute | 1,024 elements, int64 | 444.9 | 275.4 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,350.0 | 1.62× faster |
| Array method: copy | 3 elements | 173.3 | 106.7 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 486.6 | 299.2 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 7,800.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 6,500.0 | 1.63× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,738.5 | 1,065.8 | 1.63× faster |
| around.decimals | 1,024 elements | 2,303.5 | 1,412.0 | 1.63× faster |
| left shift | 1,024 elements | 512.0 | 313.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| subtract | 3 elements | 249.9 | 152.6 | 1.64× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 670.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,450.0 | 2,100.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 7,000.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| atleast 2d | 3 elements | 383.5 | 231.0 | 1.66× faster |
| Array method: copy | 1,024 elements | 326.8 | 196.8 | 1.66× faster |
| mod | 1,024 elements | 4,917.2 | 2,960.8 | 1.66× faster |
| integer equal | 1,024 elements, int64 | 427.3 | 256.8 | 1.66× faster |
| bincount | 3 elements | 261.5 | 157.0 | 1.67× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 450.0 | 1.67× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,300.0 | 9,175.0 | 1.67× faster |
| Array method: flatten | 3 elements | 176.7 | 105.9 | 1.67× faster |
| integer not equal | 1,024 elements, int64 | 455.0 | 272.6 | 1.67× faster |
| degrees | 3 elements | 228.0 | 136.4 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,150.0 | 1.67× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,916.5 | 11,295.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,050.0 | 6,000.0 | 1.68× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,900.0 | 7,100.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.5 | 273.2 | 1.69× faster |
| operator.left shift | 1,024 elements | 532.4 | 315.6 | 1.69× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| bitwise invert | 1,024 elements | 450.3 | 266.8 | 1.69× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,950.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| sin out | 8 elements | 330.0 | 195.0 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Array method: flatten | 1,024 elements | 333.4 | 197.0 | 1.69× faster |
| bitwise not | 1,024 elements | 449.7 | 265.4 | 1.69× faster |
| trunc | 3 elements | 239.0 | 141.0 | 1.70× faster |
| prod | 1,024 elements | 2,205.0 | 1,299.0 | 1.70× faster |
| not equal | 1,024 elements | 439.5 | 258.9 | 1.70× faster |
| atleast 2d | 1,024 elements | 391.5 | 230.5 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| integer subtract | 1,024 elements, int64 | 479.1 | 281.4 | 1.70× faster |
| fabs | 3 elements | 234.5 | 137.5 | 1.71× faster |
| Output reuse: abs | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 170.0 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,570.0 | 920.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,050.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,130.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 240.0 | 1.71× faster |
| floor divide | 1,024 elements | 5,078.6 | 2,967.7 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| copysign | 3 elements | 257.5 | 150.0 | 1.72× faster |
| integer operator.add | 1,024 elements, int64 | 488.6 | 284.3 | 1.72× faster |
| bitwise xor | 1,024 elements | 493.1 | 286.9 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| integer operator.invert | 1,024 elements, int64 | 485.4 | 281.6 | 1.72× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 4,000.0 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 490.5 | 283.6 | 1.73× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 2,050.0 | 1.73× faster |
| integer operator.absolute | 1,024 elements, int64 | 469.3 | 270.9 | 1.73× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,750.0 | 4,470.0 | 1.73× faster |
| floor divide | 3 elements | 264.0 | 152.2 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 487.0 | 279.7 | 1.74× faster |
| bitwise and | 1,024 elements | 509.7 | 291.6 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,900.0 | 2,800.0 | 1.75× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 480.0 | 1.75× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 240.0 | 1.75× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 360.0 | 1.75× faster |
| square | 3 elements | 239.0 | 136.5 | 1.75× faster |
| take | 1,024 elements | 1,385.0 | 791.0 | 1.75× faster |
| 3D vector subtraction | pre-existing rows | 265.7 | 151.7 | 1.75× faster |
| bitwise or | 1,024 elements | 497.8 | 283.5 | 1.76× faster |
| 2D vector subtraction | pre-existing rows | 267.6 | 152.3 | 1.76× faster |
| logical xor | 3 elements | 243.8 | 138.5 | 1.76× faster |
| diagonal | 1 × 3 | 524.0 | 297.5 | 1.76× faster |
| integer abs | 1,024 elements, int64 | 462.6 | 262.4 | 1.76× faster |
| integer operator.multiply | 1,024 elements, int64 | 642.3 | 364.3 | 1.76× faster |
| 2D vector addition | pre-existing rows | 265.2 | 150.4 | 1.76× faster |
| array split | 1,024 elements | 4,489.0 | 2,545.0 | 1.76× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,281.5 | 2,426.6 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.6 | 152.2 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.1 | 152.3 | 1.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 650.0 | 1.77× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 650.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| fmax | 3 elements | 264.0 | 149.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Output reuse: vecdot | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| 3D vector addition | pre-existing rows | 265.5 | 149.6 | 1.77× faster |
| invert | 1,024 elements | 471.0 | 265.1 | 1.78× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,330.0 | 4,110.0 | 1.78× faster |
| signbit | 1,024 elements | 332.0 | 186.0 | 1.78× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.0 | 700.0 | 1.79× faster |
| ndim | 3 elements | 161.0 | 90.0 | 1.79× faster |
| Output reuse: positive | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| ndim | 1,024 elements | 160.0 | 89.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Output reuse: greater equal | 512 × 3, float64 | 595.0 | 330.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,150.0 | 2,300.0 | 1.80× faster |
| arctan2 | 3 elements | 256.2 | 141.8 | 1.81× faster |
| integer maximum | 1,024 elements, int64 | 432.2 | 239.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| fmin | 3 elements | 265.5 | 146.5 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: isnan | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 6,000.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| logical or | 1,024 elements | 759.6 | 417.7 | 1.82× faster |
| integer multiply | 1,024 elements, int64 | 652.3 | 358.5 | 1.82× faster |
| argmin | 1,024 elements | 1,066.5 | 586.0 | 1.82× faster |
| sinh | 3 elements | 263.0 | 144.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,200.0 | 3,400.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 6,500.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 7,100.0 | 1.83× faster |
| integer minimum | 1,024 elements, int64 | 436.4 | 238.3 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 6,000.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,000.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 1,320.0 | 1.83× faster |
| unique: return counts | 512 elements | 7,555.0 | 4,120.0 | 1.83× faster |
| arcsinh | 3 elements | 257.0 | 140.0 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,650.0 | 5,800.0 | 1.84× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,666.5 | 10,689.5 | 1.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 3,850.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,300.0 | 7,200.0 | 1.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,950.0 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| split | 1,024 elements | 4,898.5 | 2,650.0 | 1.85× faster |
| operator.xor | 1,024 elements | 532.3 | 287.2 | 1.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,800.0 | 6,900.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| frombuffer | 3 elements | 231.5 | 124.5 | 1.86× faster |
| frombuffer | 1,024 elements | 232.0 | 124.5 | 1.86× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,650.0 | 5,700.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,700.0 | 1.87× faster |
| divide | 3 elements | 237.9 | 127.1 | 1.87× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| minimum | 3 elements | 244.7 | 130.4 | 1.88× faster |
| logical or | 3 elements | 244.9 | 130.2 | 1.88× faster |
| expm1 | 3 elements | 238.0 | 126.5 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| true divide | 3 elements | 236.3 | 125.1 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,750.0 | 1.90× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,900.0 | 1,000.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 1,500.0 | 1.90× faster |
| rint | 3 elements | 232.0 | 122.0 | 1.90× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 970.0 | 510.0 | 1.90× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,600.0 | 1.91× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,150.0 | 2,700.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| integer divide | 1,024 elements, int64 | 1,275.6 | 667.5 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,640.0 | 16,020.0 | 1.91× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,305.0 | 1,205.0 | 1.91× faster |
| arcsin | 3 elements | 243.0 | 127.0 | 1.91× faster |
| empty like | 3 elements | 222.0 | 116.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| log1p | 3 elements | 243.5 | 127.0 | 1.92× faster |
| log10 | 3 elements | 247.0 | 128.5 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| array split | 3 elements | 3,848.0 | 2,000.5 | 1.92× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,850.0 | 2,000.0 | 1.93× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 377.5 | 196.0 | 1.93× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,149.5 | 6,300.0 | 1.93× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 2,100.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 2,800.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 1,493.4 | 773.8 | 1.93× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 145.0 | 1.93× faster |
| arctan | 3 elements | 240.5 | 124.5 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| integer divmod | 3 elements, int64 | 558.7 | 288.7 | 1.94× faster |
| hypot | 3 elements | 245.6 | 126.9 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 155.0 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,266.2 | 654.1 | 1.94× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,496.8 | 771.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| bitwise or | 3 elements | 240.2 | 123.5 | 1.94× faster |
| operator.divmod | 3 elements | 593.8 | 305.2 | 1.95× faster |
| Output reuse: floor divide | 8 × 3, float64 | 545.0 | 280.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,000.0 | 1.95× faster |
| integer operator.power | 1,024 elements, int64 | 1,510.5 | 774.5 | 1.95× faster |
| interp.periodic | 1,024 elements | 25,682.0 | 13,134.5 | 1.96× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,303.1 | 665.0 | 1.96× faster |
| copy | 1,024 elements | 472.5 | 241.0 | 1.96× faster |
| log2 | 3 elements | 242.5 | 123.5 | 1.96× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 300.0 | 1.97× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 6,050.0 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 610.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 670.0 | 340.0 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,216.7 | 617.3 | 1.97× faster |
| arange | 3 elements | 284.8 | 144.3 | 1.97× faster |
| Array protocol: pickle | 3 int64 elements | 3,894.6 | 1,972.9 | 1.97× faster |
| Array method: astype | 3 elements | 223.5 | 113.2 | 1.97× faster |
| signbit | 3 elements | 233.5 | 118.0 | 1.98× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,145.0 | 15,210.0 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,500.0 | 5,800.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,900.0 | 6,000.0 | 1.98× faster |
| exp | 3 elements | 241.0 | 121.5 | 1.98× faster |
| normalize | 1,024 elements | 1,861.4 | 935.4 | 1.99× faster |
| copy | 3 elements | 298.5 | 150.0 | 1.99× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,015.0 | 510.0 | 1.99× faster |
| less | 3 elements | 247.8 | 124.5 | 1.99× faster |
| less equal | 3 elements | 247.6 | 124.3 | 1.99× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,255.0 | 630.0 | 1.99× faster |
| squeeze | 1 × 16 × 64 | 238.5 | 119.5 | 2.00× faster |
| maximum | 3 elements | 243.5 | 122.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 2,100.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| integer equal | 3 elements, int64 | 241.6 | 120.8 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 540.0 | 270.0 | 2.00× faster |
| column stack | 1,024 elements | 1,759.5 | 879.0 | 2.00× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,340.0 | 4,160.0 | 2.00× faster |
| logical and | 3 elements | 257.8 | 128.5 | 2.01× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 910.0 | 2.01× faster |
| integer less | 3 elements, int64 | 244.4 | 121.4 | 2.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,260.0 | 16,015.0 | 2.01× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,480.0 | 730.0 | 2.03× faster |
| log | 3 elements | 245.5 | 121.0 | 2.03× faster |
| ceil | 3 elements | 225.4 | 110.9 | 2.03× faster |
| isnan | 3 elements | 240.0 | 118.0 | 2.03× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 270.0 | 2.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 7,250.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,800.0 | 6,250.0 | 2.05× faster |
| not equal | 3 elements | 246.8 | 120.4 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| Arguments: take wrap | 8 × 3, float64 | 925.0 | 450.0 | 2.06× faster |
| fmin.different | 3 elements | 238.5 | 116.0 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 242.7 | 117.9 | 2.06× faster |
| bitwise xor | 3 elements | 241.5 | 117.3 | 2.06× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,325.0 | 15,190.0 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,815.0 | 880.0 | 2.06× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,590.0 | 770.0 | 2.06× faster |
| full | 1,024 elements | 753.5 | 364.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| isinf | 3 elements | 243.5 | 117.5 | 2.07× faster |
| floor | 3 elements | 219.2 | 105.7 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| Output reuse: left shift | 8 × 3, int64 | 540.0 | 260.0 | 2.08× faster |
| integer pow | 3 elements, int64 | 249.1 | 119.9 | 2.08× faster |
| bitwise and | 3 elements | 242.8 | 116.8 | 2.08× faster |
| integer power | 3 elements, int64 | 255.6 | 122.9 | 2.08× faster |
| integer not equal | 3 elements, int64 | 246.5 | 118.4 | 2.08× faster |
| integer greater equal | 3 elements, int64 | 244.9 | 117.6 | 2.08× faster |
| equal | 3 elements | 258.3 | 124.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| split | 3 elements | 4,417.5 | 2,116.5 | 2.09× faster |
| greater | 3 elements | 249.5 | 119.3 | 2.09× faster |
| integer less equal | 3 elements, int64 | 246.0 | 117.6 | 2.09× faster |
| greater equal | 3 elements | 249.6 | 118.7 | 2.10× faster |
| tan | 3 elements | 222.5 | 105.5 | 2.11× faster |
| empty like | 1,024 elements | 248.0 | 117.5 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| cos | 3 elements | 219.5 | 103.7 | 2.12× faster |
| operator.floordiv | 3 elements | 264.8 | 125.1 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D vector component-wise division | pre-existing rows | 258.1 | 121.8 | 2.12× faster |
| 3D vector component-wise division | pre-existing rows | 259.6 | 122.5 | 2.12× faster |
| where | 1,024 elements | 1,062.3 | 501.1 | 2.12× faster |
| arccos | 3 elements | 221.8 | 104.6 | 2.12× faster |
| isscalar | 1,024 elements | 531.5 | 250.5 | 2.12× faster |
| sin | 3 elements | 220.9 | 104.1 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,150.0 | 7,600.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 850.0 | 400.0 | 2.12× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 381.9 | 179.5 | 2.13× faster |
| size | 3 elements | 198.0 | 93.0 | 2.13× faster |
| integer multiply | 3 elements, int64 | 253.3 | 118.9 | 2.13× faster |
| integer mod | 3 elements, int64 | 243.4 | 114.2 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| size | 1,024 elements | 199.5 | 93.5 | 2.13× faster |
| isscalar | 3 elements | 534.5 | 250.5 | 2.13× faster |
| isfinite | 3 elements | 254.5 | 119.0 | 2.14× faster |
| integer remainder | 3 elements, int64 | 253.9 | 118.5 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| integer add | 3 elements, int64 | 245.0 | 113.5 | 2.16× faster |
| right shift | 3 elements | 254.6 | 117.7 | 2.16× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,950.0 | 6,900.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,300.0 | 7,500.0 | 2.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 510.0 | 2.18× faster |
| integer negative | 3 elements, int64 | 222.4 | 102.0 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| Output reuse: take | 512 × 3, float64 | 2,140.0 | 980.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 5,800.0 | 2.19× faster |
| left shift | 3 elements | 251.6 | 114.9 | 2.19× faster |
| integer minimum | 3 elements, int64 | 253.6 | 115.8 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 570.0 | 2.19× faster |
| sqrt | 3 elements | 215.0 | 98.0 | 2.19× faster |
| integer greater | 3 elements, int64 | 256.4 | 116.8 | 2.20× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,300.0 | 5,600.0 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,750.0 | 5,800.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| logical not | 3 elements | 218.9 | 99.2 | 2.21× faster |
| sign | 3 elements | 219.6 | 99.4 | 2.21× faster |
| Output reuse: round | 8 × 3, float64 | 730.0 | 330.0 | 2.21× faster |
| operator.xor | 3 elements | 273.3 | 123.5 | 2.21× faster |
| bitwise not | 3 elements | 215.5 | 97.3 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,850.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| integer subtract | 3 elements, int64 | 251.3 | 112.9 | 2.23× faster |
| integer operator.less | 3 elements, int64 | 262.6 | 117.9 | 2.23× faster |
| bitwise invert | 3 elements | 216.1 | 97.0 | 2.23× faster |
| vstack | 1,024 elements | 1,683.0 | 754.0 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 261.3 | 117.0 | 2.23× faster |
| integer maximum | 3 elements, int64 | 243.6 | 108.9 | 2.24× faster |
| integer operator.not equal | 3 elements, int64 | 264.8 | 118.3 | 2.24× faster |
| integer operator.less equal | 3 elements, int64 | 277.0 | 123.5 | 2.24× faster |
| copysign | 1,024 elements | 706.0 | 314.5 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 266.2 | 118.3 | 2.25× faster |
| integer operator.greater equal | 3 elements, int64 | 267.0 | 118.3 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| operator.right shift | 3 elements | 268.9 | 118.5 | 2.27× faster |
| integer positive | 3 elements, int64 | 222.5 | 98.0 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 278.6 | 122.6 | 2.27× faster |
| result type | 3 elements | 166.0 | 72.8 | 2.28× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| abs | 3 elements | 221.7 | 96.8 | 2.29× faster |
| integer absolute | 3 elements, int64 | 218.5 | 95.3 | 2.29× faster |
| integer abs | 3 elements, int64 | 217.6 | 94.9 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,140.0 | 930.0 | 2.30× faster |
| positive | 3 elements | 225.6 | 97.8 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 273.6 | 118.0 | 2.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,910.0 | 1,255.0 | 2.32× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.1 | 115.7 | 2.33× faster |
| operator.left shift | 3 elements | 271.1 | 116.3 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| integer positive | 1,024 elements, int64 | 445.4 | 189.9 | 2.35× faster |
| Output reuse: hypot | 8 × 3, float64 | 540.0 | 230.0 | 2.35× faster |
| integer operator.add | 3 elements, int64 | 276.3 | 117.5 | 2.35× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,550.0 | 2.35× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 13,200.0 | 5,600.0 | 2.36× faster |
| invert | 3 elements | 227.5 | 96.5 | 2.36× faster |
| integer operator.bitwise or | 3 elements, int64 | 279.7 | 118.6 | 2.36× faster |
| 3D vector unary plus | pre-existing rows | 234.5 | 99.3 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| integer operator.multiply | 3 elements, int64 | 265.5 | 112.1 | 2.37× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: stack | 512 × 3, float64 | 5,005.0 | 2,105.0 | 2.38× faster |
| negative | 3 elements | 231.9 | 97.5 | 2.38× faster |
| Arguments: unique equal nan | 512 elements | 6,935.0 | 2,910.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D vector absolute value | pre-existing rows | 227.6 | 95.2 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 243.0 | 101.6 | 2.39× faster |
| integer operator.positive | 1,024 elements, int64 | 466.1 | 194.7 | 2.39× faster |
| absolute | 3 elements | 220.9 | 92.2 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 246.0 | 102.6 | 2.40× faster |
| column stack | 3 elements | 1,218.5 | 508.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| Output reuse: fmin | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| 2D vector unary plus | pre-existing rows | 244.4 | 101.5 | 2.41× faster |
| Output reuse: fmax | 8 × 3, float64 | 470.0 | 195.0 | 2.41× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,110.0 | 460.0 | 2.41× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,300.0 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| result type | 1,024 elements | 166.5 | 68.7 | 2.42× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| unravel index | 3 elements | 518.0 | 213.0 | 2.43× faster |
| full like | 1,024 elements | 964.0 | 396.0 | 2.43× faster |
| integer operator.positive | 3 elements, int64 | 237.4 | 97.5 | 2.43× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,420.0 | 990.0 | 2.44× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Array method: min | 3 elements | 362.2 | 147.6 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 4,300.0 | 2.47× faster |
| Array method: max | 3 elements | 364.7 | 147.9 | 2.47× faster |
| bool | scalar 1,024 | 185.0 | 75.0 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| vstack | 3 elements | 1,315.5 | 532.0 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,735.0 | 700.0 | 2.48× faster |
| searchsorted | 1,024 elements | 9,466.5 | 3,814.0 | 2.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,160.0 | 870.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,650.0 | 2.48× faster |
| nonzero | 3 elements | 415.0 | 166.5 | 2.49× faster |
| 3D vector absolute value | pre-existing rows | 229.4 | 92.0 | 2.49× faster |
| diag | 32 elements | 955.5 | 383.0 | 2.49× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 480.0 | 2.50× faster |
| bool | scalar 3 | 187.5 | 75.0 | 2.50× faster |
| integer operator.subtract | 3 elements, int64 | 278.0 | 111.1 | 2.50× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,060.0 | 3,215.0 | 2.51× faster |
| repeat | 1,024 elements | 1,897.5 | 756.0 | 2.51× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 440.0 | 2.52× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,200.0 | 2.52× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,100.0 | 4,000.0 | 2.52× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| integer operator.absolute | 3 elements, int64 | 240.4 | 95.0 | 2.53× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 690.0 | 2.54× faster |
| array equiv | 1,024 elements | 1,279.5 | 503.5 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 435.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| diag | 3 elements | 755.0 | 294.5 | 2.56× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 630.0 | 2.57× faster |
| Array method: prod | 3 elements | 445.0 | 173.0 | 2.57× faster |
| around.decimals | 3 elements | 1,662.0 | 645.5 | 2.57× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 330.0 | 2.58× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,135.0 | 440.0 | 2.58× faster |
| 3D vector negation | pre-existing rows | 237.8 | 92.1 | 2.58× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,040.0 | 790.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,355.0 | 1,685.0 | 2.58× faster |
| 2D vector negation | pre-existing rows | 235.8 | 91.2 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.0 | 830.0 | 2.60× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 11,950.0 | 4,600.0 | 2.60× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,520.0 | 2.60× faster |
| shape | 1,024 elements | 182.0 | 70.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,904.5 | 732.5 | 2.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,330.0 | 510.0 | 2.61× faster |
| reshape | 1,024 elements | 508.5 | 194.0 | 2.62× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,830.0 | 1,460.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,050.0 | 4,200.0 | 2.63× faster |
| transpose | 16 × 64 | 310.5 | 118.0 | 2.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,800.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,745.0 | 1,420.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| shape | 3 elements | 184.0 | 69.5 | 2.65× faster |
| Array method: any | 3 elements | 715.0 | 270.0 | 2.65× faster |
| transpose | 1 × 3 | 308.0 | 116.0 | 2.66× faster |
| squared distance | 1,024 elements | 1,258.0 | 473.3 | 2.66× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,235.0 | 840.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,925.0 | 720.0 | 2.67× faster |
| integer less equal | 1,024 elements, int64 | 727.7 | 272.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,550.0 | 1,700.0 | 2.68× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 720.0 | 2.68× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,690.0 | 630.0 | 2.68× faster |
| array equal | 1,024 elements | 1,105.5 | 412.0 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 570.0 | 2.70× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,800.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| round.decimals | 3 elements | 1,762.0 | 647.0 | 2.72× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 290.0 | 2.72× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 313.5 | 115.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,550.0 | 4,600.0 | 2.73× faster |
| Output reuse: stack | 8 × 3, float64 | 1,640.0 | 600.0 | 2.73× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,215.0 | 810.0 | 2.73× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,400.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| random.randint | 1,024 elements | 8,847.0 | 3,204.5 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,700.0 | 2.77× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Arguments: interp period | 512 elements | 9,725.0 | 3,490.0 | 2.79× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,200.0 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| divmod | 3 elements | 546.6 | 195.4 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| array equiv | 3 elements | 1,036.0 | 370.0 | 2.80× faster |
| ones | 1,024 elements | 794.2 | 283.3 | 2.80× faster |
| eye | 32 × 32 | 1,079.5 | 384.0 | 2.81× faster |
| outer | 1,024 elements | 6,415.5 | 2,282.0 | 2.81× faster |
| clip | 1,024 elements | 1,648.2 | 586.1 | 2.81× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 794.9 | 2.82× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,935.0 | 6,360.0 | 2.82× faster |
| diff | 1,024 elements | 1,591.0 | 564.0 | 2.82× faster |
| Output reuse: sum | 512 × 3, float64 | 4,825.0 | 1,710.0 | 2.82× faster |
| count nonzero | 3 elements | 225.0 | 79.5 | 2.83× faster |
| eye | 2 × 2 | 805.5 | 283.5 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| Array protocol: iter | 3 int64 elements | 441.0 | 154.5 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,150.0 | 2.87× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,750.0 | 2,350.0 | 2.87× faster |
| nonzero | 1,024 elements | 2,297.5 | 799.5 | 2.87× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| all | 1,024 elements | 1,288.8 | 448.1 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| Output reuse: clip | 8 × 3, float64 | 1,470.0 | 510.0 | 2.88× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| trace | 32 × 32 | 750.0 | 257.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,795.5 | 613.5 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 700.0 | 2.93× faster |
| intp | scalar 1,024 | 214.5 | 73.0 | 2.94× faster |
| Output reuse: std | 512 × 3, float64 | 15,045.0 | 5,115.0 | 2.94× faster |
| fliplr | 1,024 elements | 272.5 | 92.5 | 2.95× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,960.0 | 665.0 | 2.95× faster |
| stack | 1,024 elements | 1,857.8 | 630.0 | 2.95× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 595.0 | 200.0 | 2.97× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,815.0 | 610.0 | 2.98× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,450.0 | 2,500.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| int64 | scalar 3 | 220.5 | 73.5 | 3.00× faster |
| int64 | scalar 1,024 | 217.5 | 72.5 | 3.00× faster |
| reshape | 3 elements | 528.5 | 174.5 | 3.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,600.0 | 2,500.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 1,100.0 | 3.05× faster |
| intp | scalar 3 | 221.0 | 72.5 | 3.05× faster |
| fliplr | 3 elements | 279.5 | 91.5 | 3.05× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,450.0 | 800.0 | 3.06× faster |
| sort | 3 elements, non-monotonic | 574.5 | 187.5 | 3.06× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,500.0 | 3.08× faster |
| isneginf | 1,024 elements | 1,151.0 | 373.5 | 3.08× faster |
| array equal | 3 elements | 866.0 | 281.0 | 3.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,835.5 | 7,083.9 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| trace | 1 × 3 | 758.5 | 245.5 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| Array protocol: repr | 1,024 int64 elements | 17,672.0 | 5,709.1 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,200.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,230.0 | 720.0 | 3.10× faster |
| Array method: sum | 1,024 elements | 526.0 | 169.7 | 3.10× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| Array protocol: iter | 1,024 int64 elements | 22,970.0 | 7,388.3 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| flatnonzero | 1,024 elements | 2,678.5 | 860.0 | 3.11× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,800.0 | 2,500.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,500.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,000.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,250.0 | 5,200.0 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,750.0 | 5,000.0 | 3.15× faster |
| stack | 3 elements | 1,297.9 | 411.8 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,485.0 | 470.0 | 3.16× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 250.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| frombuffer.offset | 3 elements | 439.0 | 138.5 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 437.5 | 138.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 640.0 | 3.17× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| matmul | 1,024 elements | 883.0 | 276.6 | 3.19× faster |
| positive | 1,024 elements | 605.3 | 189.3 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| matmul | 3 elements | 476.9 | 148.9 | 3.20× faster |
| linspace: dtype=float64 | 512 samples | 3,460.0 | 1,080.0 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 660.0 | 3.21× faster |
| flatnonzero | 3 elements | 742.0 | 231.0 | 3.21× faster |
| Array method: any | 1,024 elements | 871.0 | 271.0 | 3.21× faster |
| round | 1,024 elements | 883.4 | 274.7 | 3.22× faster |
| broadcast arrays | 3 elements | 911.5 | 283.0 | 3.22× faster |
| Arguments: std correction | 512 × 3, float64 | 15,175.0 | 4,710.0 | 3.22× faster |
| broadcast arrays | 1,024 elements | 898.0 | 278.5 | 3.22× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,120.0 | 4,970.0 | 3.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| around | 1,024 elements | 956.5 | 293.5 | 3.26× faster |
| Output reuse: argmax | 8 × 3, float64 | 815.0 | 250.0 | 3.26× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,025.0 | 620.0 | 3.27× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,350.0 | 5,000.0 | 3.27× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 7,700.0 | 2,350.0 | 3.28× faster |
| Arguments: index range | 8 × 3, float64 | 1,525.0 | 465.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,270.0 | 690.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,460.0 | 740.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,900.0 | 570.0 | 3.33× faster |
| diff | 3 elements | 1,340.0 | 400.5 | 3.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,300.0 | 3.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,115.0 | 630.0 | 3.36× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 560.0 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,965.0 | 4,715.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 320.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| Array method: sum | 3 elements | 364.6 | 106.6 | 3.42× faster |
| random.rand | 3 elements | 443.0 | 129.5 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: full like shape | 8 × 3, float64 | 890.0 | 260.0 | 3.42× faster |
| 2D vector addition | indexed row, tuple as left operand | 521.3 | 151.8 | 3.43× faster |
| ix  | 1,024 elements | 1,641.3 | 476.9 | 3.44× faster |
| cumprod | 1,024 elements | 4,636.8 | 1,346.7 | 3.44× faster |
| nanmax | 1,024 elements, finite/NaN | 2,111.5 | 613.0 | 3.44× faster |
| moveaxis | 16 × 64 | 2,040.5 | 592.0 | 3.45× faster |
| moveaxis | 1 × 3 | 2,051.5 | 593.5 | 3.46× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,150.0 | 1,200.0 | 3.46× faster |
| distance | 1,024 elements | 1,838.8 | 530.9 | 3.46× faster |
| 3D vector addition | indexed row, tuple as left operand | 538.9 | 155.5 | 3.47× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 600.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 700.0 | 3.50× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,665.0 | 1,330.0 | 3.51× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 520.2 | 148.3 | 3.51× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 558.8 | 158.1 | 3.53× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,770.0 | 500.0 | 3.54× faster |
| 2D vector addition | indexed row, tuple as right operand | 515.8 | 145.7 | 3.54× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 546.3 | 154.3 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: mean | 512 × 3, float64 | 6,065.0 | 1,710.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 310.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,730.0 | 1,330.0 | 3.56× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 512.7 | 144.1 | 3.56× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 549.1 | 154.2 | 3.56× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 255.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| integer divide | 3 elements, int64 | 515.9 | 144.2 | 3.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 533.0 | 147.4 | 3.62× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 580.0 | 3.62× faster |
| ones like | 1,024 elements | 1,078.0 | 297.5 | 3.62× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 529.3 | 146.0 | 3.63× faster |
| linspace: dtype=int64 | 512 samples | 4,210.0 | 1,160.0 | 3.63× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 538.7 | 148.1 | 3.64× faster |
| ravel multi index | 3 elements | 616.0 | 169.0 | 3.64× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,150.0 | 3.65× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 375.0 | 3.65× faster |
| meshgrid | two 32-element vectors | 8,026.0 | 2,192.0 | 3.66× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,900.0 | 1,610.0 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 537.6 | 146.4 | 3.67× faster |
| 2D vector subtraction | existing row, tuple as right operand | 429.3 | 116.9 | 3.67× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 920.0 | 250.0 | 3.68× faster |
| isposinf | 1,024 elements | 1,373.0 | 372.5 | 3.69× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,970.0 | 2,430.0 | 3.69× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,810.0 | 760.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| rollaxis | 16 × 64 | 500.0 | 134.5 | 3.72× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 529.5 | 142.2 | 3.72× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 220.0 | 3.73× faster |
| vecdot | 3 elements | 427.0 | 114.5 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 820.0 | 3.73× faster |
| rollaxis | 1 × 3 | 504.0 | 135.0 | 3.73× faster |
| 2D vector addition | existing row, tuple as right operand | 433.1 | 115.6 | 3.75× faster |
| radians | 1,024 elements | 1,190.1 | 317.6 | 3.75× faster |
| ix  | 3 elements | 1,726.8 | 460.6 | 3.75× faster |
| where | 3 elements | 484.3 | 129.0 | 3.75× faster |
| broadcast shapes | 3 elements | 889.5 | 236.5 | 3.76× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,430.0 | 380.0 | 3.76× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 470.0 | 3.77× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.0 | 4,300.0 | 3.77× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 560.0 | 148.2 | 3.78× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,890.0 | 500.0 | 3.78× faster |
| 3D vector subtraction | existing row, tuple as left operand | 445.8 | 117.7 | 3.79× faster |
| 3D vector addition | existing row, tuple as left operand | 445.2 | 117.4 | 3.79× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 835.0 | 220.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| broadcast shapes | 1,024 elements | 892.0 | 234.5 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,810.0 | 1,000.0 | 3.81× faster |
| operator.matmul | 1,024 elements | 888.0 | 233.0 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 557.2 | 146.1 | 3.81× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,090.0 | 810.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 567.1 | 148.2 | 3.83× faster |
| 3D vector addition | existing row, tuple as right operand | 445.6 | 116.3 | 3.83× faster |
| identity | 32 × 32 | 1,513.5 | 394.0 | 3.84× faster |
| integer operator.matmul | 3 elements, int64 | 479.8 | 124.8 | 3.84× faster |
| 3D vector subtraction | existing row, tuple as right operand | 449.1 | 116.8 | 3.85× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 438.8 | 114.0 | 3.85× faster |
| hstack | 1,024 elements | 1,413.5 | 366.3 | 3.86× faster |
| identity | 2 × 2 | 1,191.0 | 308.0 | 3.87× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.6 | 110.0 | 3.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 450.0 | 116.3 | 3.87× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 435.9 | 112.6 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,155.0 | 1,070.0 | 3.88× faster |
| inner | 1,024 elements | 895.5 | 230.5 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D vector addition | existing row, tuple as left operand | 433.2 | 111.1 | 3.90× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| take | 3 elements | 680.5 | 174.0 | 3.91× faster |
| integer true divide | 3 elements, int64 | 531.2 | 135.8 | 3.91× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 435.1 | 111.2 | 3.91× faster |
| deg2rad | 1,024 elements | 1,244.7 | 317.8 | 3.92× faster |
| integer operator.true divide | 3 elements, int64 | 541.8 | 138.0 | 3.93× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,310.0 | 1,350.0 | 3.93× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,350.0 | 1,360.0 | 3.93× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,155.0 | 3.94× faster |
| Output reuse: var | 512 × 3, float64 | 14,485.0 | 3,669.9 | 3.95× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 1,000.0 | 3.95× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 1,000.0 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 461.3 | 116.1 | 3.97× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 1,600.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.4 | 111.7 | 4.01× faster |
| broadcast to | 3 elements | 1,599.5 | 399.0 | 4.01× faster |
| squared length | 1,024 elements | 824.0 | 204.3 | 4.03× faster |
| dot | 1,024 elements | 831.1 | 205.7 | 4.04× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,850.0 | 1,200.0 | 4.04× faster |
| expand dims | 3 elements | 1,184.0 | 292.5 | 4.05× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,000.0 | 740.0 | 4.05× faster |
| Array method: all | 3 elements | 638.6 | 157.4 | 4.06× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,370.0 | 7,195.0 | 4.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,450.0 | 600.0 | 4.08× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 452.9 | 110.6 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 190.0 | 4.11× faster |
| expand dims | 1,024 elements | 1,190.0 | 289.5 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,285.0 | 7,335.0 | 4.13× faster |
| broadcast to | 1,024 elements | 1,618.0 | 389.5 | 4.15× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 320.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| operator.matmul | 3 elements | 435.0 | 104.0 | 4.18× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 443.6 | 105.6 | 4.20× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,995.0 | 710.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,185.0 | 990.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| unique: return index | 512 elements | 8,975.0 | 2,110.0 | 4.25× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 670.0 | 4.25× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,345.0 | 1,020.0 | 4.26× faster |
| full like | 3 elements | 643.0 | 150.0 | 4.29× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 10,800.0 | 2,500.0 | 4.32× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,425.0 | 560.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,470.0 | 570.0 | 4.33× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,430.0 | 3,555.0 | 4.34× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 755.0 | 4.36× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,420.0 | 3,530.0 | 4.37× faster |
| Arguments: var correction | 512 × 3, float64 | 15,435.0 | 3,530.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,380.0 | 5,975.0 | 4.42× faster |
| full | 3 elements | 519.0 | 117.5 | 4.42× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 190.0 | 4.42× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 380.0 | 4.42× faster |
| cumsum | 1,024 elements | 4,502.0 | 1,013.5 | 4.44× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 960.0 | 4.48× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,405.0 | 1,650.0 | 4.49× faster |
| std | 1,024 elements | 5,911.0 | 1,308.5 | 4.52× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| dot | 3 elements | 354.6 | 77.9 | 4.55× faster |
| repeat | 3 elements | 633.0 | 139.0 | 4.55× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.0 | 1,080.0 | 4.59× faster |
| 2D vector cross product | pre-existing rows | 335.1 | 72.8 | 4.60× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,050.0 | 2,400.0 | 4.60× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,015.0 | 220.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| meshgrid | two 3-element vectors | 8,075.0 | 1,745.0 | 4.63× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,550.0 | 6,150.0 | 4.64× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 180.0 | 4.67× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| zeros like: dtype=int | 8 elements | 845.0 | 180.0 | 4.69× faster |
| 3D vector dot product | pre-existing rows | 351.8 | 74.1 | 4.75× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 330.0 | 4.76× faster |
| interp.unordered | 3 elements | 557.0 | 116.5 | 4.78× faster |
| degrees | 1,024 elements | 1,190.4 | 248.5 | 4.79× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,960.0 | 1,030.0 | 4.82× faster |
| interp | 3 elements | 552.5 | 114.5 | 4.83× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,100.0 | 5,810.0 | 4.84× faster |
| argwhere | 1,024 elements | 3,572.8 | 735.7 | 4.86× faster |
| array | 1,024 elements | 18,544.0 | 3,797.4 | 4.88× faster |
| Array method: mean | 1,024 elements | 1,587.0 | 323.0 | 4.91× faster |
| Output reuse: isneginf | 8 × 3, float64 | 840.0 | 170.0 | 4.94× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 385.0 | 4.96× faster |
| Output reuse: logical xor | 8 × 3, float64 | 995.0 | 200.0 | 4.97× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,095.0 | 220.0 | 4.98× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,975.0 | 1,800.0 | 4.99× faster |
| inner | 3 elements | 457.0 | 91.5 | 4.99× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,215.0 | 5,820.0 | 5.02× faster |
| 2D vector dot product | pre-existing rows | 367.9 | 72.9 | 5.05× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 200.0 | 5.05× faster |
| rad2deg | 1,024 elements | 1,249.7 | 247.2 | 5.06× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,015.0 | 200.0 | 5.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,250.0 | 640.0 | 5.08× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,640.0 | 5,040.0 | 5.09× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,970.0 | 5,300.0 | 5.09× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,010.0 | 5,500.0 | 5.09× faster |
| determinant | 32 × 32 | 6,259.0 | 1,221.0 | 5.13× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 200.0 | 5.15× faster |
| Output reuse: sum | 8 × 3, float64 | 1,300.0 | 250.0 | 5.20× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,764.9 | 5,530.0 | 5.20× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,080.0 | 970.0 | 5.24× faster |
| cross | 1,024 × 3 | 17,185.0 | 3,280.4 | 5.24× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,150.0 | 600.0 | 5.25× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,940.0 | 5,290.0 | 5.28× faster |
| linalg.det | 32 × 32 | 6,647.2 | 1,255.7 | 5.29× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 500.0 | 5.38× faster |
| Output reuse: prod | 8 × 3, float64 | 1,240.0 | 230.0 | 5.39× faster |
| 2D vector squared length | pre-existing rows | 390.5 | 72.4 | 5.39× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,845.0 | 340.0 | 5.43× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,550.0 | 5.47× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,750.0 | 500.0 | 5.50× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,870.0 | 340.0 | 5.50× faster |
| Output reuse: amax | 8 × 3, float64 | 1,375.0 | 250.0 | 5.50× faster |
| Array protocol: contains | 1,024 int64 elements | 1,178.9 | 214.3 | 5.50× faster |
| 3D vector squared length | pre-existing rows | 401.9 | 73.0 | 5.51× faster |
| Arguments: unique options | 512 elements | 16,515.0 | 2,985.0 | 5.53× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,705.0 | 5,000.0 | 5.54× faster |
| hstack | 3 elements | 962.7 | 172.7 | 5.57× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 235.0 | 5.57× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,040.0 | 1,260.0 | 5.59× faster |
| diagflat | 32 elements | 2,550.0 | 453.0 | 5.63× faster |
| Output reuse: all | 8 × 3, float64 | 1,295.0 | 230.0 | 5.63× faster |
| squared length | 3 elements | 392.5 | 69.6 | 5.64× faster |
| Array method: mean | 3 elements | 1,478.0 | 259.0 | 5.71× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,705.0 | 470.0 | 5.76× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 235.0 | 5.79× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,875.0 | 3,080.0 | 5.80× faster |
| ones | 3 elements | 569.2 | 97.9 | 5.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,130.0 | 1,740.0 | 5.82× faster |
| isclose | 1,024 elements | 10,311.0 | 1,767.5 | 5.83× faster |
| ravel multi index | 1,024 elements | 3,737.5 | 640.5 | 5.84× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,110.0 | 190.0 | 5.84× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,870.0 | 1,860.0 | 5.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,050.0 | 2,400.0 | 5.85× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,665.0 | 1,820.0 | 5.86× faster |
| nansum | 1,024 elements, finite/NaN | 4,373.0 | 742.5 | 5.89× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,185.0 | 855.0 | 6.06× faster |
| argmax | 3 elements | 769.0 | 126.5 | 6.08× faster |
| argmin | 3 elements | 776.5 | 127.5 | 6.09× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 500.0 | 6.10× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,780.0 | 290.0 | 6.14× faster |
| unique: return index | 8 elements | 2,910.0 | 470.0 | 6.19× faster |
| zeros like | 1,024 elements | 923.0 | 148.5 | 6.22× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,250.0 | 200.0 | 6.25× faster |
| linspace: dtype=int64 | 8 samples | 3,295.0 | 520.0 | 6.34× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 165.0 | 6.36× faster |
| argsort | 3 elements, non-monotonic | 860.0 | 133.5 | 6.44× faster |
| around | 3 elements | 785.0 | 121.5 | 6.46× faster |
| sum | 1,024 elements | 1,179.7 | 181.9 | 6.49× faster |
| diagflat | 3 elements | 2,309.5 | 350.5 | 6.59× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,260.0 | 190.0 | 6.63× faster |
| ones like | 3 elements | 813.0 | 122.0 | 6.66× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,070.0 | 310.0 | 6.68× faster |
| allclose | 1,024 elements | 11,432.0 | 1,707.5 | 6.70× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 430.0 | 6.70× faster |
| linspace: retstep=True | 8 samples | 2,635.0 | 390.0 | 6.76× faster |
| outer | 3 elements | 1,146.5 | 168.5 | 6.80× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,095.0 | 160.0 | 6.84× faster |
| tile | 1,024 elements | 2,245.5 | 327.5 | 6.86× faster |
| searchsorted | 3 elements | 652.5 | 94.5 | 6.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| isneginf | 3 elements | 824.5 | 118.0 | 6.99× faster |
| linspace | 1,024 elements | 3,368.0 | 481.5 | 6.99× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,840.0 | 260.0 | 7.08× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,285.0 | 180.0 | 7.14× faster |
| random.uniform | 3 elements | 1,264.0 | 176.0 | 7.18× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,870.0 | 1,790.0 | 7.19× faster |
| linspace: dtype=bool | 8 samples | 3,275.0 | 455.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| any | 3 elements | 1,258.0 | 174.0 | 7.23× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 420.0 | 7.31× faster |
| zeros like | 3 elements | 679.0 | 92.8 | 7.32× faster |
| round | 3 elements | 710.9 | 96.8 | 7.34× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,850.0 | 250.0 | 7.40× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,150.0 | 950.0 | 7.53× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| Arguments: interp period | 8 elements | 6,100.0 | 800.0 | 7.62× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,450.0 | 190.0 | 7.63× faster |
| interp.unordered | 1,024 elements | 41,993.0 | 5,493.0 | 7.64× faster |
| linspace: endpoint=False | 8 samples | 2,620.0 | 340.0 | 7.71× faster |
| cumsum | 3 elements | 1,075.5 | 137.0 | 7.85× faster |
| ptp | 3 elements | 1,390.0 | 176.0 | 7.90× faster |
| prod | 3 elements | 1,008.0 | 126.5 | 7.97× faster |
| indices | 2 × 2 | 1,691.0 | 207.5 | 8.15× faster |
| cumprod | 3 elements | 964.6 | 117.8 | 8.19× faster |
| sum | 3 elements | 947.1 | 115.5 | 8.20× faster |
| any | 1,024 elements | 1,438.5 | 175.0 | 8.22× faster |
| amax | 3 elements | 957.4 | 115.5 | 8.29× faster |
| mean | 1,024 elements | 1,940.0 | 232.0 | 8.36× faster |
| amin | 3 elements | 902.5 | 107.9 | 8.36× faster |
| fabs | 1,024 elements | 2,539.5 | 303.0 | 8.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,550.0 | 900.0 | 8.39× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 800.0 | 8.44× faster |
| 3D vector squared distance | pre-existing rows | 616.6 | 72.7 | 8.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,850.0 | 800.0 | 8.56× faster |
| 2D vector squared distance | pre-existing rows | 627.5 | 73.1 | 8.58× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,920.0 | 220.0 | 8.73× faster |
| squared distance | 3 elements | 636.9 | 72.7 | 8.76× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,050.0 | 800.0 | 8.81× faster |
| isposinf | 3 elements | 1,037.0 | 117.5 | 8.83× faster |
| interp.periodic | 3 elements | 5,696.0 | 641.5 | 8.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| Output reuse: any | 512 × 3, float64 | 4,870.0 | 540.0 | 9.02× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,345.0 | 260.0 | 9.02× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| roll | 1,024 elements | 4,548.5 | 496.5 | 9.16× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,835.0 | 200.0 | 9.18× faster |
| 3D vector length (norm) | pre-existing rows | 770.2 | 83.0 | 9.28× faster |
| clip | 3 elements | 1,382.8 | 148.2 | 9.33× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 800.0 | 9.38× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 250.0 | 9.40× faster |
| 2D vector length (norm) | pre-existing rows | 778.3 | 82.7 | 9.41× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,760.0 | 185.0 | 9.51× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| linalg.norm | 3 elements | 765.4 | 79.4 | 9.64× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,845.0 | 890.0 | 9.94× faster |
| all | 3 elements | 1,125.0 | 111.9 | 10.05× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| distance | 3 elements | 1,117.6 | 108.9 | 10.26× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 700.0 | 10.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 650.0 | 10.69× faster |
| 2D vector distance | pre-existing rows | 1,112.1 | 103.7 | 10.72× faster |
| nansum | 3 elements, finite/NaN | 2,371.0 | 220.5 | 10.75× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,500.0 | 600.0 | 10.83× faster |
| 3D vector distance | pre-existing rows | 1,123.4 | 103.5 | 10.85× faster |
| mean | 3 elements | 1,811.5 | 164.0 | 11.05× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,110.0 | 190.0 | 11.11× faster |
| linalg.det | 3 × 3 | 1,491.9 | 129.3 | 11.54× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.0 | 240.0 | 11.54× faster |
| determinant | 3 × 3 | 1,494.9 | 129.5 | 11.54× faster |
| Output reuse: std | 8 × 3, float64 | 5,820.0 | 485.0 | 12.00× faster |
| Output reuse: var | 8 × 3, float64 | 5,555.0 | 460.0 | 12.08× faster |
| random.randint | 3 elements | 2,762.5 | 228.5 | 12.09× faster |
| linspace | 3 elements | 2,435.6 | 200.3 | 12.16× faster |
| Output reuse: all | 512 × 3, float64 | 5,865.0 | 480.0 | 12.22× faster |
| unique: axis=0, return counts | 512 × 2 | 141,775.0 | 11,335.0 | 12.51× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,475.0 | 11,894.9 | 12.65× faster |
| unique: return counts | 8 elements | 5,325.0 | 420.0 | 12.68× faster |
| argwhere | 3 elements | 1,607.1 | 122.5 | 13.12× faster |
| normalize | 3 elements | 1,181.2 | 90.0 | 13.12× faster |
| roll | 3 elements | 4,217.0 | 317.0 | 13.30× faster |
| 3D vector normalization | pre-existing rows | 1,199.8 | 90.0 | 13.33× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,275.0 | 610.0 | 13.57× faster |
| Arguments: unique equal nan | 8 elements | 5,255.0 | 380.0 | 13.83× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,205.0 | 660.0 | 13.95× faster |
| unique: axis=0, return index | 512 × 2 | 150,239.9 | 10,590.0 | 14.19× faster |
| tile | 3 elements | 2,026.5 | 142.5 | 14.22× faster |
| 2D vector normalization | pre-existing rows | 1,274.3 | 89.5 | 14.24× faster |
| nanmax | 3 elements, finite/NaN | 1,671.5 | 111.5 | 14.99× faster |
| nanmin | 3 elements, finite/NaN | 1,693.0 | 111.0 | 15.25× faster |
| Arguments: unique options | 8 elements | 9,355.0 | 590.0 | 15.86× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,710.0 | 360.0 | 15.86× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,010.0 | 370.0 | 16.24× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 194,870.0 | 11,990.0 | 16.25× faster |
| Array protocol: contains | 3 int64 elements | 1,068.9 | 64.9 | 16.47× faster |
| Arguments: var correction | 8 × 3, float64 | 5,635.0 | 340.0 | 16.57× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,920.0 | 340.0 | 17.41× faster |
| Arguments: std correction | 8 × 3, float64 | 5,960.0 | 340.0 | 17.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,690.0 | 310.0 | 18.35× faster |
| unique | 3 elements | 5,000.0 | 230.1 | 21.73× faster |
| std | 3 elements | 5,131.0 | 218.5 | 23.48× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,585.0 | 680.0 | 30.27× faster |
| isclose | 3 elements | 8,352.5 | 274.0 | 30.48× faster |
| unique: axis=0, return index | 8 × 2 | 17,100.0 | 550.0 | 31.09× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,830.0 | 680.0 | 32.10× faster |
| unique: axis=0, return counts | 8 × 2 | 19,295.0 | 560.0 | 34.46× faster |
| allclose | 3 elements | 9,623.5 | 152.0 | 63.31× faster |
| cross | 3 elements | 11,100.0 | 96.3 | 115.26× faster |
| 3D vector cross product | pre-existing rows | 10,923.0 | 93.3 | 117.07× faster |
| Array protocol: repr | 3 int64 elements | 13,417.0 | 112.6 | 119.16× faster |
| coplanar | 4 points | 14,246.0 | 56.0 | 254.39× faster |
| coplanar | 1,024 points | 685,490.0 | 976.5 | 701.99× faster |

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
