# nvarray common-path full benchmark (aarch64, linux)

**2026-12-12 16:11 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1964/1997**
Median nvarray vs NumPy: **2.18× faster** · Average nvarray vs NumPy: **3.71× faster**

This build disables handwritten ARM NEON kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 438.5 | 816.0 | 1.86× slower |
| Array method: max **NumPy wins** | 1,024 elements | 462.0 | 857.7 | 1.86× slower |
| Array method: min **NumPy wins** | 1,024 elements | 466.9 | 856.4 | 1.83× slower |
| fmax **NumPy wins** | 1,024 elements | 472.0 | 836.5 | 1.77× slower |
| fmin **NumPy wins** | 1,024 elements | 480.0 | 837.0 | 1.74× slower |
| minimum **NumPy wins** | 1,024 elements | 424.2 | 677.3 | 1.60× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,282.0 | 2,008.9 | 1.57× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,375.1 | 2,113.9 | 1.54× slower |
| maximum **NumPy wins** | 1,024 elements | 453.4 | 682.3 | 1.50× slower |
| true divide **NumPy wins** | 1,024 elements | 461.0 | 634.3 | 1.38× slower |
| divide **NumPy wins** | 1,024 elements | 466.4 | 633.4 | 1.36× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 840.0 | 1,090.0 | 1.30× slower |
| ptp **NumPy wins** | 1,024 elements | 1,593.5 | 2,059.0 | 1.29× slower |
| sqrt **NumPy wins** | 1,024 elements | 579.7 | 703.5 | 1.21× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 890.0 | 1,080.0 | 1.21× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 900.0 | 1,080.0 | 1.20× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 870.0 | 1,030.0 | 1.18× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 895.0 | 1,030.0 | 1.15× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 890.0 | 970.0 | 1.09× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 900.0 | 965.0 | 1.07× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.5 | 1.05× slower |
| Output reuse: arcsinh **NumPy wins** | 512 × 3, float64 | 10,540.0 | 10,890.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| Output reuse: arcsin **NumPy wins** | 512 × 3, float64 | 6,210.0 | 6,380.0 | 1.03× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 5,840.0 | 5,980.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 69.0 | 1.02× slower |
| Output reuse: arctan **NumPy wins** | 512 × 3, float64 | 4,960.0 | 5,060.0 | 1.02× slower |
| 2D arctan finite-domain **NumPy wins** | 48 × 64, float64, reversed | 9,700.0 | 9,750.0 | 1.01× slower |
| 2D log1p finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 15,250.0 | 15,300.0 | 1.00× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 56.3 | 56.4 | 1.00× slower |
| Array protocol: len | 1,024 int64 elements | 56.4 | 56.4 | same speed |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 1,010.0 | same speed |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,330.5 | 73,132.0 | 1.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,550.0 | 12,500.0 | 1.00× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,300.0 | 1.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,300.0 | 16,100.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,400.0 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 18,800.0 | 1.02× faster |
| Array method: tolist | 1,024 elements | 16,066.0 | 15,799.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,280.0 | 10,095.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 7,835.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| arctan2 | 1,024 elements | 8,402.5 | 8,206.9 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,800.0 | 12,500.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 12,000.0 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 6,270.0 | 1.03× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,750.0 | 7,545.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 9,100.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 13,100.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,250.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,500.0 | 18,900.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,200.0 | 1.03× faster |
| sinh | 1,024 elements | 6,452.0 | 6,242.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,700.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,800.0 | 1.03× faster |
| arcsinh | 1,024 elements | 6,916.0 | 6,679.5 | 1.04× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,630.0 | 11,210.0 | 1.04× faster |
| cos | 1,024 elements | 4,182.9 | 4,029.6 | 1.04× faster |
| log10 | 1,024 elements | 5,297.5 | 5,098.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,250.0 | 1.04× faster |
| sin | 1,024 elements | 4,064.5 | 3,907.5 | 1.04× faster |
| Array method: tobytes | 1,024 elements | 213.5 | 205.0 | 1.04× faster |
| log1p | 1,024 elements | 4,997.0 | 4,797.5 | 1.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,600.0 | 15,900.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| arcsin | 1,024 elements | 4,117.5 | 3,928.5 | 1.05× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 11,250.0 | 1.05× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 1,000.0 | 1.05× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 8,850.0 | 1.05× faster |
| Array method: tolist | 3 elements | 134.6 | 128.0 | 1.05× faster |
| tan | 1,024 elements | 4,433.7 | 4,211.4 | 1.05× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,505.0 | 67,780.5 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,859.0 | 83,096.5 | 1.06× faster |
| Array method: tobytes | 3 elements | 96.9 | 91.4 | 1.06× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 800.0 | 1.06× faster |
| sqrt out | 512 elements | 510.0 | 480.0 | 1.06× faster |
| expm1 | 1,024 elements | 3,866.0 | 3,636.0 | 1.06× faster |
| arccos | 1,024 elements | 4,356.3 | 4,095.9 | 1.06× faster |
| arctan | 1,024 elements | 3,463.0 | 3,246.0 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 11,500.0 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,600.0 | 1.07× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,300.0 | 1.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,200.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,350.0 | 11,400.0 | 1.08× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 5,350.0 | 1.09× faster |
| sin out | 512 elements | 2,360.0 | 2,170.0 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 8,750.0 | 1.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,000.0 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,300.0 | 8,450.0 | 1.10× faster |
| Array method: transpose | 1,024 elements | 180.5 | 164.0 | 1.10× faster |
| pow | 1,024 elements | 6,808.8 | 6,169.5 | 1.10× faster |
| Output reuse: tan | 512 × 3, float64 | 6,130.0 | 5,540.0 | 1.11× faster |
| Output reuse: sin | 512 × 3, float64 | 6,175.0 | 5,580.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| bincount | 1,024 elements | 1,256.5 | 1,129.5 | 1.11× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 440.0 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 410.0 | 1.12× faster |
| sign | 1,024 elements | 698.5 | 621.9 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,441.0 | 51,586.5 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 8,800.0 | 1.14× faster |
| Array method: tolist.rows | 3 × 3 float64 | 218.0 | 191.5 | 1.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,990.0 | 11,390.0 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,850.0 | 1.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,050.0 | 11,420.0 | 1.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,450.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,400.0 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 8,400.0 | 1.15× faster |
| power | 1,024 elements | 6,816.1 | 5,901.7 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,320.0 | 6,310.0 | 1.16× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 430.0 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 850.0 | 1.16× faster |
| Array method: transpose | 3 elements | 194.0 | 166.5 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 10,660.0 | 9,140.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 420.0 | 1.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,310.0 | 11,380.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,700.0 | 1.17× faster |
| logical and | 1,024 elements | 749.3 | 638.2 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,200.0 | 1.18× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 142.0 | 120.0 | 1.18× faster |
| interp | 1,024 elements | 3,358.5 | 2,829.0 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 2,400.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,400.0 | 1.19× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 800.0 | 1.19× faster |
| Output reuse: floor | 512 × 3, float64 | 500.0 | 420.0 | 1.19× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 420.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,900.0 | 1.21× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 4,620.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 380.0 | 1.21× faster |
| fromiter | 1,024 elements | 13,481.0 | 11,136.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,800.0 | 1.22× faster |
| Array protocol: reversed | 3 int64 elements | 280.8 | 230.9 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 410.0 | 1.22× faster |
| amax | 1,024 elements | 1,015.0 | 830.2 | 1.22× faster |
| hypot | 1,024 elements | 4,285.2 | 3,488.5 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,800.0 | 3,900.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,850.0 | 2,300.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| log2 | 1,024 elements | 3,648.5 | 2,939.0 | 1.24× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 1,000.0 | 1.25× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,200.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,691.5 | 1,350.5 | 1.25× faster |
| amin | 1,024 elements | 1,020.8 | 814.9 | 1.25× faster |
| right shift | 1,024 elements | 568.3 | 446.1 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,180.0 | 21,250.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 780.0 | 1.28× faster |
| unique | 1,024 elements | 8,177.6 | 6,377.7 | 1.28× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 3,790.0 | 1.28× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,285.0 | 1,000.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,200.0 | 1.29× faster |
| log | 1,024 elements | 3,677.5 | 2,841.5 | 1.29× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| operator.right shift | 1,024 elements | 565.0 | 433.8 | 1.30× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,385.0 | 20,160.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,410.0 | 20,140.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 2,400.0 | 1.31× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 8,600.0 | 1.31× faster |
| integer negative | 1,024 elements, int64 | 358.6 | 272.1 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| Output reuse: log | 512 × 3, float64 | 5,590.0 | 4,230.0 | 1.32× faster |
| concatenate | 3 elements | 397.0 | 300.0 | 1.32× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,020.0 | 770.0 | 1.32× faster |
| Array method: ravel | 3 elements | 119.4 | 90.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 450.0 | 1.33× faster |
| zeros | 1,024 elements | 204.1 | 153.0 | 1.33× faster |
| Array method: ravel | 1,024 elements | 119.9 | 89.8 | 1.34× faster |
| squeeze | 1 × 3 | 234.0 | 175.0 | 1.34× faster |
| Array method: reshape | 1,024 elements | 180.0 | 134.3 | 1.34× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,160.0 | 20,210.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,290.0 | 20,220.0 | 1.35× faster |
| nvarray | 1,024 elements | 205.8 | 152.0 | 1.35× faster |
| negative | 1,024 elements | 369.0 | 272.0 | 1.36× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,372.0 | 1,010.4 | 1.36× faster |
| trunc | 1,024 elements | 419.5 | 308.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,200.0 | 1.36× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 330.0 | 1.36× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 300.0 | 1.37× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,129.9 | 20,520.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,900.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,450.0 | 2,500.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,340.0 | 970.0 | 1.38× faster |
| flip | 3 elements | 346.0 | 250.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,250.0 | 900.0 | 1.39× faster |
| subtract | 1,024 elements | 429.0 | 308.4 | 1.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 224.8 | 161.1 | 1.40× faster |
| exp | 1,024 elements | 3,177.0 | 2,273.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| ceil | 1,024 elements | 372.1 | 265.4 | 1.40× faster |
| logical xor | 1,024 elements | 857.4 | 611.0 | 1.40× faster |
| square | 1,024 elements | 423.0 | 301.0 | 1.41× faster |
| floor | 1,024 elements | 373.7 | 265.7 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 270.0 | 1.41× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 270.0 | 1.41× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,435.0 | 20,190.0 | 1.41× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| absolute | 1,024 elements | 380.4 | 269.4 | 1.41× faster |
| count nonzero | 1,024 elements | 540.5 | 382.0 | 1.41× faster |
| arange | 1,024 elements | 650.4 | 459.0 | 1.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,530.0 | 21,540.0 | 1.42× faster |
| flip | 1,024 elements | 349.0 | 245.5 | 1.42× faster |
| atleast 1d | 1,024 elements | 205.0 | 144.0 | 1.42× faster |
| rint | 1,024 elements | 408.0 | 286.5 | 1.42× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,400.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 280.0 | 1.43× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 210.0 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 4,860.0 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,890.0 | 5,510.0 | 1.43× faster |
| atleast 1d | 3 elements | 204.5 | 142.5 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 7,800.0 | 1.44× faster |
| add | 1,024 elements | 436.8 | 303.6 | 1.44× faster |
| abs | 1,024 elements | 368.9 | 256.2 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,500.0 | 1.44× faster |
| Output reuse: invert | 512 × 3, int64 | 605.0 | 420.0 | 1.44× faster |
| isnan | 1,024 elements | 382.5 | 265.5 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| isinf | 1,024 elements | 384.5 | 266.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.0 | 8,000.0 | 1.45× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,665.0 | 2,520.0 | 1.45× faster |
| argmax | 1,024 elements | 1,059.0 | 728.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,500.0 | 7,900.0 | 1.46× faster |
| random.seed | seed value | 1,386.5 | 952.0 | 1.46× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,200.0 | 1,510.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,400.0 | 1.46× faster |
| concatenate | 1,024 elements | 717.5 | 492.0 | 1.46× faster |
| multiply | 1,024 elements | 442.3 | 303.2 | 1.46× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 8,100.0 | 1.47× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 680.0 | 1.47× faster |
| Output reuse: clip | 512 × 3, float64 | 1,870.0 | 1,270.0 | 1.47× faster |
| integer floor divide | 1,024 elements, int64 | 1,262.8 | 857.4 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 2,000.0 | 1.48× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 725.0 | 490.0 | 1.48× faster |
| isfinite | 1,024 elements | 402.5 | 272.0 | 1.48× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 750.0 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| divmod | 1,024 elements | 5,412.4 | 3,655.9 | 1.48× faster |
| var | 3 elements | 4,788.0 | 3,218.5 | 1.49× faster |
| nvarray | 3 elements | 128.7 | 86.4 | 1.49× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 535.0 | 1.50× faster |
| operator.floordiv | 1,024 elements | 1,277.1 | 852.1 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 260.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,270.0 | 3,510.0 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 550.0 | 1.51× faster |
| iterable | 1,024 elements | 111.0 | 73.5 | 1.51× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 1,250.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,100.0 | 8,000.0 | 1.51× faster |
| integer mod | 1,024 elements, int64 | 1,617.4 | 1,068.4 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,850.0 | 1.51× faster |
| integer remainder | 1,024 elements, int64 | 1,622.6 | 1,068.7 | 1.52× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| random.rand | 1,024 elements | 3,743.0 | 2,460.0 | 1.52× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 685.0 | 450.0 | 1.52× faster |
| integer maximum | 1,024 elements, int64 | 431.2 | 283.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| integer divmod | 1,024 elements, int64 | 1,891.7 | 1,239.6 | 1.53× faster |
| operator.divmod | 1,024 elements | 2,001.3 | 1,311.4 | 1.53× faster |
| Array method: reshape | 3 elements | 179.4 | 117.5 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,700.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,520.0 | 4,915.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,887.5 | 1,886.7 | 1.53× faster |
| float64 | scalar 3 | 124.0 | 81.0 | 1.53× faster |
| iterable | 3 elements | 111.0 | 72.5 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 450.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 540.0 | 1.54× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| integer equal | 1,024 elements, int64 | 398.5 | 258.9 | 1.54× faster |
| frombuffer.writable | 1,024 elements | 188.0 | 122.0 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 810.0 | 1.54× faster |
| var | 1,024 elements | 5,699.0 | 3,691.5 | 1.54× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,250.0 | 3,400.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,130.0 | 730.0 | 1.55× faster |
| around.decimals | 1,024 elements | 2,146.0 | 1,385.5 | 1.55× faster |
| frombuffer.writable | 3 elements | 189.0 | 122.0 | 1.55× faster |
| empty | 1,024 elements | 157.0 | 101.3 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 1,890.0 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 690.0 | 445.0 | 1.55× faster |
| empty | 3 elements | 131.8 | 84.9 | 1.55× faster |
| integer operator.negative | 1,024 elements, int64 | 405.3 | 260.7 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 450.0 | 1.56× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 540.0 | 1.56× faster |
| Output reuse: right shift | 512 × 3, int64 | 840.0 | 540.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,750.0 | 2,400.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| indices | 32 × 32 | 2,362.5 | 1,508.5 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 401.2 | 255.5 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: subtract | 512 × 3, float64 | 700.0 | 445.0 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,734.1 | 1,100.0 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 380.0 | 1.58× faster |
| integer operator.greater | 1,024 elements, int64 | 421.0 | 266.5 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 360.0 | 1.58× faster |
| zeros | 3 elements | 136.2 | 86.0 | 1.58× faster |
| round.decimals | 1,024 elements | 2,184.0 | 1,378.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,400.0 | 3,400.0 | 1.59× faster |
| floor divide | 1,024 elements | 4,891.2 | 3,078.6 | 1.59× faster |
| Array protocol: unpickle | 3 int64 elements | 2,497.3 | 1,571.7 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 7,800.0 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,475.0 | 4,700.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,105.0 | 3,820.0 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 417.8 | 261.4 | 1.60× faster |
| where(condition): 1d | 8 elements | 320.0 | 200.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| vecdot | 1,024 elements | 848.0 | 530.0 | 1.60× faster |
| bincount | 3 elements | 254.5 | 159.0 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 429.6 | 267.6 | 1.61× faster |
| integer greater equal | 1,024 elements, int64 | 406.7 | 253.2 | 1.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,800.0 | 1.61× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 280.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,300.0 | 1.61× faster |
| less | 1,024 elements | 409.7 | 254.5 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 590.0 | 1.61× faster |
| integer minimum | 1,024 elements, int64 | 427.9 | 265.6 | 1.61× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| greater | 1,024 elements | 406.1 | 251.6 | 1.61× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 520.0 | 1.62× faster |
| equal | 1,024 elements | 410.1 | 253.6 | 1.62× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 7,600.0 | 1.62× faster |
| fromiter | 3 elements | 430.5 | 266.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,050.0 | 6,200.0 | 1.62× faster |
| fabs | 3 elements | 230.5 | 142.0 | 1.62× faster |
| Array method: copy | 1,024 elements | 326.0 | 200.7 | 1.62× faster |
| Array method: all | 1,024 elements | 777.9 | 478.9 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 6,400.0 | 1.62× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| logical not | 1,024 elements | 707.6 | 435.3 | 1.63× faster |
| less equal | 1,024 elements | 414.0 | 254.2 | 1.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,500.0 | 7,650.0 | 1.63× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,100.0 | 1.64× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| Array method: astype | 1,024 elements | 463.3 | 282.5 | 1.64× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,830.0 | 1,720.0 | 1.65× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,450.0 | 1.66× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,450.0 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 6,100.0 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 423.5 | 255.7 | 1.66× faster |
| mod | 1,024 elements | 4,911.1 | 2,964.7 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,099.5 | 6,700.0 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,525.0 | 920.0 | 1.66× faster |
| greater equal | 1,024 elements | 422.6 | 254.6 | 1.66× faster |
| array | 3 elements | 219.4 | 132.1 | 1.66× faster |
| copysign | 3 elements | 257.0 | 154.5 | 1.66× faster |
| integer less | 1,024 elements, int64 | 425.3 | 255.6 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| left shift | 1,024 elements | 509.8 | 305.4 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,150.0 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 425.8 | 254.2 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 443.5 | 264.7 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 1,850.0 | 1.68× faster |
| Output reuse: sqrt | 8 × 3, float64 | 285.0 | 170.0 | 1.68× faster |
| rad2deg | 3 elements | 215.6 | 128.6 | 1.68× faster |
| take | 1,024 elements | 1,395.5 | 832.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| remainder | 1,024 elements | 4,898.0 | 2,911.6 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 6,700.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| trunc | 3 elements | 246.5 | 146.0 | 1.69× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,100.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 760.0 | 450.0 | 1.69× faster |
| array split | 1,024 elements | 4,384.0 | 2,595.5 | 1.69× faster |
| Arguments: empty like shape | 8 × 3, float64 | 355.0 | 210.0 | 1.69× faster |
| integer abs | 1,024 elements, int64 | 455.5 | 269.3 | 1.69× faster |
| add | 3 elements | 243.8 | 144.1 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,320.0 | 780.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,100.0 | 650.0 | 1.69× faster |
| fmax | 3 elements | 267.5 | 158.0 | 1.69× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,270.0 | 750.0 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,350.0 | 6,700.0 | 1.69× faster |
| multiply | 3 elements | 245.2 | 144.5 | 1.70× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,200.0 | 6,600.0 | 1.70× faster |
| bitwise or | 1,024 elements | 499.1 | 293.9 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 850.0 | 500.0 | 1.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 4,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,500.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| degrees | 3 elements | 219.4 | 128.7 | 1.70× faster |
| Array method: copy | 3 elements | 172.2 | 101.0 | 1.70× faster |
| deg2rad | 3 elements | 230.1 | 134.8 | 1.71× faster |
| Array method: flatten | 1,024 elements | 326.5 | 190.9 | 1.71× faster |
| prod | 1,024 elements | 2,227.5 | 1,299.5 | 1.71× faster |
| power | 3 elements | 272.9 | 159.2 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 175.0 | 1.71× faster |
| square | 3 elements | 241.0 | 140.5 | 1.72× faster |
| pow | 3 elements | 262.3 | 152.9 | 1.72× faster |
| operator.xor | 1,024 elements | 497.9 | 290.2 | 1.72× faster |
| invert | 1,024 elements | 445.2 | 258.8 | 1.72× faster |
| operator.left shift | 1,024 elements | 553.5 | 321.0 | 1.72× faster |
| bitwise not | 1,024 elements | 448.6 | 259.8 | 1.73× faster |
| integer absolute | 1,024 elements, int64 | 443.5 | 256.3 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 335.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 3,000.0 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.9 | 280.8 | 1.73× faster |
| subtract | 3 elements | 248.2 | 143.0 | 1.74× faster |
| radians | 3 elements | 226.2 | 130.3 | 1.74× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,135.0 | 4,110.0 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| bitwise invert | 1,024 elements | 449.5 | 258.3 | 1.74× faster |
| atleast 2d | 1,024 elements | 382.0 | 219.5 | 1.74× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.7 | 365.4 | 1.74× faster |
| integer add | 1,024 elements, int64 | 474.3 | 272.1 | 1.74× faster |
| Array method: flatten | 3 elements | 186.4 | 106.9 | 1.74× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 475.0 | 1.75× faster |
| integer operator.less equal | 1,024 elements, int64 | 448.4 | 256.4 | 1.75× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 1,800.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,450.0 | 1,400.0 | 1.75× faster |
| fmin | 3 elements | 271.0 | 154.5 | 1.75× faster |
| integer multiply | 1,024 elements, int64 | 618.4 | 351.5 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,350.0 | 1,900.0 | 1.76× faster |
| integer operator.add | 1,024 elements, int64 | 480.6 | 272.5 | 1.76× faster |
| integer subtract | 1,024 elements, int64 | 502.9 | 285.0 | 1.76× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 499.9 | 283.1 | 1.77× faster |
| not equal | 1,024 elements | 446.0 | 252.3 | 1.77× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 650.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| mod | 3 elements | 261.8 | 147.5 | 1.77× faster |
| remainder | 3 elements | 262.2 | 147.6 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| arcsinh | 3 elements | 257.0 | 144.5 | 1.78× faster |
| bitwise xor | 1,024 elements | 494.9 | 277.6 | 1.78× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.2 | 254.4 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,025.0 | 1,130.0 | 1.79× faster |
| diagonal | 32 × 32 | 504.5 | 281.0 | 1.80× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 395.0 | 220.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| diagonal | 1 × 3 | 504.0 | 280.0 | 1.80× faster |
| integer operator.invert | 1,024 elements, int64 | 462.8 | 256.9 | 1.80× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 605.0 | 1.80× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: ceil | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,300.0 | 8,990.0 | 1.81× faster |
| ndim | 1,024 elements | 160.5 | 88.5 | 1.81× faster |
| bitwise and | 1,024 elements | 510.7 | 281.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,900.0 | 1.82× faster |
| atleast 2d | 3 elements | 386.0 | 212.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,750.0 | 1.82× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| argmin | 1,024 elements | 1,064.0 | 583.5 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 230.0 | 1.83× faster |
| ndim | 3 elements | 160.0 | 87.5 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 485.0 | 1.84× faster |
| integer operator.absolute | 1,024 elements, int64 | 468.8 | 255.0 | 1.84× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| log10 | 3 elements | 243.0 | 132.0 | 1.84× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 538.4 | 292.3 | 1.84× faster |
| Output reuse: isnan | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 200.0 | 1.85× faster |
| rint | 3 elements | 230.5 | 124.5 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 270.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,150.0 | 1,700.0 | 1.85× faster |
| random.uniform | 1,024 elements | 4,743.0 | 2,559.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| frombuffer | 3 elements | 223.5 | 120.0 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,845.0 | 16,010.0 | 1.86× faster |
| sinh | 3 elements | 261.0 | 140.0 | 1.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,899.5 | 3,700.0 | 1.86× faster |
| frombuffer | 1,024 elements | 224.0 | 120.0 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,900.0 | 1.87× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,462.7 | 2,387.5 | 1.87× faster |
| unique: return counts | 512 elements | 7,145.0 | 3,820.0 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 278.6 | 148.9 | 1.87× faster |
| arcsin | 3 elements | 242.5 | 129.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,890.0 | 4,200.0 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 6,600.0 | 1.88× faster |
| 2D vector subtraction | pre-existing rows | 277.6 | 147.6 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,300.0 | 1.89× faster |
| Arguments: take wrap | 8 × 3, float64 | 850.0 | 450.0 | 1.89× faster |
| arctan | 3 elements | 239.0 | 126.5 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,800.0 | 1.89× faster |
| log | 3 elements | 236.0 | 124.5 | 1.90× faster |
| log1p | 3 elements | 247.5 | 130.5 | 1.90× faster |
| split | 1,024 elements | 4,982.0 | 2,622.5 | 1.90× faster |
| 2D vector component-wise multiplication | pre-existing rows | 283.3 | 148.9 | 1.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,750.0 | 6,700.0 | 1.90× faster |
| logical or | 1,024 elements | 784.2 | 411.9 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| expm1 | 3 elements | 244.5 | 128.0 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,800.0 | 6,700.0 | 1.91× faster |
| signbit | 1,024 elements | 363.5 | 190.0 | 1.91× faster |
| log2 | 3 elements | 240.5 | 125.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 575.0 | 300.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,250.0 | 1.92× faster |
| empty like | 3 elements | 216.0 | 112.5 | 1.92× faster |
| array split | 3 elements | 3,830.5 | 1,992.5 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: greater equal | 512 × 3, float64 | 635.0 | 330.0 | 1.92× faster |
| 3D vector addition | pre-existing rows | 285.2 | 148.2 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 520.0 | 270.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 6,200.0 | 1.94× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,600.0 | 1.94× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,221.1 | 629.1 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 6,200.0 | 1.94× faster |
| divide | 3 elements | 236.0 | 121.0 | 1.95× faster |
| logical or | 3 elements | 245.9 | 126.0 | 1.95× faster |
| exp | 3 elements | 242.0 | 124.0 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| integer pow | 1,024 elements, int64 | 1,478.4 | 756.9 | 1.95× faster |
| integer divmod | 3 elements, int64 | 538.2 | 275.5 | 1.95× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| interp.periodic | 1,024 elements | 25,070.0 | 12,772.0 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,566.0 | 797.8 | 1.96× faster |
| signbit | 3 elements | 240.5 | 122.5 | 1.96× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,950.0 | 1,500.0 | 1.97× faster |
| copy | 1,024 elements | 480.5 | 243.5 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 236.5 | 119.5 | 1.98× faster |
| integer divide | 1,024 elements, int64 | 1,223.2 | 617.5 | 1.98× faster |
| arctan2 | 3 elements | 257.2 | 129.8 | 1.98× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.8 | 142.5 | 1.98× faster |
| true divide | 3 elements | 249.5 | 125.6 | 1.99× faster |
| fmin.different | 3 elements | 240.0 | 120.5 | 1.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 500.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| floor divide | 3 elements | 252.3 | 126.0 | 2.00× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,320.0 | 15,140.0 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,504.9 | 15,190.0 | 2.01× faster |
| logical xor | 3 elements | 244.1 | 121.3 | 2.01× faster |
| arange | 3 elements | 273.7 | 136.0 | 2.01× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,300.0 | 6,600.0 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,600.0 | 2.02× faster |
| operator.divmod | 3 elements | 568.7 | 281.7 | 2.02× faster |
| isinf | 3 elements | 248.5 | 123.0 | 2.02× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 1,260.0 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,210.4 | 597.7 | 2.03× faster |
| integer operator.power | 1,024 elements, int64 | 1,549.8 | 763.3 | 2.03× faster |
| copy | 3 elements | 314.0 | 154.5 | 2.03× faster |
| isnan | 3 elements | 251.0 | 123.5 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,700.0 | 5,750.0 | 2.03× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 250.0 | 2.04× faster |
| isfinite | 3 elements | 250.0 | 122.5 | 2.04× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,050.0 | 5,900.0 | 2.04× faster |
| normalize | 1,024 elements | 1,875.6 | 918.3 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 4,109.2 | 2,010.0 | 2.04× faster |
| Array method: astype | 3 elements | 225.0 | 109.9 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,239.9 | 15,200.0 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,250.0 | 7,400.0 | 2.06× faster |
| empty like | 1,024 elements | 237.0 | 115.0 | 2.06× faster |
| 2D vector addition | pre-existing rows | 287.5 | 139.1 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,600.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,800.0 | 2,800.0 | 2.07× faster |
| Output reuse: take | 512 × 3, float64 | 2,030.0 | 980.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 242.9 | 116.5 | 2.08× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,920.0 | 920.0 | 2.09× faster |
| bitwise and | 3 elements | 244.9 | 117.3 | 2.09× faster |
| split | 3 elements | 4,331.0 | 2,072.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| bitwise or | 3 elements | 240.5 | 115.0 | 2.09× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,290.0 | 614.3 | 2.10× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 300.0 | 2.10× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,095.0 | 2.10× faster |
| ceil | 3 elements | 218.5 | 103.9 | 2.10× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.0 | 330.0 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,295.0 | 610.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 850.0 | 400.0 | 2.12× faster |
| in-place bitwise and | 3 elements | 850.0 | 400.0 | 2.12× faster |
| in-place bitwise or | 3 elements | 850.0 | 400.0 | 2.12× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 200.0 | 2.12× faster |
| integer floor divide | 3 elements, int64 | 252.5 | 118.6 | 2.13× faster |
| size | 1,024 elements | 197.0 | 92.5 | 2.13× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,050.0 | 1,900.0 | 2.13× faster |
| isscalar | 1,024 elements | 529.5 | 247.5 | 2.14× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 500.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,350.0 | 2.15× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| size | 3 elements | 200.0 | 93.0 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 3,300.0 | 2.15× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| maximum | 3 elements | 259.8 | 120.4 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| arccos | 3 elements | 220.2 | 102.0 | 2.16× faster |
| hypot | 3 elements | 243.9 | 112.8 | 2.16× faster |
| integer less | 3 elements, int64 | 242.4 | 111.9 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| isscalar | 3 elements | 530.0 | 244.0 | 2.17× faster |
| integer greater equal | 3 elements, int64 | 243.5 | 112.1 | 2.17× faster |
| minimum | 3 elements | 245.8 | 113.0 | 2.18× faster |
| integer less equal | 3 elements, int64 | 241.5 | 111.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| where | 1,024 elements | 1,118.7 | 513.1 | 2.18× faster |
| integer equal | 3 elements, int64 | 255.0 | 116.9 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 550.0 | 2.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 820.0 | 2.18× faster |
| Output reuse: stack | 512 × 3, float64 | 4,740.0 | 2,170.0 | 2.18× faster |
| not equal | 3 elements | 249.8 | 114.3 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,450.0 | 7,050.0 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 2,050.0 | 2.20× faster |
| Output reuse: hypot | 8 × 3, float64 | 505.0 | 230.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| left shift | 3 elements | 243.6 | 110.7 | 2.20× faster |
| integer power | 3 elements, int64 | 239.5 | 108.8 | 2.20× faster |
| bitwise invert | 3 elements | 214.0 | 97.2 | 2.20× faster |
| right shift | 3 elements | 244.7 | 111.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 195.0 | 2.21× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| greater | 3 elements | 249.1 | 112.6 | 2.21× faster |
| less equal | 3 elements | 248.3 | 112.2 | 2.21× faster |
| integer not equal | 3 elements, int64 | 250.7 | 113.1 | 2.22× faster |
| less | 3 elements | 248.9 | 112.2 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 7,100.0 | 2.23× faster |
| integer pow | 3 elements, int64 | 240.1 | 107.8 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,750.0 | 2.23× faster |
| integer mod | 3 elements, int64 | 239.2 | 106.8 | 2.24× faster |
| 3D vector component-wise division | pre-existing rows | 274.9 | 122.5 | 2.24× faster |
| integer remainder | 3 elements, int64 | 239.9 | 106.9 | 2.24× faster |
| greater equal | 3 elements | 251.1 | 111.7 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| in-place bitwise xor | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer subtract | 3 elements, int64 | 245.2 | 108.9 | 2.25× faster |
| cos | 3 elements | 220.8 | 97.9 | 2.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,050.0 | 7,100.0 | 2.26× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,595.0 | 705.0 | 2.26× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| bitwise xor | 3 elements | 253.4 | 111.8 | 2.27× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,220.0 | 2.27× faster |
| equal | 3 elements | 253.7 | 111.1 | 2.28× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,325.0 | 580.0 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 372.8 | 163.0 | 2.29× faster |
| copysign | 1,024 elements | 728.5 | 318.5 | 2.29× faster |
| integer positive | 3 elements, int64 | 216.7 | 94.6 | 2.29× faster |
| logical not | 3 elements | 219.8 | 95.8 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,400.0 | 2.30× faster |
| vstack | 1,024 elements | 1,617.5 | 704.0 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 670.0 | 2.30× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,150.0 | 500.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| logical and | 3 elements | 266.2 | 115.5 | 2.30× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 5,500.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| bitwise not | 3 elements | 213.3 | 92.2 | 2.31× faster |
| column stack | 3 elements | 1,134.0 | 489.5 | 2.32× faster |
| floor | 3 elements | 230.7 | 99.5 | 2.32× faster |
| invert | 3 elements | 213.7 | 92.1 | 2.32× faster |
| integer add | 3 elements, int64 | 254.4 | 109.6 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 276.4 | 119.0 | 2.32× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 5,450.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 450.0 | 2.33× faster |
| integer negative | 3 elements, int64 | 217.1 | 93.0 | 2.33× faster |
| tan | 3 elements | 231.0 | 98.9 | 2.34× faster |
| sin | 3 elements | 232.3 | 99.2 | 2.34× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,650.0 | 5,400.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,000.0 | 2.35× faster |
| integer maximum | 3 elements, int64 | 241.9 | 102.9 | 2.35× faster |
| integer operator.not equal | 3 elements, int64 | 268.1 | 114.0 | 2.35× faster |
| integer operator.less equal | 3 elements, int64 | 276.6 | 117.6 | 2.35× faster |
| integer operator.greater equal | 3 elements, int64 | 264.4 | 112.2 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 425.0 | 180.0 | 2.36× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 470.0 | 2.36× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 550.0 | 2.36× faster |
| repeat | 1,024 elements | 1,878.0 | 793.5 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,350.0 | 2.37× faster |
| positive | 3 elements | 221.1 | 93.2 | 2.37× faster |
| integer positive | 1,024 elements, int64 | 438.0 | 184.6 | 2.37× faster |
| 2D vector component-wise division | pre-existing rows | 272.3 | 114.7 | 2.37× faster |
| integer minimum | 3 elements, int64 | 251.8 | 106.0 | 2.38× faster |
| integer operator.greater | 3 elements, int64 | 267.9 | 112.7 | 2.38× faster |
| operator.left shift | 3 elements | 276.1 | 115.9 | 2.38× faster |
| integer multiply | 3 elements, int64 | 252.6 | 106.0 | 2.38× faster |
| sign | 3 elements | 223.4 | 93.7 | 2.38× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,075.0 | 870.0 | 2.39× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 310.0 | 2.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.8 | 113.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,475.0 | 2.40× faster |
| integer operator.remainder | 3 elements, int64 | 259.5 | 108.1 | 2.40× faster |
| integer absolute | 3 elements, int64 | 220.4 | 91.6 | 2.41× faster |
| unravel index | 3 elements | 514.0 | 213.5 | 2.41× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,215.0 | 920.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,100.0 | 2.41× faster |
| integer abs | 3 elements, int64 | 219.5 | 91.0 | 2.41× faster |
| operator.floordiv | 3 elements | 267.0 | 110.5 | 2.42× faster |
| integer operator.equal | 3 elements, int64 | 272.8 | 112.9 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| Output reuse: equal | 8 × 3, float64 | 435.0 | 180.0 | 2.42× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| result type | 3 elements | 174.9 | 72.1 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| diag | 32 elements | 975.0 | 399.5 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,490.0 | 1,020.0 | 2.44× faster |
| result type | 1,024 elements | 175.6 | 71.9 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| integer operator.positive | 1,024 elements, int64 | 464.3 | 189.5 | 2.45× faster |
| integer operator.bitwise or | 3 elements, int64 | 271.1 | 110.6 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,145.0 | 3,720.5 | 2.46× faster |
| nonzero | 3 elements | 437.0 | 177.5 | 2.46× faster |
| integer operator.power | 3 elements, int64 | 263.2 | 106.8 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,800.0 | 3,950.0 | 2.48× faster |
| column stack | 1,024 elements | 2,088.0 | 839.5 | 2.49× faster |
| negative | 3 elements | 219.3 | 88.1 | 2.49× faster |
| sqrt | 3 elements | 224.6 | 90.2 | 2.49× faster |
| around.decimals | 3 elements | 1,552.0 | 623.0 | 2.49× faster |
| bool | scalar 3 | 184.5 | 74.0 | 2.49× faster |
| Arguments: unique equal nan | 512 elements | 6,970.0 | 2,795.0 | 2.49× faster |
| Array method: max | 3 elements | 361.1 | 144.8 | 2.49× faster |
| array equiv | 1,024 elements | 1,281.5 | 513.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| Array method: prod | 3 elements | 451.0 | 179.5 | 2.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 680.0 | 2.51× faster |
| bool | scalar 1,024 | 187.0 | 74.0 | 2.53× faster |
| integer operator.add | 3 elements, int64 | 273.3 | 108.1 | 2.53× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,435.0 | 2.53× faster |
| vstack | 3 elements | 1,250.0 | 494.0 | 2.53× faster |
| array equal | 1,024 elements | 1,107.5 | 437.5 | 2.53× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 410.0 | 2.54× faster |
| full | 1,024 elements | 708.5 | 279.0 | 2.54× faster |
| operator.right shift | 3 elements | 279.7 | 110.0 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| unravel index | 1,024 elements | 1,819.5 | 712.5 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| operator.xor | 3 elements | 280.5 | 109.7 | 2.56× faster |
| absolute | 3 elements | 223.4 | 87.3 | 2.56× faster |
| Arguments: tobytes order | 512 × 3, float64 | 845.0 | 330.0 | 2.56× faster |
| integer operator.positive | 3 elements, int64 | 232.1 | 90.6 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 235.4 | 91.8 | 2.56× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,100.0 | 2.59× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,045.0 | 3,105.0 | 2.59× faster |
| diag | 3 elements | 760.5 | 293.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,150.0 | 3,900.0 | 2.60× faster |
| reshape | 1,024 elements | 507.0 | 194.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,200.0 | 3,900.0 | 2.62× faster |
| Output reuse: greater | 8 × 3, float64 | 445.0 | 170.0 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 234.6 | 89.6 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,600.0 | 610.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,330.0 | 1,650.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,050.0 | 400.0 | 2.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 475.0 | 2.63× faster |
| shape | 3 elements | 183.0 | 69.5 | 2.63× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| squared distance | 1,024 elements | 1,272.4 | 482.6 | 2.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 700.0 | 2.64× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,190.0 | 450.0 | 2.64× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| integer operator.multiply | 3 elements, int64 | 274.7 | 103.5 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,050.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,760.0 | 660.0 | 2.67× faster |
| Array method: min | 3 elements | 377.7 | 141.3 | 2.67× faster |
| abs | 3 elements | 234.8 | 87.8 | 2.67× faster |
| transpose | 1 × 3 | 309.5 | 115.5 | 2.68× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,100.0 | 2.68× faster |
| transpose | 16 × 64 | 312.5 | 116.5 | 2.68× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 175.0 | 2.69× faster |
| 3D vector absolute value | pre-existing rows | 236.7 | 88.1 | 2.69× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,150.0 | 2.70× faster |
| integer operator.subtract | 3 elements, int64 | 280.0 | 103.8 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 300.0 | 2.70× faster |
| integer operator.absolute | 3 elements, int64 | 237.0 | 87.6 | 2.71× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| eye | 2 × 2 | 738.5 | 272.5 | 2.71× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,800.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,635.0 | 600.0 | 2.72× faster |
| 2D vector absolute value | pre-existing rows | 238.3 | 87.4 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,650.0 | 2.73× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 3D vector unary plus | pre-existing rows | 248.3 | 91.0 | 2.73× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 950.0 | 2.74× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,055.0 | 750.0 | 2.74× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 780.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,550.0 | 1,650.0 | 2.76× faster |
| eye | 32 × 32 | 1,007.0 | 365.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| array equiv | 3 elements | 1,022.0 | 367.0 | 2.78× faster |
| 2D vector unary plus | pre-existing rows | 251.2 | 90.2 | 2.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| Array method: any | 3 elements | 729.5 | 261.0 | 2.80× faster |
| full like | 1,024 elements | 869.5 | 311.0 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 690.0 | 2.80× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 522.0 | 186.5 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,820.0 | 650.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| nonzero | 1,024 elements | 2,407.0 | 858.5 | 2.80× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 800.0 | 2.81× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,180.0 | 420.0 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 280.0 | 2.82× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,150.0 | 760.0 | 2.83× faster |
| outer | 1,024 elements | 6,490.5 | 2,292.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: index range | 512 × 3, float64 | 17,950.0 | 6,320.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,500.0 | 4,400.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,400.0 | 2.84× faster |
| ones | 1,024 elements | 781.2 | 274.9 | 2.84× faster |
| Arguments: interp period | 512 elements | 9,610.0 | 3,380.0 | 2.84× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| count nonzero | 3 elements | 241.0 | 84.0 | 2.87× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,640.0 | 570.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,050.0 | 2,100.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,700.0 | 4,400.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| diff | 1,024 elements | 1,614.5 | 557.5 | 2.90× faster |
| Arguments: reshape copy | 8 × 3, float64 | 840.0 | 290.0 | 2.90× faster |
| int64 | scalar 1,024 | 211.5 | 73.0 | 2.90× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,160.0 | 400.0 | 2.90× faster |
| trace | 32 × 32 | 790.5 | 272.5 | 2.90× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,190.0 | 410.0 | 2.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,200.0 | 4,200.0 | 2.90× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,155.0 | 1,430.0 | 2.91× faster |
| 3D vector negation | pre-existing rows | 253.0 | 86.9 | 2.91× faster |
| all | 1,024 elements | 1,290.1 | 443.1 | 2.91× faster |
| nanmin | 1,024 elements, finite/NaN | 1,793.5 | 615.5 | 2.91× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| intp | scalar 3 | 212.0 | 72.5 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,050.0 | 700.0 | 2.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,050.0 | 700.0 | 2.93× faster |
| int64 | scalar 3 | 211.0 | 72.0 | 2.93× faster |
| Output reuse: sum | 512 × 3, float64 | 4,985.0 | 1,700.0 | 2.93× faster |
| intp | scalar 1,024 | 213.0 | 72.5 | 2.94× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| 2D vector negation | pre-existing rows | 254.5 | 86.3 | 2.95× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 309.0 | 104.5 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,950.0 | 2,350.0 | 2.96× faster |
| interp.unordered | 1,024 elements | 40,439.0 | 13,617.5 | 2.97× faster |
| sort | 3 elements, non-monotonic | 572.0 | 192.5 | 2.97× faster |
| flatnonzero | 1,024 elements | 2,772.5 | 929.0 | 2.98× faster |
| fliplr | 1,024 elements | 278.5 | 93.0 | 2.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| clip | 1,024 elements | 1,735.1 | 577.0 | 3.01× faster |
| frombuffer.offset | 1,024 elements | 410.0 | 136.0 | 3.01× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,527.0 | 7,135.6 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,425.0 | 470.0 | 3.03× faster |
| fliplr | 3 elements | 282.0 | 93.0 | 3.03× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,055.0 | 4,960.0 | 3.04× faster |
| moveaxis | 1 × 3 | 2,110.0 | 694.5 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 950.0 | 3.05× faster |
| Array method: sum | 1,024 elements | 538.9 | 176.3 | 3.06× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 730.0 | 3.07× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| trace | 1 × 3 | 799.0 | 260.0 | 3.07× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 540.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Array protocol: iter | 1,024 int64 elements | 22,672.0 | 7,360.5 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| frombuffer.offset | 3 elements | 421.5 | 136.5 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| array equal | 3 elements | 858.0 | 276.5 | 3.10× faster |
| isneginf | 1,024 elements | 1,163.5 | 374.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,125.0 | 680.0 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 3,460.0 | 1,100.0 | 3.15× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,300.0 | 730.0 | 3.15× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 650.0 | 3.15× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| random.randint | 1,024 elements | 8,742.0 | 2,766.5 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| reshape | 3 elements | 559.0 | 176.0 | 3.18× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| flatnonzero | 3 elements | 782.0 | 245.5 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| stack | 1,024 elements | 1,832.8 | 573.7 | 3.19× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,950.0 | 610.0 | 3.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,050.0 | 2,200.0 | 3.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 190.0 | 3.21× faster |
| Output reuse: std | 512 × 3, float64 | 15,655.0 | 4,870.0 | 3.21× faster |
| divmod | 3 elements | 555.6 | 172.6 | 3.22× faster |
| Array protocol: iter | 3 int64 elements | 471.3 | 146.3 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 4,900.0 | 3.22× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 465.0 | 3.23× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,100.0 | 3.23× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,215.0 | 685.0 | 3.23× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 800.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,600.0 | 4,800.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,350.0 | 3.26× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,100.0 | 3.26× faster |
| round | 1,024 elements | 842.4 | 257.5 | 3.27× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,866.0 | 5,456.2 | 3.27× faster |
| broadcast arrays | 1,024 elements | 901.5 | 274.5 | 3.28× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,950.0 | 1,200.0 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 4,800.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,300.0 | 3.30× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,885.0 | 570.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| nanmax | 1,024 elements, finite/NaN | 2,039.0 | 616.0 | 3.31× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,555.0 | 4,680.0 | 3.32× faster |
| positive | 1,024 elements | 610.4 | 183.6 | 3.32× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,650.0 | 2,000.0 | 3.33× faster |
| broadcast arrays | 3 elements | 921.0 | 276.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,350.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: std correction | 512 × 3, float64 | 15,585.0 | 4,675.0 | 3.33× faster |
| matmul | 1,024 elements | 896.4 | 267.8 | 3.35× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 230.0 | 3.35× faster |
| cumprod | 1,024 elements | 4,383.5 | 1,304.2 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,050.0 | 3.37× faster |
| random.rand | 3 elements | 431.0 | 128.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| Array method: any | 1,024 elements | 871.5 | 257.0 | 3.39× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 530.0 | 3.40× faster |
| Arguments: index range | 8 × 3, float64 | 1,530.0 | 450.0 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 502.6 | 147.7 | 3.40× faster |
| round.decimals | 3 elements | 2,124.5 | 624.0 | 3.40× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 1,950.0 | 3.41× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,400.0 | 4,800.0 | 3.42× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.0 | 710.0 | 3.42× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,020.0 | 590.0 | 3.42× faster |
| around | 1,024 elements | 964.0 | 281.0 | 3.43× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 530.7 | 153.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 1,900.0 | 3.47× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 590.0 | 3.47× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 610.0 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,100.0 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,915.0 | 550.0 | 3.48× faster |
| identity | 32 × 32 | 1,375.5 | 394.5 | 3.49× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,200.0 | 3.50× faster |
| Array method: sum | 3 elements | 390.1 | 111.1 | 3.51× faster |
| distance | 1,024 elements | 1,830.6 | 521.2 | 3.51× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,050.0 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,100.0 | 3.52× faster |
| take | 3 elements | 662.0 | 187.5 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| vecdot | 3 elements | 408.0 | 115.0 | 3.55× faster |
| determinant | 32 × 32 | 6,283.9 | 1,770.6 | 3.55× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,775.0 | 500.0 | 3.55× faster |
| ones like | 1,024 elements | 1,016.0 | 286.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,850.0 | 2,200.0 | 3.57× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,500.0 | 2,100.0 | 3.57× faster |
| meshgrid | two 32-element vectors | 7,883.5 | 2,207.0 | 3.57× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,150.0 | 600.0 | 3.58× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 512.1 | 142.9 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| stack | 3 elements | 1,365.2 | 380.2 | 3.59× faster |
| moveaxis | 16 × 64 | 2,108.5 | 587.0 | 3.59× faster |
| matmul | 3 elements | 484.4 | 134.8 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.8 | 143.2 | 3.62× faster |
| linalg.det | 32 × 32 | 6,389.9 | 1,766.2 | 3.62× faster |
| Output reuse: mean | 512 × 3, float64 | 6,220.0 | 1,710.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.4 | 139.5 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 1,000.0 | 3.65× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 554.3 | 151.8 | 3.65× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| linspace: dtype=int64 | 512 samples | 4,230.0 | 1,150.0 | 3.68× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,110.0 | 300.0 | 3.70× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 280.0 | 3.71× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Arguments: searchsorted right | 512 elements | 820.0 | 220.0 | 3.73× faster |
| diff | 3 elements | 1,578.5 | 423.0 | 3.73× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 530.1 | 141.9 | 3.74× faster |
| operator.matmul | 1,024 elements | 885.5 | 237.0 | 3.74× faster |
| rollaxis | 1 × 3 | 497.0 | 133.0 | 3.74× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,909.9 | 1,580.0 | 3.74× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 553.1 | 147.7 | 3.74× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.6 | 139.0 | 3.75× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 526.6 | 140.6 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 200.0 | 3.75× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 534.1 | 142.4 | 3.75× faster |
| rollaxis | 16 × 64 | 501.5 | 133.5 | 3.76× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 519.6 | 138.2 | 3.76× faster |
| identity | 2 × 2 | 1,112.0 | 295.5 | 3.76× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,700.0 | 3.76× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 900.0 | 3.78× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 1,800.0 | 3.78× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| ix  | 1,024 elements | 1,663.9 | 439.0 | 3.79× faster |
| Arguments: full like shape | 8 × 3, float64 | 910.0 | 240.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 450.0 | 3.80× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.5 | 133.9 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| broadcast shapes | 3 elements | 896.0 | 235.0 | 3.81× faster |
| 3D vector addition | indexed row, tuple as right operand | 519.5 | 136.2 | 3.81× faster |
| integer operator.matmul | 3 elements, int64 | 462.9 | 121.3 | 3.82× faster |
| ravel multi index | 3 elements | 656.5 | 171.5 | 3.83× faster |
| broadcast shapes | 1,024 elements | 900.0 | 234.5 | 3.84× faster |
| dot | 1,024 elements | 834.9 | 217.1 | 3.85× faster |
| 2D vector addition | existing row, tuple as left operand | 426.9 | 110.6 | 3.86× faster |
| hstack | 1,024 elements | 1,360.2 | 352.0 | 3.86× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,860.0 | 740.0 | 3.86× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 790.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 930.0 | 240.0 | 3.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,930.0 | 755.0 | 3.88× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 554.8 | 142.8 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| squared length | 1,024 elements | 823.0 | 210.9 | 3.90× faster |
| 3D vector addition | indexed row, tuple as left operand | 551.4 | 140.7 | 3.92× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,100.0 | 535.0 | 3.93× faster |
| isposinf | 1,024 elements | 1,479.0 | 376.0 | 3.93× faster |
| inner | 1,024 elements | 912.5 | 231.5 | 3.94× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,100.0 | 7,375.0 | 3.95× faster |
| linspace: dtype=bool | 512 samples | 3,775.0 | 955.0 | 3.95× faster |
| Arguments: ones like shape | 8 × 3, float64 | 930.0 | 235.0 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 424.9 | 106.8 | 3.98× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 600.0 | 4.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,360.0 | 340.0 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 439.8 | 109.3 | 4.02× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,255.0 | 4,030.0 | 4.03× faster |
| ix  | 3 elements | 1,696.3 | 419.8 | 4.04× faster |
| 2D vector subtraction | existing row, tuple as left operand | 436.7 | 107.8 | 4.05× faster |
| radians | 1,024 elements | 1,189.8 | 292.4 | 4.07× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,990.0 | 1,225.0 | 4.07× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 421.9 | 103.5 | 4.08× faster |
| Output reuse: var | 512 × 3, float64 | 15,050.0 | 3,680.0 | 4.09× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 440.0 | 4.09× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,505.0 | 3,545.0 | 4.09× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,455.0 | 2,310.0 | 4.09× faster |
| where | 3 elements | 488.8 | 119.4 | 4.09× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,365.0 | 1,310.0 | 4.10× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,000.0 | 1,220.0 | 4.10× faster |
| 2D vector addition | existing row, tuple as right operand | 445.6 | 108.4 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| expand dims | 1,024 elements | 1,184.0 | 288.0 | 4.11× faster |
| 3D vector subtraction | existing row, tuple as left operand | 449.7 | 108.9 | 4.13× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 457.0 | 110.5 | 4.14× faster |
| Output reuse: amax | 512 × 3, float64 | 8,915.0 | 2,150.0 | 4.15× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 330.0 | 4.15× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,990.0 | 960.0 | 4.16× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 468.5 | 112.6 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 438.7 | 105.2 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 435.2 | 104.1 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| broadcast to | 1,024 elements | 1,626.0 | 388.0 | 4.19× faster |
| full like | 3 elements | 612.0 | 146.0 | 4.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 1,500.0 | 4.20× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,860.0 | 680.0 | 4.21× faster |
| broadcast to | 3 elements | 1,627.0 | 386.0 | 4.22× faster |
| full | 3 elements | 479.0 | 113.5 | 4.22× faster |
| 3D vector addition | existing row, tuple as left operand | 449.9 | 106.6 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 315.0 | 4.22× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,040.0 | 950.0 | 4.25× faster |
| 3D vector addition | existing row, tuple as right operand | 442.1 | 103.9 | 4.26× faster |
| expand dims | 3 elements | 1,222.0 | 287.0 | 4.26× faster |
| deg2rad | 1,024 elements | 1,243.3 | 291.4 | 4.27× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.5 | 104.8 | 4.28× faster |
| Array method: all | 3 elements | 619.8 | 144.5 | 4.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,270.0 | 3,315.0 | 4.30× faster |
| Arguments: var correction | 512 × 3, float64 | 14,380.0 | 3,340.0 | 4.31× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,255.0 | 6,970.0 | 4.34× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.2 | 106.0 | 4.37× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,325.0 | 760.0 | 4.38× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,775.0 | 1,320.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 468.3 | 106.8 | 4.38× faster |
| integer true divide | 3 elements, int64 | 521.1 | 118.8 | 4.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,285.0 | 5,985.0 | 4.39× faster |
| operator.matmul | 3 elements | 437.5 | 99.5 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,870.0 | 650.0 | 4.42× faster |
| cumsum | 1,024 elements | 4,471.5 | 1,012.5 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| unique: return index | 512 elements | 8,559.9 | 1,910.0 | 4.48× faster |
| integer divide | 3 elements, int64 | 535.2 | 119.3 | 4.49× faster |
| interp.periodic | 3 elements | 6,619.5 | 1,475.0 | 4.49× faster |
| interp | 3 elements | 559.0 | 124.5 | 4.49× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 970.0 | 4.49× faster |
| integer operator.true divide | 3 elements, int64 | 541.9 | 119.9 | 4.52× faster |
| zeros like: dtype=bool | 8 elements | 860.0 | 190.0 | 4.53× faster |
| 2D vector cross product | pre-existing rows | 346.9 | 76.6 | 4.53× faster |
| interp.unordered | 3 elements | 560.5 | 123.5 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,000.0 | 5,945.0 | 4.54× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 390.0 | 4.56× faster |
| linspace: endpoint=False | 512 samples | 2,840.0 | 620.0 | 4.58× faster |
| std | 1,024 elements | 5,997.5 | 1,297.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| meshgrid | two 3-element vectors | 7,272.5 | 1,572.0 | 4.63× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 1,020.0 | 4.63× faster |
| 3D vector dot product | pre-existing rows | 356.3 | 76.7 | 4.65× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,420.0 | 1,595.0 | 4.65× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 500.0 | 4.68× faster |
| zeros like: dtype=int | 8 elements | 845.0 | 180.0 | 4.69× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,450.0 | 520.0 | 4.71× faster |
| argwhere | 1,024 elements | 3,482.0 | 737.2 | 4.72× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: prod | 512 × 3, float64 | 4,525.0 | 950.0 | 4.76× faster |
| rad2deg | 1,024 elements | 1,188.3 | 249.2 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| Array method: mean | 1,024 elements | 1,580.0 | 330.0 | 4.79× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 2,300.0 | 4.80× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 800.0 | 4.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,540.0 | 320.0 | 4.81× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,695.0 | 975.0 | 4.82× faster |
| zeros like: dtype=bool | 512 elements | 920.0 | 190.0 | 4.84× faster |
| 2D vector dot product | pre-existing rows | 353.3 | 72.8 | 4.85× faster |
| inner | 3 elements | 469.0 | 96.0 | 4.89× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,839.9 | 5,280.0 | 4.89× faster |
| repeat | 3 elements | 692.5 | 141.5 | 4.89× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 360.0 | 4.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,010.0 | 5,805.0 | 5.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 170.0 | 5.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,574.9 | 5,510.0 | 5.00× faster |
| cross | 1,024 × 3 | 16,345.0 | 3,259.2 | 5.02× faster |
| degrees | 1,024 elements | 1,245.7 | 247.6 | 5.03× faster |
| dot | 3 elements | 387.4 | 76.9 | 5.04× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,105.0 | 1,010.0 | 5.05× faster |
| array | 1,024 elements | 20,275.0 | 3,996.7 | 5.07× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,025.0 | 5,510.0 | 5.09× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,005.0 | 5,280.0 | 5.11× faster |
| zeros like: dtype=float | 8 elements | 870.0 | 170.0 | 5.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 200.0 | 5.20× faster |
| 3D vector squared length | pre-existing rows | 382.6 | 73.0 | 5.24× faster |
| zeros like: dtype=int | 512 elements | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,985.0 | 1,700.0 | 5.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,764.9 | 5,240.0 | 5.30× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,455.0 | 4,980.0 | 5.31× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,010.0 | 190.0 | 5.32× faster |
| Array method: mean | 3 elements | 1,439.0 | 266.5 | 5.40× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,080.0 | 200.0 | 5.40× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,209.9 | 5,555.0 | 5.44× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,275.0 | 230.0 | 5.54× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 360.0 | 5.56× faster |
| diagflat | 32 elements | 2,532.5 | 455.0 | 5.57× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,255.0 | 580.0 | 5.61× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,070.0 | 190.0 | 5.63× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,155.0 | 560.0 | 5.63× faster |
| ravel multi index | 1,024 elements | 3,728.0 | 658.0 | 5.67× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,870.0 | 330.0 | 5.67× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,550.0 | 445.0 | 5.73× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| Output reuse: amin | 512 × 3, float64 | 8,910.0 | 1,550.0 | 5.75× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,870.0 | 325.0 | 5.75× faster |
| isclose | 1,024 elements | 10,397.0 | 1,791.5 | 5.80× faster |
| 2D vector squared length | pre-existing rows | 403.7 | 69.4 | 5.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,290.0 | 1,250.0 | 5.83× faster |
| Array protocol: contains | 1,024 int64 elements | 1,250.8 | 214.3 | 5.84× faster |
| Arguments: unique options | 512 elements | 16,600.0 | 2,840.0 | 5.85× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,055.0 | 1,720.0 | 5.85× faster |
| squared length | 3 elements | 409.7 | 69.0 | 5.94× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,130.0 | 190.0 | 5.95× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 210.0 | 5.95× faster |
| Output reuse: amax | 8 × 3, float64 | 1,375.0 | 230.0 | 5.98× faster |
| zeros like | 1,024 elements | 945.4 | 158.1 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,825.0 | 470.0 | 6.01× faster |
| nansum | 1,024 elements, finite/NaN | 4,379.0 | 724.5 | 6.04× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,095.0 | 1,670.0 | 6.04× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,015.0 | 2,810.0 | 6.06× faster |
| outer | 3 elements | 1,076.0 | 177.0 | 6.08× faster |
| around | 3 elements | 767.5 | 126.0 | 6.09× faster |
| hstack | 3 elements | 900.3 | 147.0 | 6.12× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,100.0 | 2,300.0 | 6.13× faster |
| argmax | 3 elements | 774.0 | 126.0 | 6.14× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,945.0 | 1,750.0 | 6.25× faster |
| Output reuse: amin | 8 × 3, float64 | 1,380.0 | 220.0 | 6.27× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,010.0 | 320.0 | 6.28× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,785.0 | 280.0 | 6.38× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| ones | 3 elements | 542.9 | 84.7 | 6.41× faster |
| argmin | 3 elements | 792.0 | 123.5 | 6.41× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 165.0 | 6.42× faster |
| diagflat | 3 elements | 2,252.5 | 349.0 | 6.45× faster |
| linspace | 1,024 elements | 3,136.9 | 484.6 | 6.47× faster |
| random.uniform | 3 elements | 1,142.5 | 176.0 | 6.49× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 200.0 | 6.50× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,210.0 | 800.0 | 6.51× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 200.0 | 6.55× faster |
| sum | 1,024 elements | 1,122.0 | 171.2 | 6.55× faster |
| ones like | 3 elements | 786.5 | 120.0 | 6.55× faster |
| argsort | 3 elements, non-monotonic | 897.0 | 134.0 | 6.69× faster |
| searchsorted | 3 elements | 658.5 | 97.5 | 6.75× faster |
| mean function: out | 8 × 4 × 3, float64 | 3,260.0 | 480.0 | 6.79× faster |
| tile | 1,024 elements | 2,251.0 | 330.0 | 6.82× faster |
| isneginf | 3 elements | 825.0 | 120.5 | 6.85× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 1,000.0 | 6.90× faster |
| unique: return index | 8 elements | 2,785.0 | 400.0 | 6.96× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 470.0 | 7.02× faster |
| fabs | 1,024 elements | 2,161.0 | 306.5 | 7.05× faster |
| allclose | 1,024 elements | 11,644.5 | 1,649.5 | 7.06× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,345.0 | 190.0 | 7.08× faster |
| any | 3 elements | 1,183.5 | 167.0 | 7.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,150.0 | 1,000.0 | 7.15× faster |
| linspace: dtype=float64 | 8 samples | 3,020.0 | 420.0 | 7.19× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| round | 3 elements | 661.7 | 91.0 | 7.27× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,385.0 | 190.0 | 7.29× faster |
| cumsum | 3 elements | 1,003.5 | 136.5 | 7.35× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,925.0 | 1,750.0 | 7.39× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,400.0 | 1,000.0 | 7.40× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 150.0 | 7.40× faster |
| linspace: retstep=True | 8 samples | 2,655.0 | 350.0 | 7.59× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| ptp | 3 elements | 1,424.0 | 187.0 | 7.61× faster |
| prod | 3 elements | 979.0 | 128.5 | 7.62× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 230.0 | 7.65× faster |
| linspace: dtype=bool | 8 samples | 3,220.0 | 420.0 | 7.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 420.0 | 7.71× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.0 | 900.0 | 7.72× faster |
| Arguments: interp period | 8 elements | 5,820.0 | 750.0 | 7.76× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 900.0 | 7.78× faster |
| zeros like | 3 elements | 677.1 | 86.8 | 7.80× faster |
| linspace: endpoint=False | 8 samples | 2,459.9 | 310.0 | 7.94× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,800.0 | 225.0 | 8.00× faster |
| 2D vector squared distance | pre-existing rows | 613.6 | 76.5 | 8.02× faster |
| indices | 2 × 2 | 1,665.5 | 206.5 | 8.07× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,300.0 | 900.0 | 8.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,470.0 | 180.0 | 8.17× faster |
| any | 1,024 elements | 1,374.0 | 166.0 | 8.28× faster |
| isposinf | 3 elements | 1,024.5 | 123.0 | 8.33× faster |
| mean | 1,024 elements | 1,849.0 | 221.5 | 8.35× faster |
| amax | 3 elements | 945.9 | 112.1 | 8.44× faster |
| amin | 3 elements | 906.4 | 106.2 | 8.53× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| squared distance | 3 elements | 622.0 | 72.6 | 8.57× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,920.0 | 220.0 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,450.0 | 850.0 | 8.76× faster |
| 3D vector squared distance | pre-existing rows | 637.5 | 72.7 | 8.77× faster |
| sum | 3 elements | 950.7 | 107.4 | 8.85× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 260.0 | 9.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.0 | 800.0 | 9.19× faster |
| cumprod | 3 elements | 996.0 | 107.5 | 9.27× faster |
| roll | 1,024 elements | 4,536.5 | 489.5 | 9.27× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,950.0 | 210.0 | 9.29× faster |
| 3D vector length (norm) | pre-existing rows | 757.3 | 79.2 | 9.56× faster |
| 2D vector length (norm) | pre-existing rows | 758.6 | 79.3 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,730.0 | 180.0 | 9.61× faster |
| 3D vector distance | pre-existing rows | 1,034.9 | 107.5 | 9.63× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,750.0 | 700.0 | 9.64× faster |
| linalg.norm | 3 elements | 796.8 | 82.4 | 9.67× faster |
| clip | 3 elements | 1,413.1 | 143.5 | 9.85× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,470.0 | 250.0 | 9.88× faster |
| determinant | 3 × 3 | 1,511.4 | 152.5 | 9.91× faster |
| 2D vector distance | pre-existing rows | 1,038.5 | 104.3 | 9.96× faster |
| linalg.det | 3 × 3 | 1,532.5 | 152.8 | 10.03× faster |
| Output reuse: any | 512 × 3, float64 | 5,140.0 | 510.0 | 10.08× faster |
| distance | 3 elements | 1,123.7 | 110.0 | 10.22× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| Output reuse: mean | 8 × 3, float64 | 2,395.0 | 230.0 | 10.41× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,617.0 | 1,881.0 | 10.43× faster |
| all | 3 elements | 1,134.8 | 108.7 | 10.44× faster |
| Output reuse: all | 512 × 3, float64 | 5,295.0 | 500.0 | 10.59× faster |
| nansum | 3 elements, finite/NaN | 2,324.0 | 219.0 | 10.61× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,855.0 | 830.0 | 10.67× faster |
| mean | 3 elements | 1,713.0 | 157.5 | 10.88× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,110.0 | 190.0 | 11.11× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,767.5 | 1,671.5 | 11.23× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| Output reuse: std | 8 × 3, float64 | 5,550.0 | 455.0 | 12.20× faster |
| random.randint | 3 elements | 2,815.0 | 226.5 | 12.43× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,770.0 | 220.0 | 12.59× faster |
| 3D vector normalization | pre-existing rows | 1,168.8 | 92.0 | 12.70× faster |
| 2D vector normalization | pre-existing rows | 1,170.4 | 89.6 | 13.06× faster |
| Output reuse: var | 8 × 3, float64 | 5,265.0 | 390.0 | 13.50× faster |
| normalize | 3 elements | 1,164.0 | 86.2 | 13.50× faster |
| linspace | 3 elements | 2,450.5 | 181.0 | 13.54× faster |
| roll | 3 elements | 4,355.5 | 321.0 | 13.57× faster |
| tile | 3 elements | 1,942.5 | 141.5 | 13.73× faster |
| unique: return counts | 8 elements | 5,020.0 | 360.0 | 13.94× faster |
| Arguments: unique equal nan | 8 elements | 5,225.0 | 370.0 | 14.12× faster |
| argwhere | 3 elements | 1,561.8 | 106.8 | 14.62× faster |
| nanmax | 3 elements, finite/NaN | 1,675.5 | 113.5 | 14.76× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,315.0 | 560.0 | 14.85× faster |
| nanmin | 3 elements, finite/NaN | 1,709.5 | 113.5 | 15.06× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,460.0 | 360.0 | 15.17× faster |
| Array protocol: contains | 3 int64 elements | 1,006.9 | 66.3 | 15.19× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,735.0 | 370.0 | 15.50× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,805.0 | 560.0 | 15.72× faster |
| Arguments: unique options | 8 elements | 8,860.0 | 560.0 | 15.82× faster |
| Arguments: var correction | 8 × 3, float64 | 5,645.0 | 340.0 | 16.60× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,810.0 | 11,450.0 | 16.84× faster |
| Arguments: std correction | 8 × 3, float64 | 5,950.0 | 350.0 | 17.00× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,960.0 | 340.0 | 17.53× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,640.0 | 320.0 | 17.62× faster |
| std | 3 elements | 5,128.0 | 221.0 | 23.20× faster |
| unique | 3 elements | 5,200.0 | 206.9 | 25.13× faster |
| isclose | 3 elements | 8,408.0 | 264.0 | 31.85× faster |
| unique: axis=0, return counts | 512 × 2 | 143,220.0 | 4,485.0 | 31.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,430.0 | 635.0 | 32.17× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,844.9 | 4,530.0 | 32.86× faster |
| unique: axis=0, return index | 8 × 2 | 16,005.0 | 470.0 | 34.05× faster |
| unique: axis=0, return index | 512 × 2 | 140,410.0 | 3,860.0 | 36.38× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,234.9 | 610.0 | 38.09× faster |
| unique: axis=0, return counts | 8 × 2 | 19,415.0 | 500.0 | 38.83× faster |
| allclose | 3 elements | 9,459.0 | 152.0 | 62.23× faster |
| 3D vector cross product | pre-existing rows | 11,032.0 | 91.3 | 120.83× faster |
| cross | 3 elements | 11,118.0 | 90.6 | 122.72× faster |
| Array protocol: repr | 3 int64 elements | 13,052.0 | 102.9 | 126.84× faster |
| coplanar | 4 points | 13,748.5 | 50.5 | 272.25× faster |
| coplanar | 1,024 points | 727,217.0 | 978.0 | 743.58× faster |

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
