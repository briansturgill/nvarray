# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 19:24 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1971/1997**
Median nvarray vs NumPy: **2.20× faster** · Average nvarray vs NumPy: **3.65× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| divide **NumPy wins** | 1,024 elements | 467.2 | 665.6 | 1.42× slower |
| true divide **NumPy wins** | 1,024 elements | 473.3 | 631.4 | 1.33× slower |
| fmax **NumPy wins** | 1,024 elements | 455.0 | 560.5 | 1.23× slower |
| fmin **NumPy wins** | 1,024 elements | 454.5 | 556.0 | 1.22× slower |
| fmin.different **NumPy wins** | 1,024 elements | 441.5 | 523.5 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 10,200.0 | 1.08× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,300.5 | 10,000.0 | 1.08× slower |
| Array method: min **NumPy wins** | 1,024 elements | 486.7 | 511.9 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 69.5 | 72.0 | 1.04× slower |
| Output reuse: sinh **NumPy wins** | 512 × 3, float64 | 9,750.1 | 10,090.1 | 1.03× slower |
| Output reuse: log10 **NumPy wins** | 512 × 3, float64 | 7,570.1 | 7,820.1 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 69.5 | 71.5 | 1.03× slower |
| Output reuse: log1p **NumPy wins** | 512 × 3, float64 | 7,330.1 | 7,540.1 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.5 | 72.5 | 1.03× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 11,900.0 | 12,200.0 | 1.03× slower |
| Output reuse: arccos **NumPy wins** | 512 × 3, float64 | 6,440.1 | 6,600.1 | 1.02× slower |
| Output reuse: expm1 **NumPy wins** | 512 × 3, float64 | 5,840.1 | 5,980.1 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 71.0 | 72.5 | 1.02× slower |
| Output reuse: cos **NumPy wins** | 512 × 3, float64 | 5,520.1 | 5,630.1 | 1.02× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 11,020.2 | 11,220.2 | 1.02× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 55.2 | 55.7 | 1.01× slower |
| 2D power with broadcast output **NumPy wins** | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 12,200.0 | 1.01× slower |
| Output reuse: sin **NumPy wins** | 512 × 3, float64 | 5,860.1 | 5,875.1 | 1.00× slower |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Output reuse: tan | 512 × 3, float64 | 5,820.1 | 5,820.1 | same speed |
| Output reuse: arctan | 512 × 3, float64 | 4,970.1 | 4,970.1 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.1 | 140.0 | 1.00× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,215.1 | 6,200.1 | 1.00× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 12,000.0 | 1.01× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,213.7 | 1,202.9 | 1.01× faster |
| Array method: tobytes | 3 elements | 100.1 | 99.2 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,550.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,450.0 | 1.01× faster |
| maximum | 1,024 elements | 450.4 | 444.3 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 12,600.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 18,701.0 | 1.02× faster |
| minimum | 1,024 elements | 478.8 | 470.5 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 10,900.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.2 | 10,340.1 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 15,900.0 | 1.02× faster |
| sinh | 1,024 elements | 6,448.6 | 6,317.6 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 18,900.0 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 9,300.0 | 1.02× faster |
| log1p | 1,024 elements | 5,260.1 | 5,136.1 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 16,100.0 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,050.0 | 9,800.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 240.2 | 234.2 | 1.03× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.5 | 9,300.0 | 1.03× faster |
| arcsinh | 1,024 elements | 6,865.1 | 6,662.1 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,601.0 | 11,250.5 | 1.03× faster |
| Array method: max | 1,024 elements | 475.7 | 461.1 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,300.0 | 1.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,050.5 | 12,600.0 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 13,800.0 | 1.04× faster |
| arctan2 | 1,024 elements | 8,605.9 | 8,290.9 | 1.04× faster |
| log10 | 1,024 elements | 5,566.1 | 5,355.1 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,628.7 | 83,327.1 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,150.0 | 8,800.0 | 1.04× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,600.0 | 1.04× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 9,300.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,107.6 | 3,934.6 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 10,900.0 | 1.05× faster |
| arccos | 1,024 elements | 4,295.0 | 4,089.3 | 1.05× faster |
| Array protocol: len | 3 int64 elements | 56.2 | 53.5 | 1.05× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 9,200.0 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,422.2 | 15,562.2 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,600.0 | 1.06× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,950.5 | 1.07× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,136.0 | 67,427.4 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.5 | 10,900.0 | 1.07× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,344.3 | 53,414.2 | 1.07× faster |
| arctan | 1,024 elements | 3,459.5 | 3,222.0 | 1.07× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 800.0 | 1.07× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 800.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| sin | 1,024 elements | 3,960.2 | 3,665.8 | 1.08× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,100.0 | 11,200.0 | 1.08× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 740.0 | 1.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,500.0 | 1.08× faster |
| sin out | 512 elements | 2,360.1 | 2,170.0 | 1.09× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.5 | 9,300.0 | 1.10× faster |
| Array method: tolist | 3 elements | 139.1 | 126.8 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,800.0 | 1.10× faster |
| expm1 | 1,024 elements | 4,097.6 | 3,705.6 | 1.11× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 425.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 8,400.0 | 1.11× faster |
| cos | 1,024 elements | 4,455.9 | 4,023.9 | 1.11× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.1 | 9,140.1 | 1.11× faster |
| bincount | 1,024 elements | 1,247.5 | 1,123.5 | 1.11× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,205.2 | 11,890.1 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,700.5 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,450.5 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,600.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,400.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| tan | 1,024 elements | 4,607.2 | 4,097.9 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,338.5 | 68,526.9 | 1.13× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 840.0 | 1.13× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 750.0 | 1.13× faster |
| Array method: transpose | 1,024 elements | 182.5 | 161.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.5 | 194.5 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 276.0 | 242.1 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,850.0 | 1.14× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 420.0 | 1.14× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 4,610.1 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,825.1 | 11,970.1 | 1.15× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 151.5 | 131.0 | 1.16× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 950.0 | 1.16× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,970.2 | 12,040.1 | 1.16× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,315.1 | 6,300.1 | 1.16× faster |
| pow | 1,024 elements | 6,794.3 | 5,838.6 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| sqrt out | 512 elements | 490.0 | 420.0 | 1.17× faster |
| Array method: transpose | 3 elements | 193.5 | 165.5 | 1.17× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: log | 512 × 3, float64 | 5,290.0 | 4,450.1 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,950.0 | 1.19× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 420.0 | 1.19× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 420.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| power | 1,024 elements | 6,971.1 | 5,841.8 | 1.19× faster |
| logical and | 1,024 elements | 798.7 | 667.9 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| interp | 1,024 elements | 3,317.0 | 2,752.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,375.6 | 1,128.3 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 900.0 | 1.22× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,770.1 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,800.0 | 8,800.0 | 1.23× faster |
| fromiter | 1,024 elements | 14,335.2 | 11,673.2 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,659.5 | 1,347.5 | 1.23× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| Output reuse: rint | 512 × 3, float64 | 495.0 | 400.0 | 1.24× faster |
| log2 | 1,024 elements | 3,847.0 | 3,104.5 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,915.3 | 22,340.2 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 985.0 | 780.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 183.0 | 144.5 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,600.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,675.2 | 20,200.2 | 1.27× faster |
| log | 1,024 elements | 3,851.1 | 3,021.5 | 1.27× faster |
| sqrt | 1,024 elements | 613.8 | 481.0 | 1.28× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 360.0 | 1.28× faster |
| right shift | 1,024 elements | 540.7 | 422.9 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| zeros | 1,024 elements | 200.1 | 154.9 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.5 | 2,400.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 850.0 | 1.29× faster |
| hypot | 1,024 elements | 4,218.6 | 3,255.0 | 1.30× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,610.0 | 2,770.1 | 1.30× faster |
| concatenate | 3 elements | 406.0 | 311.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,360.2 | 20,170.2 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| squeeze | 1 × 3 | 231.0 | 176.5 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,440.3 | 20,150.2 | 1.31× faster |
| square | 1,024 elements | 417.5 | 318.0 | 1.31× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,200.0 | 1.32× faster |
| trunc | 1,024 elements | 395.5 | 300.0 | 1.32× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 221.2 | 167.7 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,335.4 | 1,008.1 | 1.32× faster |
| random.rand | 1,024 elements | 3,832.1 | 2,888.5 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 450.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 450.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 450.0 | 1.33× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 750.0 | 1.33× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 330.0 | 1.33× faster |
| ptp | 1,024 elements | 1,732.0 | 1,299.0 | 1.33× faster |
| rint | 1,024 elements | 398.0 | 298.5 | 1.33× faster |
| operator.right shift | 1,024 elements | 595.5 | 445.5 | 1.34× faster |
| ceil | 1,024 elements | 374.6 | 279.4 | 1.34× faster |
| isnan | 1,024 elements | 391.5 | 292.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,610.3 | 21,270.2 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,150.0 | 1.35× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 1,000.0 | 1.35× faster |
| unique | 1,024 elements | 8,340.4 | 6,171.4 | 1.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,800.0 | 1.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 2,500.0 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,265.0 | 930.0 | 1.36× faster |
| abs | 1,024 elements | 364.8 | 267.9 | 1.36× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,100.0 | 1.36× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.5 | 3,700.0 | 1.36× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,750.5 | 8,600.0 | 1.37× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 300.0 | 1.37× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,950.5 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,065.3 | 21,250.2 | 1.37× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 950.0 | 1.37× faster |
| exp | 1,024 elements | 3,347.5 | 2,442.0 | 1.37× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 690.0 | 1.38× faster |
| isfinite | 1,024 elements | 383.5 | 278.5 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.5 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.5 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| Output reuse: clip | 512 × 3, float64 | 1,795.0 | 1,290.0 | 1.39× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 280.0 | 1.39× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 725.0 | 1.39× faster |
| count nonzero | 1,024 elements | 506.5 | 363.5 | 1.39× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 710.0 | 1.39× faster |
| Array method: ravel | 1,024 elements | 125.6 | 89.9 | 1.40× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 7,800.0 | 1.40× faster |
| integer negative | 1,024 elements, int64 | 360.1 | 257.3 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| arange | 1,024 elements | 621.9 | 443.6 | 1.40× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,375.2 | 20,210.1 | 1.40× faster |
| atleast 1d | 3 elements | 215.0 | 153.0 | 1.41× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 270.0 | 1.41× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 850.0 | 1.41× faster |
| floor | 1,024 elements | 373.7 | 264.4 | 1.41× faster |
| atleast 1d | 1,024 elements | 215.0 | 152.0 | 1.41× faster |
| logical xor | 1,024 elements | 854.7 | 603.6 | 1.42× faster |
| isinf | 1,024 elements | 392.0 | 276.5 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,440.1 | 5,240.1 | 1.42× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 6,900.0 | 1.42× faster |
| random.seed | seed value | 1,379.0 | 970.5 | 1.42× faster |
| add | 1,024 elements | 435.7 | 306.3 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.1 | 3,510.1 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 560.1 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 490.0 | 1.43× faster |
| Array method: ravel | 3 elements | 131.9 | 92.3 | 1.43× faster |
| nvarray | 1,024 elements | 198.4 | 138.7 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 7,600.0 | 1.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,010.2 | 20,190.2 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.1 | 4,830.1 | 1.44× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 215.0 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,700.0 | 1.44× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,850.1 | 4,040.1 | 1.45× faster |
| Output reuse: fmax | 512 × 3, float64 | 840.0 | 580.0 | 1.45× faster |
| concatenate | 1,024 elements | 752.5 | 519.5 | 1.45× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,260.0 | 1,560.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 400.0 | 1.45× faster |
| flip | 3 elements | 361.0 | 248.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,200.0 | 1.45× faster |
| Array method: reshape | 3 elements | 176.6 | 121.3 | 1.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,340.0 | 920.0 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,185.5 | 812.0 | 1.46× faster |
| var | 1,024 elements | 5,616.6 | 3,846.6 | 1.46× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 315.0 | 1.46× faster |
| multiply | 1,024 elements | 442.8 | 302.3 | 1.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,055.0 | 720.0 | 1.47× faster |
| absolute | 1,024 elements | 375.0 | 255.9 | 1.47× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 265.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| Output reuse: maximum | 512 × 3, float64 | 855.0 | 580.0 | 1.47× faster |
| nvarray | 3 elements | 128.6 | 87.2 | 1.47× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 270.0 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,217.9 | 821.6 | 1.48× faster |
| Output reuse: fmin | 512 × 3, float64 | 860.0 | 580.0 | 1.48× faster |
| argmax | 1,024 elements | 1,081.0 | 729.0 | 1.48× faster |
| Output reuse: minimum | 512 × 3, float64 | 875.1 | 590.0 | 1.48× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 890.0 | 600.0 | 1.48× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 470.0 | 1.49× faster |
| divmod | 1,024 elements | 5,189.8 | 3,482.9 | 1.49× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 255.0 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 530.0 | 1.49× faster |
| empty | 3 elements | 124.2 | 83.3 | 1.49× faster |
| less | 1,024 elements | 402.3 | 269.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.5 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,800.0 | 3,200.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.5 | 600.0 | 1.50× faster |
| empty | 1,024 elements | 149.9 | 99.7 | 1.50× faster |
| flip | 1,024 elements | 369.5 | 245.0 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 785.0 | 520.0 | 1.51× faster |
| zeros | 3 elements | 128.2 | 84.9 | 1.51× faster |
| var | 3 elements | 4,965.1 | 3,287.5 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 7,800.0 | 1.51× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,850.0 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,875.0 | 1,895.1 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,845.1 | 3,845.1 | 1.52× faster |
| bincount | 3 elements | 242.0 | 158.5 | 1.53× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 510.0 | 1.53× faster |
| operator.divmod | 1,024 elements | 2,006.9 | 1,311.4 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 1,894.5 | 1,237.6 | 1.53× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| logical not | 1,024 elements | 679.2 | 441.3 | 1.54× faster |
| Output reuse: cos | 8 × 3, float64 | 385.0 | 250.0 | 1.54× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,140.0 | 740.0 | 1.54× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 370.0 | 1.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,235.0 | 800.0 | 1.54× faster |
| float64 | scalar 3 | 123.5 | 80.0 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,710.0 | 1,106.7 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| subtract | 1,024 elements | 469.9 | 303.6 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.5 | 2,000.0 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 435.0 | 280.0 | 1.55× faster |
| sign | 1,024 elements | 698.7 | 449.2 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 8,100.0 | 1.56× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,830.4 | 1,819.0 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| Array method: all | 1,024 elements | 810.4 | 518.5 | 1.56× faster |
| integer mod | 1,024 elements, int64 | 1,735.6 | 1,109.8 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.5 | 3,000.0 | 1.57× faster |
| frombuffer.writable | 1,024 elements | 184.5 | 117.5 | 1.57× faster |
| negative | 1,024 elements | 402.9 | 256.4 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.1 | 1,190.0 | 1.57× faster |
| around.decimals | 1,024 elements | 2,147.5 | 1,365.5 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,710.1 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 2,000.0 | 1.58× faster |
| where(condition): 1d | 8 elements | 315.0 | 200.0 | 1.58× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.5 | 8,000.0 | 1.58× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 260.0 | 1.58× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| frombuffer.writable | 3 elements | 186.0 | 117.5 | 1.58× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,500.0 | 1.58× faster |
| Array method: astype | 1,024 elements | 466.2 | 293.6 | 1.59× faster |
| indices | 32 × 32 | 2,326.5 | 1,465.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,105.1 | 4,470.1 | 1.59× faster |
| integer less equal | 1,024 elements, int64 | 395.4 | 248.6 | 1.59× faster |
| Output reuse: left shift | 512 × 3, int64 | 780.1 | 490.1 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 396.5 | 248.7 | 1.59× faster |
| round.decimals | 1,024 elements | 2,196.0 | 1,376.5 | 1.60× faster |
| integer less | 1,024 elements, int64 | 397.5 | 249.0 | 1.60× faster |
| iterable | 3 elements | 111.0 | 69.5 | 1.60× faster |
| power | 3 elements | 257.3 | 160.9 | 1.60× faster |
| integer operator.negative | 1,024 elements, int64 | 405.9 | 253.7 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| Array method: flatten | 1,024 elements | 354.1 | 221.2 | 1.60× faster |
| integer greater | 1,024 elements, int64 | 399.5 | 249.4 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,300.0 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 7,300.0 | 1.60× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 430.0 | 1.60× faster |
| less equal | 1,024 elements | 402.6 | 250.8 | 1.61× faster |
| integer equal | 1,024 elements, int64 | 419.7 | 261.0 | 1.61× faster |
| subtract | 3 elements | 242.5 | 150.8 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| vecdot | 1,024 elements | 842.0 | 523.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 5,900.0 | 1.61× faster |
| iterable | 1,024 elements | 113.0 | 70.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.5 | 6,500.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,453.7 | 1,516.6 | 1.62× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,525.1 | 4,650.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| Array method: copy | 1,024 elements | 355.5 | 219.5 | 1.62× faster |
| greater equal | 1,024 elements | 413.5 | 255.3 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,737.3 | 1,071.8 | 1.62× faster |
| fromiter | 3 elements | 430.5 | 265.5 | 1.62× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 185.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 7,150.5 | 1.62× faster |
| remainder | 1,024 elements | 4,916.1 | 3,028.3 | 1.62× faster |
| equal | 1,024 elements | 403.1 | 248.2 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 5,800.0 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,245.0 | 760.0 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,230.0 | 750.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,450.0 | 2,100.0 | 1.64× faster |
| Output reuse: subtract | 512 × 3, float64 | 690.0 | 420.0 | 1.64× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.1 | 340.0 | 1.65× faster |
| random.uniform | 1,024 elements | 4,860.1 | 2,946.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 200.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 6,400.0 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 6,400.0 | 1.66× faster |
| mod | 1,024 elements | 4,971.4 | 2,994.1 | 1.66× faster |
| remainder | 3 elements | 250.4 | 150.6 | 1.66× faster |
| integer operator.equal | 1,024 elements, int64 | 417.7 | 251.0 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| floor divide | 1,024 elements | 5,070.5 | 3,036.5 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 422.3 | 252.7 | 1.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 4,000.0 | 1.68× faster |
| left shift | 1,024 elements | 507.9 | 303.2 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| invert | 1,024 elements | 453.8 | 270.2 | 1.68× faster |
| integer operator.less equal | 1,024 elements, int64 | 417.7 | 248.5 | 1.68× faster |
| pow | 3 elements | 256.4 | 152.5 | 1.68× faster |
| integer abs | 1,024 elements, int64 | 454.6 | 270.3 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| fabs | 3 elements | 245.5 | 145.5 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,350.0 | 800.0 | 1.69× faster |
| integer operator.greater | 1,024 elements, int64 | 425.5 | 252.0 | 1.69× faster |
| integer operator.less | 1,024 elements, int64 | 420.6 | 249.0 | 1.69× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,945.1 | 4,110.1 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.5 | 2,100.0 | 1.69× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| multiply | 3 elements | 241.8 | 142.8 | 1.69× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 295.0 | 1.69× faster |
| deg2rad | 3 elements | 215.1 | 126.9 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,300.0 | 1.70× faster |
| add | 3 elements | 244.4 | 144.0 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 432.3 | 254.7 | 1.70× faster |
| array | 3 elements | 222.3 | 130.8 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 2,200.0 | 1.70× faster |
| Output reuse: isinf | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 170.0 | 1.71× faster |
| Array method: copy | 3 elements | 184.6 | 108.1 | 1.71× faster |
| square | 3 elements | 252.0 | 147.5 | 1.71× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,250.0 | 1,900.0 | 1.71× faster |
| take | 1,024 elements | 1,355.0 | 792.0 | 1.71× faster |
| rad2deg | 3 elements | 216.1 | 126.2 | 1.71× faster |
| radians | 3 elements | 215.3 | 125.7 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| greater | 1,024 elements | 424.9 | 247.8 | 1.71× faster |
| bitwise not | 1,024 elements | 443.8 | 258.0 | 1.72× faster |
| degrees | 3 elements | 217.0 | 126.0 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.4 | 153.2 | 1.73× faster |
| bitwise invert | 1,024 elements | 447.8 | 259.3 | 1.73× faster |
| copysign | 3 elements | 258.5 | 149.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,850.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,250.0 | 1,300.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| prod | 1,024 elements | 2,372.5 | 1,368.0 | 1.73× faster |
| Output reuse: isnan | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,382.8 | 2,523.7 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| signbit | 1,024 elements | 349.0 | 200.0 | 1.75× faster |
| integer add | 1,024 elements, int64 | 484.1 | 277.1 | 1.75× faster |
| atleast 2d | 1,024 elements | 398.5 | 228.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,250.0 | 7,000.0 | 1.75× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,450.0 | 1,400.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,600.0 | 1.75× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 320.0 | 1.75× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,700.0 | 970.0 | 1.75× faster |
| integer multiply | 1,024 elements, int64 | 619.7 | 353.2 | 1.75× faster |
| sqrt out | 8 elements | 290.0 | 165.0 | 1.76× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,900.0 | 1.76× faster |
| integer not equal | 1,024 elements, int64 | 436.2 | 247.4 | 1.76× faster |
| not equal | 1,024 elements | 437.9 | 248.2 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 3D vector subtraction | pre-existing rows | 264.8 | 150.0 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 830.0 | 470.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 885.0 | 500.0 | 1.77× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 175.0 | 1.77× faster |
| bitwise or | 1,024 elements | 513.8 | 289.9 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 220.0 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.5 | 2,200.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,350.0 | 1.78× faster |
| atleast 2d | 3 elements | 400.0 | 225.0 | 1.78× faster |
| operator.left shift | 1,024 elements | 535.2 | 301.0 | 1.78× faster |
| diagonal | 1 × 3 | 505.0 | 284.0 | 1.78× faster |
| fmax | 3 elements | 267.0 | 150.0 | 1.78× faster |
| bitwise and | 1,024 elements | 494.1 | 277.3 | 1.78× faster |
| diagonal | 32 × 32 | 504.0 | 282.5 | 1.78× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| Output reuse: divide | 512 × 3, float64 | 750.1 | 420.0 | 1.79× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 488.7 | 273.6 | 1.79× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 489.5 | 273.7 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Array method: flatten | 3 elements | 197.3 | 110.2 | 1.79× faster |
| bitwise xor | 1,024 elements | 493.4 | 275.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 2,200.0 | 1.80× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,140.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 12,050.0 | 6,700.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.5 | 500.0 | 1.80× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 610.1 | 1.80× faster |
| integer subtract | 1,024 elements, int64 | 485.7 | 269.2 | 1.80× faster |
| fmin | 3 elements | 272.5 | 151.0 | 1.80× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 6,250.0 | 1.81× faster |
| 2D vector subtraction | pre-existing rows | 265.1 | 146.6 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| integer operator.subtract | 1,024 elements, int64 | 512.3 | 281.8 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,400.2 | 9,020.1 | 1.82× faster |
| integer operator.not equal | 1,024 elements, int64 | 454.9 | 249.7 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| ndim | 3 elements | 159.0 | 87.0 | 1.83× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.5 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.5 | 600.0 | 1.83× faster |
| operator.xor | 1,024 elements | 504.2 | 274.8 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,050.5 | 7,100.0 | 1.84× faster |
| logical or | 1,024 elements | 750.3 | 408.1 | 1.84× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,250.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.5 | 2,200.0 | 1.84× faster |
| integer operator.invert | 1,024 elements, int64 | 467.7 | 253.8 | 1.84× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 5,900.0 | 3,200.0 | 1.84× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 260.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.5 | 1,300.0 | 1.85× faster |
| integer operator.multiply | 1,024 elements, int64 | 675.9 | 365.9 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| empty like | 3 elements | 216.5 | 117.0 | 1.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,850.0 | 3,700.0 | 1.85× faster |
| trunc | 3 elements | 262.0 | 141.5 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| mod | 3 elements | 263.8 | 142.4 | 1.85× faster |
| argmin | 1,024 elements | 1,083.0 | 584.0 | 1.85× faster |
| ndim | 1,024 elements | 159.5 | 86.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 350.0 | 1.86× faster |
| arcsinh | 3 elements | 259.0 | 139.0 | 1.86× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 440.0 | 1.86× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 300.1 | 1.87× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 28,505.3 | 15,270.1 | 1.87× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,550.0 | 1,900.0 | 1.87× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,880.1 | 4,205.0 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 6,400.5 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| sinh | 3 elements | 255.0 | 136.0 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 453.6 | 241.6 | 1.88× faster |
| integer operator.add | 1,024 elements, int64 | 503.4 | 267.8 | 1.88× faster |
| Array method: astype | 3 elements | 232.8 | 123.5 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,300.5 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 1,950.0 | 1.90× faster |
| unique: return counts | 512 elements | 7,670.0 | 4,040.1 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 200.0 | 1.90× faster |
| frombuffer | 1,024 elements | 220.5 | 116.0 | 1.90× faster |
| copy | 1,024 elements | 462.0 | 243.0 | 1.90× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 310.1 | 1.90× faster |
| frombuffer | 3 elements | 220.0 | 115.5 | 1.90× faster |
| log10 | 3 elements | 258.5 | 135.5 | 1.91× faster |
| arange | 3 elements | 270.6 | 141.8 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,350.5 | 2,800.0 | 1.91× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,700.0 | 1.91× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,050.0 | 6,300.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| floor divide | 3 elements | 248.0 | 129.1 | 1.92× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,010.3 | 15,610.2 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,300.0 | 1.92× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,650.0 | 1.93× faster |
| integer operator.absolute | 1,024 elements, int64 | 485.7 | 251.4 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.1 | 1,250.0 | 1.94× faster |
| expm1 | 3 elements | 259.5 | 134.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.1 | 320.0 | 1.94× faster |
| integer power | 1,024 elements, int64 | 1,556.3 | 803.0 | 1.94× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,700.0 | 1.94× faster |
| Array protocol: pickle | 3 int64 elements | 3,779.1 | 1,945.8 | 1.94× faster |
| rint | 3 elements | 237.0 | 122.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| arctan | 3 elements | 240.5 | 123.5 | 1.95× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 2,000.0 | 1.95× faster |
| linalg.norm | 1,024 elements | 1,217.9 | 623.4 | 1.95× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,050.0 | 3,600.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,200.0 | 1.96× faster |
| interp.periodic | 1,024 elements | 24,926.3 | 12,717.7 | 1.96× faster |
| integer minimum | 1,024 elements, int64 | 450.9 | 230.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,800.0 | 1.97× faster |
| integer true divide | 1,024 elements, int64 | 1,217.6 | 618.4 | 1.97× faster |
| divide | 3 elements | 236.4 | 120.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 232.5 | 118.0 | 1.97× faster |
| log | 3 elements | 254.5 | 129.0 | 1.97× faster |
| arctan2 | 3 elements | 269.6 | 136.6 | 1.97× faster |
| integer pow | 1,024 elements, int64 | 1,499.7 | 759.8 | 1.97× faster |
| 2D vector component-wise multiplication | pre-existing rows | 276.8 | 140.1 | 1.98× faster |
| integer divide | 1,024 elements, int64 | 1,221.6 | 618.1 | 1.98× faster |
| 3D vector addition | pre-existing rows | 279.5 | 141.1 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 5,500.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,210.0 | 610.0 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,513.1 | 761.0 | 1.99× faster |
| true divide | 3 elements | 252.6 | 126.9 | 1.99× faster |
| 2D vector addition | pre-existing rows | 278.7 | 139.5 | 2.00× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,280.0 | 1,140.1 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 6,000.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 550.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 200.0 | 2.00× faster |
| arcsin | 3 elements | 255.0 | 127.5 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.5 | 500.0 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 376.0 | 187.5 | 2.01× faster |
| log2 | 3 elements | 257.0 | 128.0 | 2.01× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,495.3 | 15,170.2 | 2.01× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,850.0 | 920.0 | 2.01× faster |
| exp | 3 elements | 255.5 | 127.0 | 2.01× faster |
| log1p | 3 elements | 270.5 | 134.0 | 2.02× faster |
| isnan | 3 elements | 259.0 | 128.0 | 2.02× faster |
| logical xor | 3 elements | 244.4 | 120.7 | 2.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,385.3 | 15,950.1 | 2.03× faster |
| column stack | 1,024 elements | 1,813.0 | 892.5 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 260.0 | 2.04× faster |
| fmin.different | 3 elements | 240.0 | 117.5 | 2.04× faster |
| integer divmod | 3 elements, int64 | 539.8 | 263.9 | 2.05× faster |
| copy | 3 elements | 303.5 | 148.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| isfinite | 3 elements | 257.0 | 125.0 | 2.06× faster |
| signbit | 3 elements | 256.5 | 124.5 | 2.06× faster |
| normalize | 1,024 elements | 1,880.8 | 912.4 | 2.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 595.0 | 2.07× faster |
| integer equal | 3 elements, int64 | 241.7 | 116.7 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| isinf | 3 elements | 260.0 | 125.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,250.0 | 600.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,300.9 | 616.3 | 2.11× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| isscalar | 1,024 elements | 530.5 | 250.5 | 2.12× faster |
| logical or | 3 elements | 257.5 | 121.4 | 2.12× faster |
| minimum | 3 elements | 244.9 | 115.3 | 2.12× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 480.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,500.0 | 2.13× faster |
| integer floor divide | 3 elements, int64 | 238.5 | 111.4 | 2.14× faster |
| maximum | 3 elements | 244.3 | 114.1 | 2.14× faster |
| bitwise not | 3 elements | 214.6 | 100.1 | 2.14× faster |
| integer less equal | 3 elements, int64 | 240.8 | 112.3 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,750.5 | 2.15× faster |
| integer less | 3 elements, int64 | 240.7 | 112.1 | 2.15× faster |
| logical and | 3 elements | 246.9 | 114.9 | 2.15× faster |
| integer mod | 3 elements, int64 | 240.1 | 111.7 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| operator.divmod | 3 elements | 598.9 | 278.3 | 2.15× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 130.0 | 2.15× faster |
| isscalar | 3 elements | 530.0 | 246.0 | 2.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,950.5 | 7,400.0 | 2.16× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,510.0 | 700.0 | 2.16× faster |
| hypot | 3 elements | 258.0 | 119.4 | 2.16× faster |
| integer greater equal | 3 elements, int64 | 254.2 | 117.6 | 2.16× faster |
| where | 1,024 elements | 1,057.8 | 488.5 | 2.17× faster |
| size | 3 elements | 196.0 | 90.5 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 180.0 | 2.17× faster |
| integer not equal | 3 elements, int64 | 242.7 | 111.9 | 2.17× faster |
| integer power | 3 elements, int64 | 252.8 | 116.5 | 2.17× faster |
| vstack | 1,024 elements | 1,682.5 | 774.0 | 2.17× faster |
| size | 1,024 elements | 198.0 | 91.0 | 2.18× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,400.0 | 2.18× faster |
| Output reuse: take | 512 × 3, float64 | 2,050.0 | 940.0 | 2.18× faster |
| floor | 3 elements | 217.7 | 99.8 | 2.18× faster |
| empty like | 1,024 elements | 256.5 | 117.5 | 2.18× faster |
| bitwise or | 3 elements | 243.0 | 111.2 | 2.19× faster |
| ceil | 3 elements | 230.6 | 105.5 | 2.19× faster |
| not equal | 3 elements | 245.4 | 112.1 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,050.5 | 5,500.0 | 2.19× faster |
| integer positive | 3 elements, int64 | 214.1 | 97.7 | 2.19× faster |
| integer greater | 3 elements, int64 | 241.5 | 110.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.5 | 1,000.0 | 2.20× faster |
| right shift | 3 elements | 243.4 | 110.4 | 2.20× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,830.0 | 830.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.5 | 6,800.0 | 2.21× faster |
| tan | 3 elements | 228.6 | 103.6 | 2.21× faster |
| greater | 3 elements | 246.8 | 111.5 | 2.21× faster |
| bitwise and | 3 elements | 244.9 | 110.6 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,950.5 | 6,750.5 | 2.21× faster |
| bitwise xor | 3 elements | 255.7 | 115.4 | 2.22× faster |
| left shift | 3 elements | 245.4 | 110.5 | 2.22× faster |
| integer operator.equal | 3 elements, int64 | 263.9 | 118.8 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,490.1 | 670.0 | 2.22× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,250.0 | 2.23× faster |
| greater equal | 3 elements | 247.6 | 111.0 | 2.23× faster |
| less equal | 3 elements | 248.4 | 111.3 | 2.23× faster |
| equal | 3 elements | 248.5 | 111.3 | 2.23× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,000.0 | 5,800.0 | 2.24× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,800.0 | 5,250.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| sin | 3 elements | 232.2 | 102.9 | 2.26× faster |
| integer add | 3 elements, int64 | 240.5 | 106.5 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| arccos | 3 elements | 221.0 | 97.5 | 2.27× faster |
| integer pow | 3 elements, int64 | 250.2 | 110.3 | 2.27× faster |
| 2D vector component-wise division | pre-existing rows | 267.1 | 117.2 | 2.28× faster |
| integer multiply | 3 elements, int64 | 240.8 | 105.4 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| copysign | 1,024 elements | 711.5 | 310.5 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| column stack | 3 elements | 1,206.0 | 525.5 | 2.29× faster |
| integer subtract | 3 elements, int64 | 239.6 | 104.2 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 272.6 | 118.5 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: stack | 512 × 3, float64 | 4,760.0 | 2,060.0 | 2.31× faster |
| sign | 3 elements | 219.8 | 95.1 | 2.31× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 480.0 | 2.31× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 950.0 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| logical not | 3 elements | 219.6 | 94.8 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| integer abs | 3 elements, int64 | 222.2 | 95.7 | 2.32× faster |
| cos | 3 elements | 232.5 | 99.9 | 2.33× faster |
| integer operator.power | 3 elements, int64 | 259.3 | 111.4 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| integer remainder | 3 elements, int64 | 259.8 | 111.2 | 2.34× faster |
| bitwise invert | 3 elements | 217.3 | 92.9 | 2.34× faster |
| less | 3 elements | 261.3 | 111.7 | 2.34× faster |
| integer minimum | 3 elements, int64 | 251.1 | 107.3 | 2.34× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 320.0 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 389.1 | 165.6 | 2.35× faster |
| integer positive | 1,024 elements, int64 | 433.8 | 184.2 | 2.36× faster |
| integer operator.not equal | 3 elements, int64 | 265.5 | 112.7 | 2.36× faster |
| integer operator.greater equal | 3 elements, int64 | 265.8 | 112.7 | 2.36× faster |
| integer maximum | 3 elements, int64 | 238.7 | 101.0 | 2.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.5 | 1,100.0 | 2.36× faster |
| integer absolute | 3 elements, int64 | 214.8 | 90.7 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| invert | 3 elements | 218.9 | 92.3 | 2.37× faster |
| operator.floordiv | 3 elements | 265.9 | 112.0 | 2.37× faster |
| integer operator.greater | 3 elements, int64 | 263.4 | 110.9 | 2.38× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| positive | 3 elements | 220.0 | 92.4 | 2.38× faster |
| Array method: max | 3 elements | 394.4 | 165.6 | 2.38× faster |
| sqrt | 3 elements | 213.2 | 89.5 | 2.38× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,075.0 | 870.0 | 2.39× faster |
| Array method: min | 3 elements | 383.3 | 160.5 | 2.39× faster |
| unravel index | 3 elements | 507.5 | 212.5 | 2.39× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,550.0 | 1,900.0 | 2.39× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| result type | 3 elements | 173.7 | 72.3 | 2.40× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.1 | 1,155.0 | 2.41× faster |
| result type | 1,024 elements | 164.5 | 68.1 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,300.0 | 2.42× faster |
| diag | 32 elements | 959.0 | 395.5 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| integer negative | 3 elements, int64 | 225.9 | 93.0 | 2.43× faster |
| negative | 3 elements | 225.3 | 92.7 | 2.43× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,045.1 | 430.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,160.1 | 3,753.5 | 2.44× faster |
| integer operator.bitwise or | 3 elements, int64 | 282.4 | 115.6 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| operator.right shift | 3 elements | 285.0 | 116.4 | 2.45× faster |
| integer operator.less | 3 elements, int64 | 275.6 | 112.5 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,550.0 | 1,040.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 175.0 | 2.46× faster |
| Array method: prod | 3 elements | 430.0 | 175.0 | 2.46× faster |
| operator.xor | 3 elements | 270.7 | 110.0 | 2.46× faster |
| 3D vector unary plus | pre-existing rows | 234.3 | 95.2 | 2.46× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.1 | 109.6 | 2.46× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 430.0 | 2.47× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,270.1 | 920.0 | 2.47× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,730.1 | 3,130.0 | 2.47× faster |
| 2D vector unary plus | pre-existing rows | 234.2 | 94.6 | 2.48× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,450.5 | 4,200.0 | 2.49× faster |
| around.decimals | 3 elements | 1,579.0 | 634.5 | 2.49× faster |
| operator.left shift | 3 elements | 271.4 | 109.0 | 2.49× faster |
| absolute | 3 elements | 230.2 | 92.3 | 2.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.5 | 1,100.0 | 2.50× faster |
| amin | 1,024 elements | 1,072.7 | 428.9 | 2.50× faster |
| unravel index | 1,024 elements | 1,793.5 | 717.0 | 2.50× faster |
| integer operator.less equal | 3 elements, int64 | 279.1 | 111.4 | 2.51× faster |
| nonzero | 3 elements | 413.5 | 165.0 | 2.51× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 690.0 | 2.51× faster |
| integer operator.remainder | 3 elements, int64 | 276.0 | 109.9 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,550.0 | 3,800.0 | 2.51× faster |
| repeat | 1,024 elements | 1,892.5 | 752.0 | 2.52× faster |
| integer operator.multiply | 3 elements, int64 | 263.0 | 104.4 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,410.0 | 2.52× faster |
| integer operator.absolute | 3 elements, int64 | 232.4 | 92.0 | 2.53× faster |
| vstack | 3 elements | 1,347.0 | 533.0 | 2.53× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 335.0 | 2.54× faster |
| round.decimals | 3 elements | 1,585.5 | 624.5 | 2.54× faster |
| abs | 3 elements | 232.7 | 91.6 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| full | 1,024 elements | 744.5 | 291.5 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,450.5 | 3,700.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 230.6 | 90.1 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 230.7 | 90.1 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| amax | 1,024 elements | 1,088.5 | 424.7 | 2.56× faster |
| integer operator.positive | 3 elements, int64 | 244.3 | 95.1 | 2.57× faster |
| Arguments: unique equal nan | 512 elements | 6,980.1 | 2,715.1 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| diag | 3 elements | 750.0 | 291.5 | 2.57× faster |
| bool | scalar 1,024 | 183.0 | 71.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| integer operator.positive | 1,024 elements, int64 | 466.6 | 180.1 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,100.0 | 2.59× faster |
| shape | 3 elements | 181.5 | 70.0 | 2.59× faster |
| integer operator.subtract | 3 elements, int64 | 281.3 | 108.4 | 2.60× faster |
| array equiv | 1,024 elements | 1,373.0 | 526.5 | 2.61× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,565.0 | 600.0 | 2.61× faster |
| reshape | 1,024 elements | 507.0 | 194.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,000.5 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 480.0 | 2.62× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.1 | 1,360.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.5 | 4,000.0 | 2.63× faster |
| shape | 1,024 elements | 182.5 | 69.5 | 2.63× faster |
| bool | scalar 3 | 187.0 | 71.0 | 2.63× faster |
| 3D vector absolute value | pre-existing rows | 232.2 | 88.1 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,400.0 | 2.64× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 310.1 | 2.64× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.1 | 2.65× faster |
| 2D vector negation | pre-existing rows | 236.0 | 89.2 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.1 | 610.0 | 2.66× faster |
| 2D vector absolute value | pre-existing rows | 231.4 | 87.1 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place right shift | 3 elements | 800.0 | 300.0 | 2.67× faster |
| integer operator.add | 3 elements, int64 | 277.4 | 103.7 | 2.68× faster |
| 3D vector negation | pre-existing rows | 239.2 | 89.4 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,100.0 | 2.68× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,935.0 | 720.0 | 2.69× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 755.0 | 280.0 | 2.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,780.0 | 660.0 | 2.70× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| clip | 1,024 elements | 1,641.8 | 607.2 | 2.70× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.5 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.5 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,050.5 | 4,800.0 | 2.72× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| where(condition): 2d | 512 × 2 | 4,295.0 | 1,570.0 | 2.74× faster |
| eye | 32 × 32 | 1,072.0 | 391.5 | 2.74× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,205.0 | 440.0 | 2.74× faster |
| outer | 1,024 elements | 6,815.1 | 2,488.0 | 2.74× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| array equal | 1,024 elements | 1,193.0 | 432.5 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 290.0 | 2.76× faster |
| transpose | 16 × 64 | 314.5 | 114.0 | 2.76× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,050.0 | 2.76× faster |
| transpose | 1 × 3 | 313.5 | 113.5 | 2.76× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,920.1 | 695.1 | 2.76× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,930.0 | 1,420.0 | 2.77× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.1 | 820.0 | 2.77× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 292.0 | 105.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| full like | 1,024 elements | 898.5 | 322.0 | 2.79× faster |
| nanmin | 1,024 elements, finite/NaN | 1,794.5 | 643.0 | 2.79× faster |
| squared distance | 1,024 elements | 1,271.0 | 454.3 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| eye | 2 × 2 | 792.5 | 283.0 | 2.80× faster |
| Output reuse: sum | 512 × 3, float64 | 4,770.0 | 1,700.1 | 2.81× faster |
| nonzero | 1,024 elements | 2,294.0 | 817.5 | 2.81× faster |
| ones | 1,024 elements | 762.1 | 271.3 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,900.5 | 2,100.0 | 2.81× faster |
| Array method: any | 3 elements | 732.0 | 260.5 | 2.81× faster |
| array equiv | 3 elements | 1,078.0 | 383.5 | 2.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 810.0 | 2.81× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| isneginf | 1,024 elements | 1,127.5 | 399.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,875.0 | 660.0 | 2.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,250.5 | 2.85× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,200.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 835.0 | 2.86× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,160.0 | 405.0 | 2.86× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 590.0 | 2.86× faster |
| sort | 3 elements, non-monotonic | 561.5 | 195.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,050.0 | 2,100.0 | 2.88× faster |
| Arguments: index range | 512 × 3, float64 | 18,225.3 | 6,310.1 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,500.0 | 2.89× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,170.1 | 405.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.5 | 1,000.0 | 2.90× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,190.0 | 410.0 | 2.90× faster |
| diff | 1,024 elements | 1,647.0 | 564.5 | 2.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,790.0 | 612.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.1 | 480.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.5 | 900.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| count nonzero | 3 elements | 230.5 | 78.0 | 2.96× faster |
| random.randint | 1,024 elements | 8,863.6 | 2,996.0 | 2.96× faster |
| Array method: sum | 1,024 elements | 543.6 | 182.6 | 2.98× faster |
| Arguments: interp period | 512 elements | 9,600.2 | 3,220.0 | 2.98× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| reshape | 3 elements | 526.0 | 175.0 | 3.01× faster |
| trace | 32 × 32 | 776.0 | 257.5 | 3.01× faster |
| broadcast shapes | 1,024 elements | 887.0 | 293.0 | 3.03× faster |
| intp | scalar 3 | 215.0 | 71.0 | 3.03× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,985.2 | 4,940.1 | 3.03× faster |
| all | 1,024 elements | 1,373.8 | 452.2 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 14,710.2 | 4,840.0 | 3.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,400.0 | 3.04× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,350.0 | 1,100.0 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,350.0 | 770.0 | 3.05× faster |
| trace | 1 × 3 | 748.5 | 244.5 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,350.0 | 3.06× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,350.0 | 3.06× faster |
| flatnonzero | 1,024 elements | 2,698.0 | 877.5 | 3.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.5 | 600.0 | 3.08× faster |
| int64 | scalar 1,024 | 214.5 | 69.5 | 3.09× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,130.1 | 690.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| fliplr | 3 elements | 275.5 | 89.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,101.0 | 5,200.0 | 3.10× faster |
| int64 | scalar 3 | 217.5 | 70.0 | 3.11× faster |
| Array protocol: reversed | 1,024 int64 elements | 23,226.2 | 7,468.1 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| intp | scalar 1,024 | 216.5 | 69.5 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,400.0 | 3.12× faster |
| fliplr | 1,024 elements | 276.0 | 88.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Array protocol: iter | 1,024 int64 elements | 21,966.7 | 6,971.8 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 4,900.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| stack | 1,024 elements | 1,767.5 | 559.1 | 3.16× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,435.0 | 770.0 | 3.16× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,150.0 | 3.16× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.5 | 3.16× faster |
| linspace: dtype=float64 | 512 samples | 3,340.1 | 1,055.1 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.5 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 850.5 | 3.17× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,050.0 | 1,900.0 | 3.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,960.2 | 4,685.0 | 3.19× faster |
| around | 1,024 elements | 892.0 | 279.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.5 | 1,000.0 | 3.20× faster |
| frombuffer.offset | 3 elements | 410.5 | 128.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 410.5 | 128.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,510.0 | 470.0 | 3.21× faster |
| array equal | 3 elements | 930.5 | 289.5 | 3.21× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,750.0 | 2,400.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,940.0 | 600.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,350.0 | 3.23× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,105.0 | 650.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,501.0 | 2,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.5 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| divmod | 3 elements | 566.8 | 172.8 | 3.28× faster |
| Array protocol: iter | 3 int64 elements | 456.4 | 138.5 | 3.30× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.1 | 440.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| random.rand | 3 elements | 425.5 | 128.5 | 3.31× faster |
| matmul | 1,024 elements | 885.7 | 267.3 | 3.31× faster |
| broadcast arrays | 3 elements | 924.0 | 278.0 | 3.32× faster |
| positive | 1,024 elements | 611.9 | 184.0 | 3.33× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,300.0 | 4,900.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 230.0 | 3.35× faster |
| broadcast arrays | 1,024 elements | 938.5 | 280.0 | 3.35× faster |
| moveaxis | 1 × 3 | 2,003.0 | 597.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| flatnonzero | 3 elements | 767.5 | 227.5 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.1 | 560.0 | 3.38× faster |
| moveaxis | 16 × 64 | 2,007.0 | 594.0 | 3.38× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,050.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,419.2 | 1,305.7 | 3.38× faster |
| Arguments: std correction | 512 × 3, float64 | 15,840.3 | 4,680.1 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,800.5 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| Array method: any | 1,024 elements | 883.5 | 259.5 | 3.40× faster |
| matmul | 3 elements | 449.1 | 131.6 | 3.41× faster |
| round | 1,024 elements | 872.9 | 254.9 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,000.0 | 3.43× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,570.0 | 750.0 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,200.0 | 3.45× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 300.0 | 3.47× faster |
| Array protocol: repr | 1,024 int64 elements | 18,774.7 | 5,414.3 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 2,000.0 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,945.0 | 1,710.0 | 3.48× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 640.0 | 3.48× faster |
| distance | 1,024 elements | 1,757.4 | 503.7 | 3.49× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.5 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.5 | 2,000.0 | 3.50× faster |
| ravel multi index | 3 elements | 613.0 | 175.0 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 225.0 | 3.51× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,935.0 | 550.0 | 3.52× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,210.0 | 625.0 | 3.54× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,910.0 | 540.0 | 3.54× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,100.0 | 2,000.0 | 3.55× faster |
| linspace: dtype=int64 | 512 samples | 4,000.1 | 1,125.1 | 3.56× faster |
| identity | 32 × 32 | 1,474.0 | 414.5 | 3.56× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 820.0 | 230.0 | 3.57× faster |
| meshgrid | two 32-element vectors | 7,863.6 | 2,196.0 | 3.58× faster |
| Arguments: ones like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| vecdot | 3 elements | 401.5 | 112.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 220.0 | 3.59× faster |
| diff | 3 elements | 1,418.0 | 394.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.5 | 500.0 | 3.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 590.0 | 3.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,915.0 | 530.0 | 3.61× faster |
| isposinf | 1,024 elements | 1,422.5 | 393.5 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 529.8 | 145.8 | 3.63× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| ones like | 1,024 elements | 1,073.0 | 295.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.1 | 140.4 | 3.65× faster |
| Arguments: full like shape | 8 × 3, float64 | 840.1 | 230.0 | 3.65× faster |
| stack | 3 elements | 1,322.0 | 361.2 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 512.6 | 139.5 | 3.67× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 517.3 | 139.8 | 3.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| operator.matmul | 1,024 elements | 861.5 | 230.5 | 3.74× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 500.7 | 133.9 | 3.74× faster |
| ix  | 1,024 elements | 1,662.8 | 444.6 | 3.74× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,750.0 | 1,000.0 | 3.75× faster |
| take | 3 elements | 648.5 | 172.5 | 3.76× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,570.0 | 1,480.1 | 3.76× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 450.0 | 3.78× faster |
| Array method: sum | 3 elements | 403.2 | 106.5 | 3.79× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.5 | 950.0 | 3.79× faster |
| identity | 2 × 2 | 1,177.0 | 310.5 | 3.79× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 290.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,020.1 | 1,320.0 | 3.80× faster |
| rollaxis | 16 × 64 | 506.0 | 133.0 | 3.80× faster |
| broadcast shapes | 3 elements | 900.0 | 236.5 | 3.81× faster |
| rollaxis | 1 × 3 | 507.0 | 133.0 | 3.81× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,860.0 | 750.0 | 3.81× faster |
| inner | 1,024 elements | 876.5 | 229.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,200.0 | 3.83× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,450.5 | 900.0 | 3.83× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 650.0 | 3.85× faster |
| linspace: dtype=bool | 512 samples | 3,620.0 | 940.0 | 3.85× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.4 | 132.0 | 3.85× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.1 | 1,230.0 | 3.85× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,085.1 | 1,315.0 | 3.87× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,760.1 | 1,230.0 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 549.6 | 141.8 | 3.88× faster |
| integer operator.matmul | 3 elements, int64 | 453.1 | 116.9 | 3.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,230.0 | 575.0 | 3.88× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 750.1 | 3.88× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 800.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,005.2 | 2,305.1 | 3.91× faster |
| Array method: all | 3 elements | 643.3 | 163.5 | 3.93× faster |
| where | 3 elements | 479.4 | 121.7 | 3.94× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.1 | 2,150.0 | 3.94× faster |
| 3D vector addition | indexed row, tuple as left operand | 553.4 | 140.4 | 3.94× faster |
| 2D vector addition | existing row, tuple as right operand | 427.6 | 108.2 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 450.0 | 3.96× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,815.3 | 7,785.1 | 3.96× faster |
| 3D vector addition | indexed row, tuple as right operand | 527.7 | 132.9 | 3.97× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 541.1 | 135.4 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| integer true divide | 3 elements, int64 | 523.8 | 130.9 | 4.00× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 528.3 | 131.6 | 4.01× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,205.0 | 300.0 | 4.02× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,180.2 | 4,020.0 | 4.02× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 425.8 | 105.7 | 4.03× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 340.0 | 4.03× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 524.6 | 129.8 | 4.04× faster |
| 2D vector addition | existing row, tuple as left operand | 426.3 | 105.4 | 4.04× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 445.0 | 4.04× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,255.0 | 310.1 | 4.05× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 1,000.0 | 4.05× faster |
| expand dims | 1,024 elements | 1,175.5 | 290.0 | 4.05× faster |
| dot | 1,024 elements | 835.9 | 205.1 | 4.08× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,450.0 | 600.0 | 4.08× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 522.9 | 128.0 | 4.09× faster |
| hstack | 1,024 elements | 1,429.3 | 349.6 | 4.09× faster |
| 2D vector subtraction | existing row, tuple as right operand | 447.7 | 109.5 | 4.09× faster |
| Output reuse: var | 512 × 3, float64 | 14,130.2 | 3,455.1 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| radians | 1,024 elements | 1,189.8 | 290.0 | 4.10× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 547.1 | 133.1 | 4.11× faster |
| integer divide | 3 elements, int64 | 514.5 | 125.0 | 4.12× faster |
| broadcast to | 3 elements | 1,597.5 | 387.0 | 4.13× faster |
| expand dims | 3 elements | 1,196.0 | 289.5 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,925.2 | 6,980.1 | 4.14× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,020.1 | 970.0 | 4.14× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 330.0 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 552.6 | 133.1 | 4.15× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 435.6 | 104.9 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 549.2 | 131.8 | 4.17× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 432.4 | 103.6 | 4.17× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 3,010.0 | 720.0 | 4.18× faster |
| full like | 3 elements | 640.0 | 153.0 | 4.18× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 460.3 | 109.8 | 4.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 1,500.0 | 4.20× faster |
| squared length | 1,024 elements | 866.5 | 206.1 | 4.20× faster |
| broadcast to | 1,024 elements | 1,613.0 | 383.5 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as left operand | 470.3 | 111.1 | 4.23× faster |
| 3D vector addition | existing row, tuple as right operand | 445.9 | 105.3 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 850.0 | 4.24× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 471.3 | 110.8 | 4.25× faster |
| ix  | 3 elements | 1,788.7 | 418.9 | 4.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 455.3 | 106.6 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,700.0 | 1,100.0 | 4.27× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,410.1 | 1,030.0 | 4.28× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 453.4 | 105.7 | 4.29× faster |
| array split | 1,024 elements | 4,409.6 | 1,025.5 | 4.30× faster |
| deg2rad | 1,024 elements | 1,245.3 | 289.0 | 4.31× faster |
| zeros like: dtype=bool | 8 elements | 820.0 | 190.0 | 4.32× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,495.2 | 3,350.0 | 4.33× faster |
| 2D vector subtraction | existing row, tuple as left operand | 456.6 | 105.4 | 4.33× faster |
| cumsum | 1,024 elements | 4,626.1 | 1,065.0 | 4.34× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 850.0 | 4.35× faster |
| operator.matmul | 3 elements | 428.0 | 98.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,485.2 | 3,310.1 | 4.38× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,985.0 | 910.1 | 4.38× faster |
| integer operator.true divide | 3 elements, int64 | 534.9 | 122.0 | 4.38× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 3D vector addition | existing row, tuple as left operand | 469.6 | 106.7 | 4.40× faster |
| full | 3 elements | 511.5 | 115.5 | 4.43× faster |
| 3D vector subtraction | existing row, tuple as right operand | 466.6 | 105.2 | 4.44× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 800.0 | 4.44× faster |
| unique: return index | 512 elements | 8,615.0 | 1,940.0 | 4.44× faster |
| split | 1,024 elements | 4,982.1 | 1,107.0 | 4.50× faster |
| array split | 3 elements | 3,889.0 | 863.5 | 4.50× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,890.3 | 5,945.0 | 4.52× faster |
| Output reuse: prod | 512 × 3, float64 | 4,310.0 | 950.0 | 4.54× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,505.0 | 770.0 | 4.55× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 490.2 | 107.3 | 4.57× faster |
| std | 1,024 elements | 5,980.1 | 1,305.5 | 4.58× faster |
| Arguments: var correction | 512 × 3, float64 | 15,310.2 | 3,340.0 | 4.58× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.1 | 320.0 | 4.59× faster |
| interp.unordered | 3 elements | 544.5 | 118.5 | 4.59× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 30,860.3 | 6,715.0 | 4.60× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.1 | 620.0 | 4.60× faster |
| meshgrid | two 3-element vectors | 7,210.6 | 1,566.5 | 4.60× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,305.0 | 500.0 | 4.61× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,500.0 | 540.1 | 4.63× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,420.1 | 1,600.0 | 4.64× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| split | 3 elements | 4,424.1 | 947.5 | 4.67× faster |
| linspace: endpoint=False | 512 samples | 2,900.0 | 620.0 | 4.68× faster |
| zeros like: dtype=bool | 512 elements | 890.0 | 190.0 | 4.68× faster |
| interp | 3 elements | 543.5 | 115.5 | 4.71× faster |
| argwhere | 1,024 elements | 3,498.8 | 741.9 | 4.72× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 220.0 | 4.73× faster |
| 3D vector dot product | pre-existing rows | 350.4 | 73.6 | 4.76× faster |
| inner | 3 elements | 433.5 | 91.0 | 4.76× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 170.0 | 4.76× faster |
| zeros like: dtype=float | 8 elements | 810.1 | 170.0 | 4.77× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.5 | 2,300.0 | 4.80× faster |
| repeat | 3 elements | 667.0 | 137.5 | 4.85× faster |
| 2D vector cross product | pre-existing rows | 352.5 | 72.6 | 4.86× faster |
| dot | 3 elements | 375.4 | 76.6 | 4.90× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.1 | 960.0 | 4.91× faster |
| Array method: mean | 1,024 elements | 1,577.0 | 320.0 | 4.93× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,940.0 | 1,000.0 | 4.94× faster |
| Output reuse: isneginf | 8 × 3, float64 | 840.1 | 170.0 | 4.94× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 360.0 | 4.94× faster |
| zeros like: dtype=float | 512 elements | 1,040.0 | 210.0 | 4.95× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,505.2 | 5,340.1 | 4.96× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,625.3 | 5,520.0 | 5.00× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,105.2 | 5,815.1 | 5.01× faster |
| 2D vector dot product | pre-existing rows | 370.6 | 73.3 | 5.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,325.2 | 5,780.1 | 5.07× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,405.3 | 5,780.0 | 5.09× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 300.0 | 5.10× faster |
| degrees | 1,024 elements | 1,187.8 | 232.3 | 5.11× faster |
| rad2deg | 1,024 elements | 1,188.0 | 231.0 | 5.14× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,750.0 | 920.0 | 5.16× faster |
| linalg.det | 32 × 32 | 6,321.0 | 1,221.3 | 5.18× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 360.0 | 5.25× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| array | 1,024 elements | 19,956.2 | 3,787.1 | 5.27× faster |
| Output reuse: logical or | 8 × 3, float64 | 950.0 | 180.0 | 5.28× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,480.2 | 5,000.0 | 5.30× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,030.1 | 1,705.0 | 5.30× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,650.2 | 5,030.0 | 5.30× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 330.0 | 5.30× faster |
| zeros like: dtype=int | 512 elements | 1,040.0 | 195.0 | 5.33× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,040.0 | 570.0 | 5.33× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,680.3 | 4,990.1 | 5.35× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,765.0 | 330.0 | 5.35× faster |
| cross | 1,024 × 3 | 17,177.2 | 3,147.1 | 5.46× faster |
| 3D vector squared length | pre-existing rows | 400.7 | 73.3 | 5.47× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.1 | 1,550.0 | 5.48× faster |
| Array protocol: contains | 1,024 int64 elements | 1,179.7 | 214.6 | 5.50× faster |
| determinant | 32 × 32 | 6,958.7 | 1,261.6 | 5.52× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,905.1 | 1,250.0 | 5.52× faster |
| Array method: mean | 3 elements | 1,416.5 | 255.5 | 5.54× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,890.1 | 520.0 | 5.56× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,280.0 | 590.0 | 5.56× faster |
| squared length | 3 elements | 404.5 | 72.3 | 5.59× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,290.0 | 230.0 | 5.61× faster |
| diagflat | 32 elements | 2,590.0 | 461.0 | 5.62× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,840.1 | 500.0 | 5.68× faster |
| ravel multi index | 1,024 elements | 3,732.0 | 654.0 | 5.71× faster |
| 2D vector squared length | pre-existing rows | 408.6 | 71.6 | 5.71× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,590.0 | 450.0 | 5.76× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.1 | 225.0 | 5.91× faster |
| nansum | 1,024 elements, finite/NaN | 4,605.6 | 779.0 | 5.91× faster |
| isclose | 1,024 elements | 10,406.1 | 1,759.5 | 5.91× faster |
| Arguments: unique options | 512 elements | 16,675.2 | 2,800.1 | 5.96× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,000.1 | 3,015.0 | 5.97× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,650.1 | 1,780.1 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 210.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,645.1 | 1,770.1 | 6.01× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 11,010.1 | 1,830.0 | 6.02× faster |
| Output reuse: amax | 8 × 3, float64 | 1,385.0 | 230.1 | 6.02× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 280.0 | 6.11× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,465.1 | 2,190.0 | 6.15× faster |
| hstack | 3 elements | 962.4 | 155.6 | 6.19× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 210.0 | 6.19× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,125.0 | 180.0 | 6.25× faster |
| around | 3 elements | 731.5 | 117.0 | 6.25× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,940.1 | 310.0 | 6.26× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,255.0 | 200.0 | 6.28× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 220.0 | 6.36× faster |
| outer | 3 elements | 1,145.5 | 180.0 | 6.36× faster |
| ones | 3 elements | 538.2 | 84.4 | 6.38× faster |
| argmax | 3 elements | 795.5 | 124.0 | 6.42× faster |
| random.uniform | 3 elements | 1,113.5 | 172.5 | 6.46× faster |
| argmin | 3 elements | 799.0 | 123.5 | 6.47× faster |
| sum | 1,024 elements | 1,114.3 | 171.3 | 6.50× faster |
| diagflat | 3 elements | 2,274.5 | 349.0 | 6.52× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.1 | 800.0 | 6.53× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 200.0 | 6.60× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,260.0 | 190.0 | 6.63× faster |
| zeros like | 1,024 elements | 986.3 | 148.7 | 6.63× faster |
| ones like | 3 elements | 806.5 | 121.5 | 6.64× faster |
| tile | 1,024 elements | 2,261.0 | 331.0 | 6.83× faster |
| argsort | 3 elements, non-monotonic | 900.5 | 131.5 | 6.85× faster |
| linspace | 1,024 elements | 3,152.1 | 458.1 | 6.88× faster |
| searchsorted | 3 elements | 665.0 | 96.0 | 6.93× faster |
| unique: return index | 8 elements | 2,780.0 | 400.0 | 6.95× faster |
| linspace: dtype=int64 | 8 samples | 3,355.0 | 480.0 | 6.99× faster |
| isneginf | 3 elements | 865.0 | 123.5 | 7.00× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,345.1 | 1,755.0 | 7.03× faster |
| allclose | 1,024 elements | 11,610.7 | 1,646.0 | 7.05× faster |
| linspace: dtype=float64 | 8 samples | 2,905.0 | 410.0 | 7.09× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 1,700.0 | 7.12× faster |
| any | 3 elements | 1,253.0 | 174.5 | 7.18× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,370.0 | 190.0 | 7.21× faster |
| fabs | 1,024 elements | 2,300.5 | 318.5 | 7.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| interp.unordered | 1,024 elements | 41,611.6 | 5,667.1 | 7.34× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,500.0 | 1,700.0 | 7.35× faster |
| round | 3 elements | 662.3 | 89.9 | 7.37× faster |
| zeros like | 3 elements | 682.3 | 92.0 | 7.42× faster |
| linspace: retstep=True | 8 samples | 2,700.0 | 360.0 | 7.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.5 | 1,000.0 | 7.50× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| prod | 3 elements | 1,006.5 | 133.0 | 7.57× faster |
| linspace: dtype=bool | 8 samples | 3,110.1 | 410.0 | 7.59× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,745.0 | 230.0 | 7.59× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| cumsum | 3 elements | 1,077.5 | 141.5 | 7.61× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,700.0 | 1,000.0 | 7.70× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 420.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,400.0 | 180.0 | 7.78× faster |
| Arguments: interp period | 8 elements | 5,830.0 | 740.1 | 7.88× faster |
| 2D vector squared distance | pre-existing rows | 613.1 | 77.0 | 7.96× faster |
| ptp | 3 elements | 1,501.0 | 187.0 | 8.03× faster |
| linspace: endpoint=False | 8 samples | 2,495.0 | 310.0 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,450.0 | 800.0 | 8.06× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 220.0 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| indices | 2 × 2 | 1,696.0 | 206.0 | 8.23× faster |
| any | 1,024 elements | 1,432.0 | 173.0 | 8.28× faster |
| amax | 3 elements | 944.7 | 113.1 | 8.35× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,840.0 | 220.0 | 8.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 750.0 | 8.53× faster |
| mean | 1,024 elements | 1,991.5 | 232.5 | 8.57× faster |
| squared distance | 3 elements | 620.2 | 72.1 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| interp.periodic | 3 elements | 5,675.1 | 655.5 | 8.66× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,850.0 | 210.0 | 8.81× faster |
| isposinf | 3 elements | 1,087.5 | 122.5 | 8.88× faster |
| 3D vector squared distance | pre-existing rows | 658.1 | 73.8 | 8.92× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,335.0 | 260.0 | 8.98× faster |
| amin | 3 elements | 958.9 | 106.3 | 9.02× faster |
| sum | 3 elements | 991.0 | 108.2 | 9.16× faster |
| roll | 1,024 elements | 4,821.1 | 521.5 | 9.24× faster |
| cumprod | 3 elements | 989.3 | 106.6 | 9.28× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 175.0 | 9.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| clip | 3 elements | 1,314.3 | 136.9 | 9.60× faster |
| Output reuse: any | 512 × 3, float64 | 4,910.0 | 510.0 | 9.63× faster |
| linalg.norm | 3 elements | 759.7 | 78.6 | 9.67× faster |
| 3D vector length (norm) | pre-existing rows | 800.9 | 80.1 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| 2D vector length (norm) | pre-existing rows | 801.7 | 79.9 | 10.03× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 230.0 | 10.22× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,960.0 | 190.0 | 10.32× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,512.8 | 1,887.0 | 10.34× faster |
| all | 3 elements | 1,188.7 | 114.2 | 10.41× faster |
| distance | 3 elements | 1,067.3 | 102.2 | 10.44× faster |
| 3D vector distance | pre-existing rows | 1,089.4 | 104.1 | 10.46× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.5 | 600.0 | 10.50× faster |
| 2D vector distance | pre-existing rows | 1,089.7 | 103.5 | 10.53× faster |
| nansum | 3 elements, finite/NaN | 2,439.0 | 228.5 | 10.67× faster |
| Output reuse: all | 512 × 3, float64 | 5,040.0 | 470.0 | 10.72× faster |
| mean | 3 elements | 1,776.5 | 164.5 | 10.80× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,707.2 | 1,711.0 | 10.93× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,865.1 | 790.0 | 11.22× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.5 | 600.0 | 11.58× faster |
| random.randint | 3 elements | 2,822.5 | 238.5 | 11.83× faster |
| unique: axis=0, return counts | 512 × 2 | 142,731.4 | 11,555.1 | 12.35× faster |
| determinant | 3 × 3 | 1,545.3 | 123.1 | 12.55× faster |
| unique: axis=0, return index | 512 × 2 | 140,626.3 | 11,120.1 | 12.65× faster |
| linalg.det | 3 × 3 | 1,482.2 | 117.1 | 12.66× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,785.1 | 220.0 | 12.66× faster |
| Output reuse: std | 8 × 3, float64 | 5,755.1 | 435.0 | 13.23× faster |
| roll | 3 elements | 4,509.6 | 339.0 | 13.30× faster |
| 3D vector normalization | pre-existing rows | 1,186.4 | 88.0 | 13.48× faster |
| normalize | 3 elements | 1,173.5 | 86.7 | 13.54× faster |
| Output reuse: var | 8 × 3, float64 | 5,290.1 | 390.0 | 13.56× faster |
| Arguments: unique equal nan | 8 elements | 5,030.1 | 370.0 | 13.59× faster |
| linspace | 3 elements | 2,477.4 | 181.2 | 13.67× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,191.4 | 11,250.1 | 13.97× faster |
| unique: return counts | 8 elements | 5,060.1 | 360.0 | 14.06× faster |
| 2D vector normalization | pre-existing rows | 1,239.1 | 87.3 | 14.19× faster |
| tile | 3 elements | 1,993.0 | 140.0 | 14.24× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,920.1 | 540.0 | 14.67× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,450.0 | 370.0 | 14.73× faster |
| nanmax | 3 elements, finite/NaN | 1,691.5 | 113.0 | 14.97× faster |
| Arguments: var correction | 8 × 3, float64 | 5,390.1 | 350.0 | 15.40× faster |
| nanmin | 3 elements, finite/NaN | 1,683.0 | 107.5 | 15.66× faster |
| argwhere | 3 elements | 1,663.3 | 106.1 | 15.68× faster |
| Array protocol: contains | 3 int64 elements | 1,016.4 | 64.6 | 15.73× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,730.1 | 360.0 | 15.92× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,615.0 | 350.0 | 16.04× faster |
| Arguments: unique options | 8 elements | 8,910.1 | 550.0 | 16.20× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,435.1 | 580.0 | 16.27× faster |
| Arguments: std correction | 8 × 3, float64 | 5,650.0 | 340.0 | 16.62× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,325.0 | 320.0 | 16.64× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 191,362.5 | 11,385.1 | 16.81× faster |
| std | 3 elements | 5,200.6 | 212.5 | 24.47× faster |
| unique | 3 elements | 5,300.0 | 192.8 | 27.49× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,475.2 | 640.0 | 30.43× faster |
| isclose | 3 elements | 8,495.1 | 263.5 | 32.24× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,270.2 | 660.0 | 35.26× faster |
| unique: axis=0, return index | 8 × 2 | 17,015.1 | 470.0 | 36.20× faster |
| unique: axis=0, return counts | 8 × 2 | 19,275.2 | 500.0 | 38.55× faster |
| allclose | 3 elements | 9,611.1 | 150.5 | 63.86× faster |
| Array protocol: repr | 3 int64 elements | 13,545.1 | 109.7 | 123.47× faster |
| cross | 3 elements | 11,800.1 | 95.3 | 123.82× faster |
| 3D vector cross product | pre-existing rows | 11,580.1 | 91.4 | 126.70× faster |
| coplanar | 4 points | 13,566.7 | 51.5 | 263.43× faster |
| coplanar | 1,024 points | 680,987.5 | 1,041.5 | 653.85× faster |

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
