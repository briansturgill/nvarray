# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 17:08 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1967/1997**
Median nvarray vs NumPy: **2.14× faster** · Average nvarray vs NumPy: **3.60× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: max **NumPy wins** | 1,024 elements | 467.5 | 895.7 | 1.92× slower |
| fmin.different **NumPy wins** | 1,024 elements | 418.0 | 788.0 | 1.89× slower |
| fmin **NumPy wins** | 1,024 elements | 449.5 | 821.0 | 1.83× slower |
| fmax **NumPy wins** | 1,024 elements | 451.5 | 824.5 | 1.83× slower |
| Array method: min **NumPy wins** | 1,024 elements | 477.4 | 853.5 | 1.79× slower |
| maximum **NumPy wins** | 1,024 elements | 430.5 | 646.4 | 1.50× slower |
| minimum **NumPy wins** | 1,024 elements | 441.6 | 638.2 | 1.45× slower |
| divide **NumPy wins** | 1,024 elements | 458.1 | 654.0 | 1.43× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,465.9 | 2,021.7 | 1.38× slower |
| ptp **NumPy wins** | 1,024 elements | 1,549.0 | 2,076.5 | 1.34× slower |
| true divide **NumPy wins** | 1,024 elements | 485.4 | 647.2 | 1.33× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 850.0 | 1,080.0 | 1.27× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 860.0 | 1,080.0 | 1.26× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,292.1 | 1,604.4 | 1.24× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 880.0 | 1,090.0 | 1.24× slower |
| log1p **NumPy wins** | 1,024 elements | 5,346.0 | 6,621.5 | 1.24× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 845.0 | 1,020.0 | 1.21× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 800.0 | 860.0 | 1.07× slower |
| 2D log10 finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 16,100.0 | 17,000.0 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 69.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.5 | 1.04× slower |
| Array method: tobytes **NumPy wins** | 1,024 elements | 212.4 | 219.9 | 1.04× slower |
| Output reuse: trunc **NumPy wins** | 512 × 3, float64 | 470.0 | 480.0 | 1.02× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 11,050.0 | 11,225.0 | 1.02× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.0 | 1.01× slower |
| asarray **NumPy wins** | 3 elements | 67.5 | 68.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 55.9 | 56.2 | 1.01× slower |
| arccos **NumPy wins** | 1,024 elements | 4,285.4 | 4,302.4 | 1.00× slower |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 10,515.0 | 1.00× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,000.0 | 11,900.0 | 1.01× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,811.4 | 86,075.4 | 1.01× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 19,899.5 | 1.01× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 14,500.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 21,500.0 | 1.01× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 13,900.0 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,755.0 | 9,595.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 11,900.0 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| Array protocol: len | 1,024 int64 elements | 56.7 | 55.7 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 7,429.9 | 1.02× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 9,800.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 16,950.0 | 1.02× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,350.0 | 19,900.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 21,700.0 | 1.02× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,900.0 | 12,600.0 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,345.0 | 7,170.0 | 1.02× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,435.0 | 6,269.9 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 5,690.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 6,060.0 | 1.03× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,200.0 | 13,800.0 | 1.03× faster |
| cos | 1,024 elements | 4,419.4 | 4,292.5 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,105.9 | 74,884.9 | 1.03× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 11,450.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,150.0 | 14,700.0 | 1.03× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,750.0 | 11,400.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,650.0 | 11,300.0 | 1.03× faster |
| sinh | 1,024 elements | 6,430.5 | 6,230.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 9,300.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,525.0 | 5,350.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 9,100.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 4,810.0 | 1.03× faster |
| arcsinh | 1,024 elements | 7,249.5 | 7,008.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 12,600.0 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 9,800.0 | 1.04× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 11,900.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,500.0 | 1.04× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 450.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,307.0 | 4,122.0 | 1.04× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,700.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 5,570.0 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,825.0 | 5,520.0 | 1.06× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 900.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,400.0 | 8,900.0 | 1.06× faster |
| arctan2 | 1,024 elements | 8,665.2 | 8,202.4 | 1.06× faster |
| log10 | 1,024 elements | 5,572.5 | 5,264.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 11,900.0 | 1.06× faster |
| arctan | 1,024 elements | 3,588.5 | 3,378.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 17,220.0 | 16,203.0 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 12,000.0 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,600.0 | 1.07× faster |
| Array method: tolist | 3 elements | 134.7 | 125.9 | 1.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 10,900.0 | 1.07× faster |
| Output reuse: maximum | 512 × 3, float64 | 830.0 | 770.0 | 1.08× faster |
| sin | 1,024 elements | 4,132.7 | 3,820.3 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,500.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,500.0 | 1.08× faster |
| tan | 1,024 elements | 4,469.7 | 4,125.1 | 1.08× faster |
| sqrt | 1,024 elements | 586.0 | 540.0 | 1.09× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 405.0 | 1.09× faster |
| sin out | 512 elements | 2,365.0 | 2,170.0 | 1.09× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 1,100.0 | 1.09× faster |
| Output reuse: minimum | 512 × 3, float64 | 840.0 | 770.0 | 1.09× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 269.3 | 244.5 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,500.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,500.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.8 | 87.5 | 1.11× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 9,130.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 4,200.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 400.0 | 1.12× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 799.5 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,653.4 | 50,998.4 | 1.13× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 405.0 | 1.14× faster |
| Output reuse: isnan | 512 × 3, float64 | 455.0 | 400.0 | 1.14× faster |
| expm1 | 1,024 elements | 4,402.0 | 3,866.0 | 1.14× faster |
| bincount | 1,024 elements | 1,254.0 | 1,100.5 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,300.0 | 1.14× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,960.4 | 66,294.9 | 1.15× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 8,300.0 | 1.16× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 405.0 | 1.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,835.0 | 11,920.0 | 1.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,895.0 | 11,970.0 | 1.16× faster |
| pow | 1,024 elements | 7,201.6 | 6,183.9 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 815.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| logical and | 1,024 elements | 757.1 | 645.9 | 1.17× faster |
| interp | 1,024 elements | 3,273.0 | 2,789.5 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,300.0 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,300.0 | 1.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,400.0 | 11,390.0 | 1.18× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,200.0 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,200.0 | 1.18× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 2,400.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,200.0 | 1.19× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 152.5 | 128.0 | 1.19× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,225.0 | 1,865.0 | 1.19× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,800.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 188.5 | 157.5 | 1.20× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 500.0 | 1.20× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,290.0 | 4,390.0 | 1.21× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 380.0 | 1.21× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,670.0 | 6,330.0 | 1.21× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,800.0 | 1.22× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,770.0 | 21,185.0 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 5,709.9 | 1.22× faster |
| power | 1,024 elements | 7,166.2 | 5,880.0 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 410.0 | 1.22× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 335.0 | 1.22× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 650.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 390.0 | 1.23× faster |
| Array method: ravel | 3 elements | 113.7 | 92.3 | 1.23× faster |
| zeros | 1,024 elements | 202.0 | 163.5 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| amax | 1,024 elements | 1,012.2 | 812.9 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,650.0 | 1.25× faster |
| unique | 1,024 elements | 8,214.3 | 6,582.1 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 4,230.0 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 2,200.0 | 1.25× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| in-place power | 1,024 elements | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 800.0 | 1.25× faster |
| log2 | 1,024 elements | 3,851.5 | 3,075.5 | 1.25× faster |
| right shift | 1,024 elements | 544.3 | 434.0 | 1.25× faster |
| exp | 1,024 elements | 4,635.5 | 3,693.0 | 1.26× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 350.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 167.5 | 133.1 | 1.26× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 2,500.0 | 1.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 232.5 | 184.1 | 1.26× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 830.0 | 1.27× faster |
| Output reuse: logical not | 512 × 3, float64 | 950.0 | 750.0 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,670.0 | 20,240.0 | 1.27× faster |
| Array method: transpose | 3 elements | 196.0 | 154.5 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 1,100.0 | 1.27× faster |
| Array method: prod | 1,024 elements | 2,392.0 | 1,867.0 | 1.28× faster |
| amin | 1,024 elements | 1,028.5 | 801.7 | 1.28× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,050.0 | 8,600.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,580.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 2,400.0 | 1.29× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 285.0 | 1.30× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,250.0 | 2,500.0 | 1.30× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,000.0 | 1.30× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 300.0 | 1.30× faster |
| nvarray | 3 elements | 130.6 | 100.4 | 1.30× faster |
| subtract | 1,024 elements | 441.1 | 338.8 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| operator.right shift | 1,024 elements | 569.1 | 435.2 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,424.9 | 20,200.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 114.6 | 87.6 | 1.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 2,100.0 | 1.31× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 290.0 | 1.31× faster |
| random.rand | 1,024 elements | 3,829.0 | 2,919.5 | 1.31× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 710.0 | 540.0 | 1.31× faster |
| logical xor | 1,024 elements | 856.6 | 651.2 | 1.32× faster |
| hypot | 1,024 elements | 4,309.8 | 3,266.6 | 1.32× faster |
| Output reuse: sign | 512 × 3, float64 | 965.0 | 730.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,339.2 | 1,012.0 | 1.32× faster |
| sqrt out | 512 elements | 510.0 | 385.0 | 1.32× faster |
| empty | 1,024 elements | 153.3 | 115.6 | 1.33× faster |
| add | 1,024 elements | 432.2 | 324.9 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,529.9 | 21,330.0 | 1.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 2,200.0 | 1.34× faster |
| trunc | 1,024 elements | 388.5 | 289.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,654.9 | 21,315.0 | 1.34× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,174.9 | 20,180.0 | 1.35× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,525.0 | 20,214.9 | 1.36× faster |
| ceil | 1,024 elements | 371.6 | 272.9 | 1.36× faster |
| floor | 1,024 elements | 373.5 | 274.2 | 1.36× faster |
| log | 1,024 elements | 4,402.0 | 3,229.0 | 1.36× faster |
| arange | 1,024 elements | 629.0 | 460.1 | 1.37× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 270.0 | 1.37× faster |
| rint | 1,024 elements | 382.5 | 279.0 | 1.37× faster |
| multiply | 1,024 elements | 439.9 | 320.7 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 4,000.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 6,900.0 | 1.38× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,804.9 | 20,190.0 | 1.38× faster |
| zeros | 3 elements | 129.2 | 93.8 | 1.38× faster |
| square | 1,024 elements | 393.5 | 285.5 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| isfinite | 1,024 elements | 350.5 | 254.0 | 1.38× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 420.0 | 1.38× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 8,600.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,850.0 | 7,800.0 | 1.39× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 280.0 | 1.39× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 8,100.0 | 1.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 745.0 | 1.40× faster |
| abs | 1,024 elements | 367.3 | 262.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 750.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| random.seed | seed value | 1,374.5 | 979.5 | 1.40× faster |
| count nonzero | 1,024 elements | 534.5 | 380.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,100.0 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 640.0 | 1.41× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 270.0 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,200.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,829.9 | 5,554.9 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,700.0 | 8,300.0 | 1.41× faster |
| fromiter | 1,024 elements | 13,440.0 | 9,517.0 | 1.41× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,370.0 | 970.0 | 1.41× faster |
| Array method: tolist.rows | 3 × 3 float64 | 373.0 | 263.0 | 1.42× faster |
| integer negative | 1,024 elements, int64 | 379.4 | 267.2 | 1.42× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 6,900.0 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,906.8 | 2,046.0 | 1.42× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 450.0 | 1.42× faster |
| Output reuse: multiply | 512 × 3, float64 | 640.0 | 450.0 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,999.9 | 3,510.0 | 1.42× faster |
| Output reuse: sin | 8 × 3, float64 | 385.0 | 270.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 280.0 | 1.43× faster |
| isnan | 1,024 elements | 364.0 | 254.5 | 1.43× faster |
| Output reuse: round | 512 × 3, float64 | 1,030.0 | 720.0 | 1.43× faster |
| nvarray | 1,024 elements | 213.8 | 149.3 | 1.43× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 300.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,184.9 | 826.2 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| argmax | 1,024 elements | 1,038.5 | 723.5 | 1.44× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,380.0 | 960.0 | 1.44× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.0 | 1,565.0 | 1.44× faster |
| integer operator.negative | 1,024 elements, int64 | 378.0 | 262.2 | 1.44× faster |
| where(condition): 1d | 8 elements | 310.0 | 215.0 | 1.44× faster |
| atleast 1d | 1,024 elements | 217.0 | 150.5 | 1.44× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 900.0 | 1.44× faster |
| concatenate | 3 elements | 410.5 | 284.0 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 560.0 | 1.45× faster |
| Output reuse: clip | 512 × 3, float64 | 1,940.0 | 1,340.0 | 1.45× faster |
| isinf | 1,024 elements | 369.0 | 254.5 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,140.0 | 4,920.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 2,200.0 | 1.45× faster |
| expm1 | 3 elements | 392.0 | 269.5 | 1.45× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,350.0 | 2,300.0 | 1.46× faster |
| logical not | 1,024 elements | 676.9 | 463.8 | 1.46× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 650.0 | 1.46× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 260.0 | 1.46× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 260.0 | 1.46× faster |
| absolute | 1,024 elements | 385.6 | 263.2 | 1.47× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| empty | 3 elements | 127.3 | 86.6 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,595.0 | 2,445.0 | 1.47× faster |
| divmod | 1,024 elements | 5,240.0 | 3,562.1 | 1.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 720.0 | 1.47× faster |
| rad2deg | 3 elements | 216.3 | 146.9 | 1.47× faster |
| flip | 1,024 elements | 343.5 | 233.0 | 1.47× faster |
| squeeze | 1 × 3 | 233.0 | 158.0 | 1.47× faster |
| Output reuse: square | 8 × 3, float64 | 295.0 | 200.0 | 1.48× faster |
| flip | 3 elements | 349.0 | 236.5 | 1.48× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| concatenate | 1,024 elements | 728.5 | 492.5 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,279.4 | 864.5 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Array method: reshape | 3 elements | 168.2 | 113.6 | 1.48× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 410.0 | 1.49× faster |
| negative | 1,024 elements | 394.5 | 265.1 | 1.49× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 850.0 | 570.0 | 1.49× faster |
| degrees | 3 elements | 216.9 | 145.2 | 1.49× faster |
| operator.divmod | 1,024 elements | 1,911.1 | 1,278.0 | 1.50× faster |
| radians | 3 elements | 217.7 | 145.3 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,800.0 | 1.50× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,050.0 | 700.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Output reuse: signbit | 512 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| integer less | 1,024 elements, int64 | 397.9 | 265.0 | 1.50× faster |
| array | 3 elements | 219.6 | 146.1 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 700.0 | 465.0 | 1.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 4,700.0 | 1.51× faster |
| integer divmod | 1,024 elements, int64 | 2,001.8 | 1,325.6 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 8,000.0 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,950.0 | 1,950.0 | 1.51× faster |
| indices | 32 × 32 | 2,376.5 | 1,568.0 | 1.52× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,100.0 | 1.52× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,240.0 | 1.52× faster |
| pow | 3 elements | 256.3 | 168.7 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 460.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,350.0 | 2,200.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,185.0 | 4,060.0 | 1.52× faster |
| greater | 1,024 elements | 414.3 | 271.9 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 450.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,205.0 | 4,040.0 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,625.6 | 1,058.0 | 1.54× faster |
| atleast 1d | 3 elements | 217.5 | 141.5 | 1.54× faster |
| deg2rad | 3 elements | 214.8 | 139.7 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 398.4 | 259.1 | 1.54× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 398.3 | 258.6 | 1.54× faster |
| float64 | scalar 3 | 124.0 | 80.5 | 1.54× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 370.0 | 1.54× faster |
| var | 3 elements | 4,773.0 | 3,097.0 | 1.54× faster |
| Output reuse: exp | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| sign | 1,024 elements | 717.6 | 463.4 | 1.55× faster |
| remainder | 3 elements | 261.6 | 168.9 | 1.55× faster |
| exp | 3 elements | 371.0 | 239.5 | 1.55× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,640.8 | 1,058.5 | 1.55× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 290.0 | 1.55× faster |
| float64 | scalar 1,024 | 125.0 | 80.5 | 1.55× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,845.0 | 1,830.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,600.0 | 8,100.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,700.0 | 1.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 840.0 | 1.56× faster |
| left shift | 1,024 elements | 529.8 | 339.7 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 7,500.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| integer not equal | 1,024 elements, int64 | 436.1 | 277.9 | 1.57× faster |
| less | 1,024 elements | 407.6 | 259.5 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| power | 3 elements | 272.4 | 173.1 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.0 | 7,400.0 | 1.57× faster |
| add | 3 elements | 251.9 | 160.0 | 1.57× faster |
| mod | 3 elements | 251.9 | 160.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 950.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,200.0 | 1.58× faster |
| integer remainder | 1,024 elements, int64 | 1,675.5 | 1,059.4 | 1.58× faster |
| var | 1,024 elements | 5,556.5 | 3,509.5 | 1.58× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 600.0 | 1.58× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,400.0 | 1.58× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 240.0 | 1.58× faster |
| iterable | 1,024 elements | 112.5 | 71.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,300.0 | 6,500.0 | 1.58× faster |
| Array protocol: unpickle | 3 int64 elements | 2,523.7 | 1,590.5 | 1.59× faster |
| Array method: copy | 1,024 elements | 330.4 | 208.2 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| iterable | 3 elements | 112.0 | 70.5 | 1.59× faster |
| floor divide | 1,024 elements | 4,839.5 | 3,045.2 | 1.59× faster |
| integer operator.less | 1,024 elements, int64 | 432.1 | 271.7 | 1.59× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,320.0 | 830.0 | 1.59× faster |
| Array method: astype | 1,024 elements | 462.4 | 290.7 | 1.59× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| less equal | 1,024 elements | 420.1 | 263.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,450.0 | 5,900.0 | 1.60× faster |
| integer subtract | 1,024 elements, int64 | 474.1 | 295.1 | 1.61× faster |
| equal | 1,024 elements | 420.5 | 261.3 | 1.61× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 490.0 | 1.61× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 310.0 | 1.61× faster |
| Array method: copy | 3 elements | 173.2 | 107.3 | 1.61× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 840.0 | 520.0 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 485.0 | 300.0 | 1.62× faster |
| greater equal | 1,024 elements | 426.0 | 263.4 | 1.62× faster |
| bitwise and | 1,024 elements | 488.4 | 301.7 | 1.62× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,100.0 | 1.62× faster |
| Array method: all | 1,024 elements | 786.3 | 485.4 | 1.62× faster |
| integer equal | 1,024 elements, int64 | 424.3 | 261.6 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 7,150.0 | 1.62× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 750.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 6,700.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 6,200.0 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 422.6 | 259.3 | 1.63× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,750.0 | 2,300.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 6,500.0 | 1.63× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 1,900.0 | 1.63× faster |
| random.uniform | 1,024 elements | 4,812.0 | 2,945.5 | 1.63× faster |
| operator.left shift | 1,024 elements | 536.7 | 328.4 | 1.63× faster |
| subtract | 3 elements | 245.0 | 149.9 | 1.63× faster |
| multiply | 3 elements | 244.9 | 149.8 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 550.0 | 1.64× faster |
| fabs | 3 elements | 237.5 | 145.0 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,149.5 | 700.0 | 1.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| integer operator.invert | 1,024 elements, int64 | 453.6 | 275.7 | 1.65× faster |
| mod | 1,024 elements | 4,868.7 | 2,953.0 | 1.65× faster |
| integer greater | 1,024 elements, int64 | 426.0 | 258.2 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| sin out | 8 elements | 330.0 | 200.0 | 1.65× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| around.decimals | 1,024 elements | 2,180.0 | 1,318.0 | 1.65× faster |
| integer operator.less equal | 1,024 elements, int64 | 432.6 | 261.1 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 6,450.0 | 1.66× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: take clip | 8 × 3, float64 | 850.0 | 510.0 | 1.67× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| integer abs | 1,024 elements, int64 | 466.6 | 279.6 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 434.0 | 259.9 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,620.0 | 970.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 329.0 | 196.6 | 1.67× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,150.0 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,425.0 | 9,200.0 | 1.68× faster |
| round.decimals | 1,024 elements | 2,184.0 | 1,301.5 | 1.68× faster |
| bitwise invert | 1,024 elements | 471.2 | 280.4 | 1.68× faster |
| integer absolute | 1,024 elements, int64 | 465.1 | 276.7 | 1.68× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 640.0 | 1.69× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| Array method: flatten | 3 elements | 188.1 | 111.2 | 1.69× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 5,000.0 | 2,950.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 330.0 | 1.70× faster |
| bitwise not | 1,024 elements | 448.7 | 264.2 | 1.70× faster |
| remainder | 1,024 elements | 5,080.2 | 2,988.5 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| in-place floor divide | 3 elements | 850.0 | 500.0 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,734.0 | 11,011.0 | 1.70× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,150.0 | 4,200.0 | 1.70× faster |
| prod | 1,024 elements | 2,212.0 | 1,299.0 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 509.7 | 299.3 | 1.70× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 490.6 | 287.7 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 1,190.0 | 1.71× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 170.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,050.0 | 1.71× faster |
| integer operator.subtract | 1,024 elements, int64 | 501.1 | 292.8 | 1.71× faster |
| integer add | 1,024 elements, int64 | 480.2 | 280.2 | 1.71× faster |
| operator.xor | 1,024 elements | 509.1 | 297.0 | 1.71× faster |
| floor divide | 3 elements | 250.1 | 145.9 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 210.0 | 1.71× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 175.0 | 1.71× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| vecdot | 1,024 elements | 848.5 | 494.5 | 1.72× faster |
| bincount | 3 elements | 243.0 | 141.5 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,950.0 | 2,300.0 | 1.72× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,500.0 | 3,200.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| integer operator.equal | 1,024 elements, int64 | 444.4 | 257.6 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| not equal | 1,024 elements | 448.5 | 259.1 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,500.0 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,238.0 | 2,444.5 | 1.73× faster |
| Output reuse: rint | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| integer multiply | 1,024 elements, int64 | 640.8 | 368.9 | 1.74× faster |
| integer operator.absolute | 1,024 elements, int64 | 456.3 | 262.3 | 1.74× faster |
| bitwise xor | 1,024 elements | 495.2 | 284.5 | 1.74× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| bitwise or | 1,024 elements | 522.6 | 297.0 | 1.76× faster |
| take | 1,024 elements | 1,363.0 | 774.0 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 3,000.0 | 1.77× faster |
| copysign | 3 elements | 259.0 | 146.5 | 1.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 643.0 | 363.6 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| invert | 1,024 elements | 468.7 | 264.9 | 1.77× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,300.0 | 4,120.0 | 1.77× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 424.3 | 238.3 | 1.78× faster |
| 2D vector addition | pre-existing rows | 263.7 | 148.0 | 1.78× faster |
| logical or | 1,024 elements | 752.2 | 421.6 | 1.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| frombuffer.writable | 3 elements | 186.0 | 104.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| integer operator.add | 1,024 elements, int64 | 499.9 | 279.3 | 1.79× faster |
| 2D vector subtraction | pre-existing rows | 265.4 | 148.2 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.0 | 147.1 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 295.0 | 1.80× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 6,700.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 4,000.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| in-place mod | 3 elements | 900.0 | 500.0 | 1.80× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 500.0 | 1.80× faster |
| argmin | 1,024 elements | 1,048.0 | 581.5 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,050.0 | 2,800.0 | 1.80× faster |
| fromiter | 3 elements | 432.5 | 239.5 | 1.81× faster |
| sinh | 3 elements | 265.5 | 146.5 | 1.81× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,450.0 | 800.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| arcsinh | 3 elements | 266.5 | 147.0 | 1.81× faster |
| arctan2 | 3 elements | 269.7 | 148.6 | 1.81× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 325.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 186.5 | 102.5 | 1.82× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| integer maximum | 1,024 elements, int64 | 435.2 | 238.3 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,300.0 | 6,700.0 | 1.84× faster |
| Output reuse: less | 512 × 3, float64 | 625.0 | 340.0 | 1.84× faster |
| outer | 1,024 elements | 6,465.5 | 3,517.0 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,950.0 | 6,500.0 | 1.84× faster |
| logical or | 3 elements | 246.5 | 133.8 | 1.84× faster |
| logical xor | 3 elements | 242.7 | 131.7 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 7,000.0 | 1.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: greater equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| signbit | 1,024 elements | 332.5 | 179.5 | 1.85× faster |
| interp.periodic | 1,024 elements | 24,700.0 | 13,333.0 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,709.0 | 10,605.5 | 1.86× faster |
| log10 | 3 elements | 264.0 | 142.0 | 1.86× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,450.0 | 1.86× faster |
| fmin | 3 elements | 273.0 | 146.5 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,200.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,100.0 | 2,200.0 | 1.86× faster |
| integer divmod | 3 elements, int64 | 538.2 | 288.7 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,900.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,000.0 | 5,900.0 | 1.86× faster |
| operator.divmod | 3 elements | 562.5 | 301.7 | 1.86× faster |
| empty like | 3 elements | 201.5 | 108.0 | 1.87× faster |
| divide | 3 elements | 237.6 | 127.3 | 1.87× faster |
| array split | 1,024 elements | 4,431.0 | 2,374.0 | 1.87× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 3,000.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,200.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| true divide | 3 elements | 248.1 | 132.3 | 1.88× faster |
| ndim | 3 elements | 159.5 | 85.0 | 1.88× faster |
| fmax | 3 elements | 270.0 | 143.5 | 1.88× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| square | 3 elements | 240.0 | 127.5 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,300.0 | 1.89× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,900.0 | 6,300.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 6,300.0 | 1.89× faster |
| 3D vector component-wise multiplication | pre-existing rows | 282.5 | 149.4 | 1.89× faster |
| unique: return counts | 512 elements | 7,605.0 | 4,020.0 | 1.89× faster |
| ndim | 1,024 elements | 161.0 | 85.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,450.0 | 3,400.0 | 1.90× faster |
| arange | 3 elements | 272.1 | 143.2 | 1.90× faster |
| integer power | 1,024 elements, int64 | 1,523.3 | 801.2 | 1.90× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,504.9 | 16,010.0 | 1.91× faster |
| integer operator.not equal | 1,024 elements, int64 | 495.3 | 259.7 | 1.91× faster |
| 3D vector subtraction | pre-existing rows | 283.9 | 148.8 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| rint | 3 elements | 231.5 | 121.0 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 5,900.0 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 590.0 | 1.92× faster |
| maximum | 3 elements | 245.3 | 128.0 | 1.92× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,450.0 | 1,800.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| Output reuse: vecdot | 8 × 3, float64 | 575.0 | 300.0 | 1.92× faster |
| trunc | 3 elements | 253.0 | 132.0 | 1.92× faster |
| atleast 2d | 1,024 elements | 399.0 | 207.5 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| copy | 1,024 elements | 445.5 | 231.5 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,300.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 5,700.0 | 1.93× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,450.0 | 15,250.0 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,226.8 | 635.0 | 1.93× faster |
| integer divide | 1,024 elements, int64 | 1,226.9 | 634.7 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 870.0 | 450.0 | 1.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 6,400.0 | 1.94× faster |
| atleast 2d | 3 elements | 398.5 | 205.5 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,496.6 | 771.5 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 670.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,300.0 | 1,700.0 | 1.94× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 340.0 | 1.94× faster |
| integer operator.power | 1,024 elements, int64 | 1,507.1 | 771.5 | 1.95× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,150.0 | 1,100.0 | 1.95× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 393.5 | 201.0 | 1.96× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,000.0 | 5,600.0 | 1.96× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,700.0 | 2,900.0 | 1.97× faster |
| 3D vector addition | pre-existing rows | 288.2 | 146.6 | 1.97× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,515.0 | 770.0 | 1.97× faster |
| linalg.norm | 1,024 elements | 1,188.5 | 600.8 | 1.98× faster |
| arcsin | 3 elements | 253.0 | 127.5 | 1.98× faster |
| minimum | 3 elements | 243.5 | 122.7 | 1.98× faster |
| Array method: astype | 3 elements | 223.8 | 112.7 | 1.99× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,253.8 | 631.0 | 1.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 920.0 | 1.99× faster |
| integer power | 3 elements, int64 | 239.4 | 120.3 | 1.99× faster |
| array split | 3 elements | 3,836.0 | 1,927.0 | 1.99× faster |
| integer floor divide | 3 elements, int64 | 239.2 | 120.1 | 1.99× faster |
| hypot | 3 elements | 254.5 | 127.7 | 1.99× faster |
| Array protocol: pickle | 3 int64 elements | 3,946.5 | 1,978.1 | 2.00× faster |
| floor | 3 elements | 217.6 | 109.0 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 600.0 | 2.00× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 510.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 650.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 650.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 550.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: astype dtype | 8 × 3, float64 | 280.0 | 140.0 | 2.00× faster |
| integer pow | 3 elements, int64 | 239.1 | 119.5 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,404.9 | 16,190.0 | 2.00× faster |
| log1p | 3 elements | 258.5 | 129.0 | 2.00× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,370.0 | 4,160.0 | 2.01× faster |
| greater | 3 elements | 248.8 | 123.6 | 2.01× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,540.0 | 1,260.0 | 2.02× faster |
| equal | 3 elements | 249.9 | 123.7 | 2.02× faster |
| normalize | 1,024 elements | 1,978.0 | 978.8 | 2.02× faster |
| ceil | 3 elements | 218.4 | 107.8 | 2.03× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,700.0 | 2.04× faster |
| integer mod | 3 elements, int64 | 245.2 | 120.0 | 2.04× faster |
| integer multiply | 3 elements, int64 | 241.6 | 118.1 | 2.05× faster |
| integer not equal | 3 elements, int64 | 241.4 | 117.9 | 2.05× faster |
| arctan | 3 elements | 254.0 | 124.0 | 2.05× faster |
| integer equal | 3 elements, int64 | 253.2 | 123.6 | 2.05× faster |
| less equal | 3 elements | 247.8 | 120.8 | 2.05× faster |
| split | 1,024 elements | 5,026.0 | 2,450.0 | 2.05× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 390.0 | 190.0 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 243.5 | 118.3 | 2.06× faster |
| isfinite | 3 elements | 236.0 | 114.5 | 2.06× faster |
| less | 3 elements | 262.4 | 127.3 | 2.06× faster |
| tan | 3 elements | 217.9 | 105.7 | 2.06× faster |
| integer less equal | 3 elements, int64 | 241.0 | 116.9 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 660.0 | 320.0 | 2.06× faster |
| greater equal | 3 elements | 261.1 | 126.4 | 2.07× faster |
| right shift | 3 elements | 241.2 | 116.6 | 2.07× faster |
| not equal | 3 elements | 247.3 | 119.4 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| integer greater | 3 elements, int64 | 242.6 | 116.8 | 2.08× faster |
| signbit | 3 elements | 238.5 | 114.5 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| diagonal | 32 × 32 | 526.5 | 252.5 | 2.09× faster |
| cos | 3 elements | 219.8 | 105.4 | 2.09× faster |
| sin | 3 elements | 219.8 | 105.4 | 2.09× faster |
| bitwise or | 3 elements | 258.2 | 123.7 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: take | 512 × 3, float64 | 2,050.0 | 980.0 | 2.09× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,384.9 | 1,140.0 | 2.09× faster |
| Output reuse: divide | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| log2 | 3 elements | 258.0 | 123.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,050.0 | 500.0 | 2.10× faster |
| integer remainder | 3 elements, int64 | 253.8 | 120.8 | 2.10× faster |
| diagonal | 1 × 3 | 527.0 | 250.5 | 2.10× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 399.7 | 189.9 | 2.10× faster |
| logical and | 3 elements | 257.7 | 122.2 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| invert | 3 elements | 213.7 | 101.0 | 2.12× faster |
| where | 1,024 elements | 1,062.9 | 502.3 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| bitwise and | 3 elements | 246.2 | 116.2 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,550.0 | 2.12× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 850.0 | 400.0 | 2.12× faster |
| bitwise xor | 3 elements | 247.4 | 116.4 | 2.13× faster |
| isinf | 3 elements | 244.5 | 115.0 | 2.13× faster |
| left shift | 3 elements | 260.9 | 122.6 | 2.13× faster |
| integer operator.not equal | 3 elements, int64 | 263.8 | 123.9 | 2.13× faster |
| integer subtract | 3 elements, int64 | 242.5 | 113.8 | 2.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,455.0 | 15,219.9 | 2.13× faster |
| 2D vector component-wise division | pre-existing rows | 259.6 | 121.5 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| empty like | 1,024 elements | 227.0 | 106.0 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,500.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| integer absolute | 3 elements, int64 | 217.7 | 101.4 | 2.15× faster |
| isnan | 3 elements | 247.0 | 115.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 2,000.0 | 2.15× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| integer less | 3 elements, int64 | 253.4 | 117.8 | 2.15× faster |
| logical not | 3 elements | 224.3 | 104.0 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,350.0 | 7,100.0 | 2.16× faster |
| column stack | 1,024 elements | 1,799.5 | 831.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,950.0 | 6,900.0 | 2.17× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| frombuffer | 3 elements | 221.0 | 102.0 | 2.17× faster |
| frombuffer | 1,024 elements | 221.0 | 102.0 | 2.17× faster |
| integer negative | 3 elements, int64 | 214.6 | 99.0 | 2.17× faster |
| fmin.different | 3 elements | 238.5 | 110.0 | 2.17× faster |
| sign | 3 elements | 219.8 | 101.2 | 2.17× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 550.0 | 2.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,180.0 | 540.0 | 2.19× faster |
| size | 1,024 elements | 197.0 | 90.0 | 2.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 6,850.0 | 2.19× faster |
| integer minimum | 3 elements, int64 | 239.4 | 109.1 | 2.19× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer operator.power | 3 elements, int64 | 259.4 | 117.9 | 2.20× faster |
| 3D vector component-wise division | pre-existing rows | 271.0 | 122.8 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,800.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,300.0 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 5,750.0 | 2.21× faster |
| absolute | 3 elements | 218.5 | 98.9 | 2.21× faster |
| squeeze | 1 × 16 × 64 | 236.5 | 107.0 | 2.21× faster |
| isscalar | 3 elements | 530.0 | 239.5 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| copy | 3 elements | 303.0 | 136.5 | 2.22× faster |
| arccos | 3 elements | 232.8 | 104.8 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| integer operator.equal | 3 elements, int64 | 277.6 | 124.9 | 2.22× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,860.0 | 835.0 | 2.23× faster |
| integer operator.greater | 3 elements, int64 | 277.4 | 124.5 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 690.0 | 2.23× faster |
| integer operator.greater equal | 3 elements, int64 | 263.1 | 117.8 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,700.0 | 2,100.0 | 2.24× faster |
| bitwise invert | 3 elements | 227.9 | 101.8 | 2.24× faster |
| size | 3 elements | 201.5 | 90.0 | 2.24× faster |
| isscalar | 1,024 elements | 536.5 | 239.5 | 2.24× faster |
| integer positive | 3 elements, int64 | 222.5 | 99.3 | 2.24× faster |
| integer operator.less | 3 elements, int64 | 276.6 | 123.4 | 2.24× faster |
| sqrt | 3 elements | 213.0 | 95.0 | 2.24× faster |
| integer add | 3 elements, int64 | 254.2 | 113.2 | 2.25× faster |
| operator.floordiv | 3 elements | 277.6 | 123.4 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 2,110.0 | 2.25× faster |
| operator.right shift | 3 elements | 272.8 | 120.9 | 2.26× faster |
| integer maximum | 3 elements, int64 | 250.9 | 111.1 | 2.26× faster |
| split | 3 elements | 4,382.5 | 1,940.0 | 2.26× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,115.0 | 935.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 5,200.0 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 281.2 | 123.9 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 220.0 | 2.27× faster |
| copysign | 1,024 elements | 705.5 | 309.0 | 2.28× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| operator.xor | 3 elements | 280.6 | 122.6 | 2.29× faster |
| integer positive | 1,024 elements, int64 | 455.0 | 198.6 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| operator.left shift | 3 elements | 281.0 | 122.5 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| 2D vector absolute value | pre-existing rows | 222.3 | 96.6 | 2.30× faster |
| integer operator.remainder | 3 elements, int64 | 259.4 | 112.6 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,150.0 | 2.30× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,205.0 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| positive | 3 elements | 228.4 | 98.7 | 2.31× faster |
| negative | 3 elements | 218.3 | 94.3 | 2.31× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 440.0 | 190.0 | 2.32× faster |
| bitwise not | 3 elements | 226.4 | 97.7 | 2.32× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.9 | 116.4 | 2.32× faster |
| integer abs | 3 elements, int64 | 227.5 | 97.8 | 2.33× faster |
| 3D vector absolute value | pre-existing rows | 217.9 | 93.6 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| abs | 3 elements | 228.7 | 97.7 | 2.34× faster |
| integer operator.positive | 3 elements, int64 | 228.3 | 97.4 | 2.34× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,050.0 | 1,300.0 | 2.35× faster |
| integer operator.multiply | 3 elements, int64 | 264.0 | 112.3 | 2.35× faster |
| integer operator.bitwise and | 3 elements, int64 | 277.5 | 117.8 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,435.0 | 1,030.0 | 2.36× faster |
| 3D vector unary plus | pre-existing rows | 231.8 | 97.9 | 2.37× faster |
| Output reuse: fmin | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,615.0 | 3,215.0 | 2.37× faster |
| integer operator.invert | 3 elements, int64 | 229.1 | 96.5 | 2.37× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| integer operator.subtract | 3 elements, int64 | 266.7 | 112.1 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 315.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 310.0 | 2.39× faster |
| 2D vector unary plus | pre-existing rows | 233.7 | 97.5 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| result type | 3 elements | 165.3 | 68.7 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,100.0 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| integer operator.add | 3 elements, int64 | 274.6 | 113.6 | 2.42× faster |
| result type | 1,024 elements | 166.2 | 68.7 | 2.42× faster |
| integer operator.positive | 1,024 elements, int64 | 451.6 | 186.4 | 2.42× faster |
| searchsorted | 1,024 elements | 9,101.0 | 3,752.0 | 2.43× faster |
| vstack | 1,024 elements | 1,696.0 | 699.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 550.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,760.0 | 720.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 630.0 | 2.44× faster |
| integer operator.negative | 3 elements, int64 | 236.4 | 96.4 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.absolute | 3 elements, int64 | 234.4 | 95.3 | 2.46× faster |
| Array method: min | 3 elements | 378.0 | 153.3 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,200.0 | 2.48× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,060.0 | 830.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,250.0 | 1,700.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| repeat | 1,024 elements | 1,858.0 | 742.5 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,950.0 | 2.51× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,680.0 | 670.0 | 2.51× faster |
| Array method: max | 3 elements | 374.3 | 149.2 | 2.51× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,410.0 | 2.51× faster |
| Array method: prod | 3 elements | 439.0 | 173.5 | 2.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,050.0 | 1,600.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,750.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,750.0 | 2.53× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,075.0 | 810.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,050.0 | 800.0 | 2.56× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,105.0 | 430.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 4,115.0 | 1,600.0 | 2.57× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,880.0 | 730.0 | 2.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,580.0 | 1,390.0 | 2.58× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 330.0 | 2.58× faster |
| diag | 32 elements | 936.5 | 363.0 | 2.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| shape | 1,024 elements | 182.0 | 70.5 | 2.58× faster |
| 3D vector negation | pre-existing rows | 238.1 | 92.2 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| unravel index | 1,024 elements | 1,795.5 | 693.5 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,100.0 | 2.59× faster |
| bool | scalar 3 | 184.5 | 71.0 | 2.60× faster |
| array equiv | 1,024 elements | 1,271.0 | 488.5 | 2.60× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 460.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,700.0 | 1,800.0 | 2.61× faster |
| shape | 3 elements | 183.0 | 70.0 | 2.61× faster |
| log | 3 elements | 353.0 | 135.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| bool | scalar 1,024 | 187.0 | 71.5 | 2.62× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 880.0 | 2.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,390.0 | 910.0 | 2.63× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,945.0 | 740.0 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 700.0 | 2.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,850.0 | 700.0 | 2.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| unravel index | 3 elements | 518.0 | 195.5 | 2.65× faster |
| squared distance | 1,024 elements | 1,262.2 | 476.2 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,915.0 | 720.0 | 2.66× faster |
| Arguments: unique equal nan | 512 elements | 7,370.0 | 2,770.0 | 2.66× faster |
| 2D vector negation | pre-existing rows | 255.2 | 95.9 | 2.66× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,650.0 | 4,000.0 | 2.66× faster |
| nonzero | 3 elements | 415.5 | 156.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| column stack | 3 elements | 1,243.0 | 464.0 | 2.68× faster |
| full | 1,024 elements | 709.5 | 264.5 | 2.68× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,350.0 | 500.0 | 2.70× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Arguments: reshape copy | 8 × 3, float64 | 785.0 | 290.0 | 2.71× faster |
| around.decimals | 3 elements | 1,579.5 | 582.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| round.decimals | 3 elements | 1,634.5 | 601.5 | 2.72× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,999.5 | 1,100.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| Array protocol: iter | 3 int64 elements | 444.4 | 161.4 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,250.0 | 4,800.0 | 2.76× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,170.0 | 1,510.0 | 2.76× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,050.0 | 2.76× faster |
| array equal | 1,024 elements | 1,099.5 | 398.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| stack | 1,024 elements | 1,786.1 | 644.5 | 2.77× faster |
| reshape | 1,024 elements | 507.5 | 183.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| count nonzero | 3 elements | 229.5 | 82.5 | 2.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,310.0 | 830.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,700.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| array equiv | 3 elements | 1,015.0 | 362.5 | 2.80× faster |
| vstack | 3 elements | 1,301.5 | 463.5 | 2.81× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 590.0 | 2.81× faster |
| Arguments: index range | 512 × 3, float64 | 17,940.0 | 6,360.0 | 2.82× faster |
| divmod | 3 elements | 554.0 | 196.4 | 2.82× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,400.0 | 2.83× faster |
| Output reuse: positive | 512 × 3, float64 | 825.0 | 290.0 | 2.84× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 288.5 | 101.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 5,300.0 | 1,850.0 | 2.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,380.0 | 830.0 | 2.87× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,150.0 | 2.87× faster |
| ones | 1,024 elements | 815.1 | 283.4 | 2.88× faster |
| Arguments: interp period | 512 elements | 9,675.0 | 3,350.0 | 2.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,150.0 | 4,200.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,350.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,250.0 | 2,500.0 | 2.90× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| full like | 1,024 elements | 858.5 | 295.5 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| nonzero | 1,024 elements | 2,291.0 | 787.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,776.5 | 610.0 | 2.91× faster |
| Output reuse: sum | 512 × 3, float64 | 4,989.9 | 1,710.0 | 2.92× faster |
| all | 1,024 elements | 1,309.1 | 448.5 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 650.0 | 2.92× faster |
| diag | 3 elements | 753.5 | 257.5 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,050.0 | 700.0 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,789.5 | 611.0 | 2.93× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,750.0 | 2,300.0 | 2.93× faster |
| Output reuse: clip | 8 × 3, float64 | 1,440.0 | 490.0 | 2.94× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 5,300.0 | 1,800.0 | 2.94× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,814.5 | 7,382.2 | 2.96× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,130.0 | 720.0 | 2.96× faster |
| eye | 32 × 32 | 1,011.5 | 341.5 | 2.96× faster |
| transpose | 1 × 3 | 313.0 | 105.5 | 2.97× faster |
| transpose | 16 × 64 | 314.0 | 105.5 | 2.98× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,915.0 | 640.0 | 2.99× faster |
| random.randint | 1,024 elements | 8,827.0 | 2,947.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,905.0 | 635.0 | 3.00× faster |
| clip | 1,024 elements | 1,781.6 | 592.0 | 3.01× faster |
| intp | scalar 1,024 | 212.5 | 70.5 | 3.01× faster |
| isneginf | 1,024 elements | 1,099.0 | 364.5 | 3.02× faster |
| Array method: any | 3 elements | 731.0 | 242.0 | 3.02× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,250.0 | 2,400.0 | 3.02× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,150.0 | 3.02× faster |
| int64 | scalar 3 | 213.5 | 70.5 | 3.03× faster |
| int64 | scalar 1,024 | 213.5 | 70.5 | 3.03× faster |
| intp | scalar 3 | 212.5 | 70.0 | 3.04× faster |
| linspace: dtype=float64 | 512 samples | 3,310.0 | 1,090.0 | 3.04× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,430.0 | 800.0 | 3.04× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,150.0 | 3.04× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,660.0 | 545.0 | 3.05× faster |
| flatnonzero | 1,024 elements | 2,717.5 | 891.5 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 5,800.0 | 1,900.0 | 3.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,650.0 | 2,500.0 | 3.06× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| matmul | 3 elements | 467.4 | 151.4 | 3.09× faster |
| eye | 2 × 2 | 752.0 | 243.5 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,200.0 | 5,200.0 | 3.12× faster |
| Arguments: index range | 8 × 3, float64 | 1,435.0 | 460.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,300.0 | 5,200.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| diff | 1,024 elements | 1,607.0 | 512.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,200.0 | 700.0 | 3.14× faster |
| matmul | 1,024 elements | 935.2 | 297.3 | 3.15× faster |
| Array protocol: iter | 1,024 int64 elements | 22,007.0 | 6,978.3 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 6,950.0 | 2,200.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| sort | 3 elements, non-monotonic | 556.0 | 175.5 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,900.0 | 4,700.0 | 3.17× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,220.0 | 700.0 | 3.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,300.0 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,009.9 | 4,725.0 | 3.18× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,700.0 | 3.19× faster |
| reshape | 3 elements | 532.5 | 166.5 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 610.0 | 190.0 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| random.rand | 3 elements | 405.5 | 126.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,870.0 | 580.0 | 3.22× faster |
| Output reuse: std | 512 × 3, float64 | 15,680.0 | 4,860.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 700.0 | 3.23× faster |
| stack | 3 elements | 1,323.9 | 409.9 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 600.0 | 3.23× faster |
| array equal | 3 elements | 852.0 | 263.5 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 680.0 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,150.0 | 1,900.0 | 3.24× faster |
| trace | 32 × 32 | 769.0 | 237.5 | 3.24× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| round | 1,024 elements | 849.5 | 262.2 | 3.24× faster |
| Array method: sum | 1,024 elements | 549.7 | 169.5 | 3.24× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| Array method: sum | 3 elements | 359.7 | 110.6 | 3.25× faster |
| ix  | 1,024 elements | 1,644.2 | 504.5 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,600.0 | 3.26× faster |
| Array protocol: repr | 1,024 int64 elements | 17,659.0 | 5,415.0 | 3.26× faster |
| positive | 1,024 elements | 613.2 | 187.7 | 3.27× faster |
| trace | 1 × 3 | 740.5 | 226.5 | 3.27× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,635.0 | 500.0 | 3.27× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 790.0 | 240.0 | 3.29× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 505.1 | 153.2 | 3.30× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,880.0 | 570.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 488.3 | 147.5 | 3.31× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,590.0 | 780.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,300.0 | 3.35× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,750.0 | 4,700.0 | 3.35× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 650.0 | 3.35× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,250.0 | 3.36× faster |
| Arguments: full like shape | 8 × 3, float64 | 840.0 | 250.0 | 3.36× faster |
| Array method: any | 1,024 elements | 864.0 | 256.5 | 3.37× faster |
| around | 1,024 elements | 918.0 | 272.5 | 3.37× faster |
| 2D vector addition | indexed row, tuple as right operand | 520.8 | 154.5 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,666.3 | 1,378.2 | 3.39× faster |
| fliplr | 1,024 elements | 276.0 | 81.5 | 3.39× faster |
| distance | 1,024 elements | 1,808.2 | 533.7 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 3D vector addition | indexed row, tuple as right operand | 524.2 | 153.9 | 3.41× faster |
| Output reuse: argmax | 8 × 3, float64 | 785.0 | 230.0 | 3.41× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.9 | 149.3 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| linspace: dtype=int64 | 512 samples | 4,015.0 | 1,175.0 | 3.42× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 508.4 | 148.3 | 3.43× faster |
| 2D vector addition | indexed row, tuple as left operand | 508.1 | 148.0 | 3.43× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 320.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,750.0 | 2,250.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.8 | 147.8 | 3.46× faster |
| Output reuse: mean | 512 × 3, float64 | 5,980.0 | 1,720.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| fliplr | 3 elements | 284.0 | 81.0 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.0 | 146.9 | 3.54× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 240.0 | 3.54× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 539.8 | 152.4 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 523.4 | 147.5 | 3.55× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 525.7 | 148.1 | 3.55× faster |
| identity | 32 × 32 | 1,394.0 | 392.5 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| vecdot | 3 elements | 403.0 | 113.0 | 3.57× faster |
| ones like | 1,024 elements | 1,010.0 | 283.0 | 3.57× faster |
| frombuffer.offset | 3 elements | 414.0 | 116.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 3D vector addition | indexed row, tuple as left operand | 529.9 | 148.2 | 3.58× faster |
| Arguments: ones like shape | 8 × 3, float64 | 859.9 | 240.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| broadcast arrays | 3 elements | 913.0 | 254.5 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| ix  | 3 elements | 1,653.8 | 460.2 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| flatnonzero | 3 elements | 748.0 | 207.5 | 3.60× faster |
| frombuffer.offset | 1,024 elements | 416.5 | 115.5 | 3.61× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 620.0 | 3.61× faster |
| moveaxis | 1 × 3 | 2,006.0 | 554.5 | 3.62× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,810.0 | 500.0 | 3.62× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,680.0 | 740.0 | 3.62× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,910.0 | 800.0 | 3.64× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 518.5 | 141.6 | 3.66× faster |
| 2D vector subtraction | existing row, tuple as right operand | 426.7 | 116.3 | 3.67× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,645.0 | 1,535.0 | 3.68× faster |
| broadcast arrays | 1,024 elements | 921.5 | 250.5 | 3.68× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| moveaxis | 16 × 64 | 2,036.5 | 548.0 | 3.72× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 428.5 | 115.0 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,075.0 | 825.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 370.0 | 3.73× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 434.8 | 116.4 | 3.74× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,310.0 | 1,420.0 | 3.74× faster |
| where | 3 elements | 514.6 | 137.6 | 3.74× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,770.0 | 1,275.0 | 3.74× faster |
| linspace: dtype=bool | 512 samples | 3,635.0 | 970.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 551.9 | 146.9 | 3.76× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 210.0 | 3.76× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 560.0 | 148.5 | 3.77× faster |
| 3D vector subtraction | existing row, tuple as right operand | 446.2 | 118.0 | 3.78× faster |
| isposinf | 1,024 elements | 1,380.5 | 365.0 | 3.78× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 425.1 | 111.1 | 3.83× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,915.0 | 500.0 | 3.83× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 443.6 | 115.8 | 3.83× faster |
| operator.matmul | 1,024 elements | 882.5 | 230.0 | 3.84× faster |
| integer divide | 3 elements, int64 | 519.8 | 135.4 | 3.84× faster |
| diff | 3 elements | 1,373.5 | 357.5 | 3.84× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,270.0 | 330.0 | 3.85× faster |
| meshgrid | two 32-element vectors | 7,877.5 | 2,045.5 | 3.85× faster |
| broadcast shapes | 1,024 elements | 882.0 | 229.0 | 3.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,700.0 | 700.0 | 3.86× faster |
| dot | 1,024 elements | 831.8 | 215.5 | 3.86× faster |
| 3D vector addition | existing row, tuple as right operand | 449.1 | 116.2 | 3.86× faster |
| integer operator.matmul | 3 elements, int64 | 475.5 | 123.0 | 3.87× faster |
| broadcast shapes | 3 elements | 900.0 | 232.5 | 3.87× faster |
| 2D vector addition | existing row, tuple as left operand | 432.8 | 111.7 | 3.87× faster |
| 2D vector subtraction | existing row, tuple as left operand | 432.4 | 111.3 | 3.88× faster |
| ravel multi index | 3 elements | 624.5 | 160.5 | 3.89× faster |
| hstack | 1,024 elements | 1,383.4 | 355.2 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 460.3 | 118.1 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| radians | 1,024 elements | 1,188.8 | 304.7 | 3.90× faster |
| inner | 1,024 elements | 891.5 | 228.0 | 3.91× faster |
| deg2rad | 1,024 elements | 1,188.5 | 303.8 | 3.91× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,390.0 | 355.0 | 3.92× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,325.0 | 1,355.0 | 3.93× faster |
| 2D vector addition | existing row, tuple as right operand | 453.7 | 115.1 | 3.94× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 1,000.0 | 3.95× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,020.0 | 1,270.0 | 3.95× faster |
| integer true divide | 3 elements, int64 | 535.6 | 135.2 | 3.96× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 710.0 | 3.99× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 710.0 | 3.99× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| Output reuse: amax | 512 × 3, float64 | 8,960.0 | 2,240.0 | 4.00× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 448.4 | 112.0 | 4.00× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.6 | 111.9 | 4.03× faster |
| Array method: all | 3 elements | 640.2 | 158.9 | 4.03× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,995.0 | 990.0 | 4.04× faster |
| rollaxis | 1 × 3 | 499.5 | 123.5 | 4.04× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 1,000.0 | 4.05× faster |
| 3D vector addition | existing row, tuple as left operand | 451.0 | 111.3 | 4.05× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 437.8 | 107.6 | 4.07× faster |
| expand dims | 1,024 elements | 1,181.0 | 289.5 | 4.08× faster |
| squared length | 1,024 elements | 835.2 | 204.7 | 4.08× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,220.0 | 1,030.0 | 4.10× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,100.0 | 1,000.0 | 4.10× faster |
| rollaxis | 16 × 64 | 508.5 | 124.0 | 4.10× faster |
| integer operator.true divide | 3 elements, int64 | 538.4 | 131.2 | 4.10× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,480.0 | 2,310.0 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 1,600.0 | 4.12× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,469.9 | 7,370.0 | 4.13× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,064.9 | 4,090.0 | 4.17× faster |
| take | 3 elements | 666.5 | 159.5 | 4.18× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 950.0 | 4.21× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,884.9 | 7,334.9 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as left operand | 472.2 | 112.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,650.0 | 1,100.0 | 4.23× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,480.0 | 3,385.0 | 4.28× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,440.0 | 570.0 | 4.28× faster |
| identity | 2 × 2 | 1,131.5 | 264.0 | 4.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,480.0 | 810.0 | 4.30× faster |
| Output reuse: var | 512 × 3, float64 | 14,975.0 | 3,480.0 | 4.30× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| unique: return index | 512 elements | 8,565.0 | 1,970.0 | 4.35× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,480.0 | 569.9 | 4.35× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| linspace: endpoint=False | 512 samples | 2,860.0 | 650.0 | 4.40× faster |
| expand dims | 3 elements | 1,180.5 | 268.0 | 4.40× faster |
| cumsum | 1,024 elements | 4,432.0 | 1,005.0 | 4.41× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,315.0 | 1,650.0 | 4.43× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 180.0 | 4.44× faster |
| operator.matmul | 3 elements | 437.5 | 98.0 | 4.46× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,430.0 | 6,320.0 | 4.50× faster |
| zeros like: dtype=int | 8 elements | 810.0 | 180.0 | 4.50× faster |
| full like | 3 elements | 604.0 | 134.0 | 4.51× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 190.0 | 4.53× faster |
| array | 1,024 elements | 18,649.0 | 4,116.3 | 4.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 390.0 | 4.54× faster |
| Arguments: var correction | 512 × 3, float64 | 15,165.0 | 3,340.0 | 4.54× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,500.0 | 330.0 | 4.55× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| rad2deg | 1,024 elements | 1,185.4 | 259.5 | 4.57× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,185.0 | 3,320.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,594.5 | 347.0 | 4.60× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| 2D vector cross product | pre-existing rows | 350.6 | 76.0 | 4.61× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| std | 1,024 elements | 5,973.5 | 1,287.5 | 4.64× faster |
| broadcast to | 3 elements | 1,612.5 | 344.5 | 4.68× faster |
| interp.unordered | 3 elements | 552.5 | 117.5 | 4.70× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,570.0 | 970.0 | 4.71× faster |
| full | 3 elements | 483.5 | 102.5 | 4.72× faster |
| Output reuse: prod | 512 × 3, float64 | 4,530.0 | 960.0 | 4.72× faster |
| argwhere | 1,024 elements | 3,472.5 | 735.7 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 800.0 | 4.75× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,585.0 | 6,004.9 | 4.76× faster |
| Output reuse: logical xor | 8 × 3, float64 | 930.0 | 195.0 | 4.77× faster |
| interp | 3 elements | 546.5 | 114.0 | 4.79× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,750.0 | 2,450.0 | 4.80× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 980.0 | 4.81× faster |
| dot | 3 elements | 377.9 | 77.1 | 4.90× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,800.0 | 5,860.0 | 4.91× faster |
| repeat | 3 elements | 639.0 | 130.0 | 4.92× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,150.0 | 2,250.0 | 4.96× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,985.0 | 600.0 | 4.97× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| degrees | 1,024 elements | 1,252.8 | 249.0 | 5.03× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,110.0 | 220.0 | 5.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,340.0 | 5,800.0 | 5.06× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,750.0 | 345.0 | 5.07× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,949.9 | 5,510.0 | 5.07× faster |
| meshgrid | two 3-element vectors | 7,274.0 | 1,433.5 | 5.07× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,730.0 | 340.0 | 5.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,420.0 | 670.0 | 5.10× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,859.9 | 5,050.0 | 5.12× faster |
| Array method: mean | 1,024 elements | 1,581.0 | 308.5 | 5.12× faster |
| 3D vector dot product | pre-existing rows | 377.4 | 73.6 | 5.13× faster |
| cross | 1,024 × 3 | 16,205.0 | 3,154.8 | 5.14× faster |
| inner | 3 elements | 461.5 | 89.5 | 5.16× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 190.0 | 5.16× faster |
| 2D vector dot product | pre-existing rows | 376.6 | 72.8 | 5.17× faster |
| determinant | 32 × 32 | 6,416.2 | 1,233.4 | 5.20× faster |
| zeros like: dtype=int | 512 elements | 1,000.0 | 190.0 | 5.26× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 28,165.0 | 5,325.0 | 5.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,939.9 | 5,280.0 | 5.29× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 29,384.9 | 5,550.0 | 5.29× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,090.0 | 5,305.0 | 5.30× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,710.0 | 510.0 | 5.31× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 190.0 | 5.32× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 600.0 | 5.33× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,880.0 | 540.0 | 5.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 510.0 | 5.33× faster |
| Output reuse: isneginf | 8 × 3, float64 | 859.9 | 160.0 | 5.37× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 250.0 | 5.40× faster |
| 3D vector squared length | pre-existing rows | 396.2 | 73.3 | 5.41× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,010.0 | 370.0 | 5.43× faster |
| Arguments: unique options | 512 elements | 16,680.0 | 3,060.0 | 5.45× faster |
| Output reuse: sum | 8 × 3, float64 | 1,330.0 | 240.0 | 5.54× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,490.0 | 1,710.0 | 5.55× faster |
| Array protocol: contains | 1,024 int64 elements | 1,199.7 | 214.6 | 5.59× faster |
| squared length | 3 elements | 411.1 | 72.7 | 5.65× faster |
| hstack | 3 elements | 950.7 | 167.3 | 5.68× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,285.0 | 930.0 | 5.68× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,080.0 | 190.0 | 5.68× faster |
| ones | 3 elements | 542.7 | 95.0 | 5.71× faster |
| Output reuse: amin | 512 × 3, float64 | 8,955.0 | 1,560.0 | 5.74× faster |
| linalg.det | 32 × 32 | 6,744.3 | 1,173.6 | 5.75× faster |
| 2D vector squared length | pre-existing rows | 415.4 | 72.1 | 5.76× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,270.0 | 1,260.0 | 5.77× faster |
| Output reuse: prod | 8 × 3, float64 | 1,270.0 | 220.0 | 5.77× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,000.0 | 3,100.0 | 5.81× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,720.0 | 1,840.0 | 5.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,960.0 | 1,880.0 | 5.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,720.0 | 1,830.0 | 5.86× faster |
| Output reuse: amax | 8 × 3, float64 | 1,410.0 | 240.0 | 5.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,475.0 | 2,270.0 | 5.94× faster |
| diagflat | 32 elements | 2,524.5 | 425.0 | 5.94× faster |
| ravel multi index | 1,024 elements | 3,753.0 | 630.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Array method: mean | 3 elements | 1,403.0 | 233.0 | 6.02× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,930.0 | 320.0 | 6.03× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,710.0 | 280.0 | 6.11× faster |
| Output reuse: any | 8 × 3, float64 | 1,350.0 | 220.0 | 6.14× faster |
| zeros like | 1,024 elements | 947.7 | 153.8 | 6.16× faster |
| nansum | 1,024 elements, finite/NaN | 4,391.0 | 709.5 | 6.19× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 210.0 | 6.19× faster |
| isclose | 1,024 elements | 10,880.0 | 1,733.5 | 6.28× faster |
| linspace: dtype=int64 | 8 samples | 3,305.0 | 520.0 | 6.36× faster |
| sum | 1,024 elements | 1,115.2 | 174.5 | 6.39× faster |
| unique: return index | 8 elements | 2,885.0 | 450.0 | 6.41× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,060.0 | 165.0 | 6.42× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,210.0 | 810.0 | 6.43× faster |
| Output reuse: amin | 8 × 3, float64 | 1,455.0 | 225.0 | 6.47× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,360.0 | 210.0 | 6.48× faster |
| random.uniform | 3 elements | 1,078.0 | 166.0 | 6.49× faster |
| around | 3 elements | 744.0 | 114.5 | 6.50× faster |
| argmax | 3 elements | 768.0 | 118.0 | 6.51× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| linspace: dtype=float64 | 8 samples | 2,900.0 | 440.0 | 6.59× faster |
| linspace | 1,024 elements | 3,154.1 | 474.6 | 6.65× faster |
| argsort | 3 elements, non-monotonic | 876.0 | 129.0 | 6.79× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,500.0 | 1,100.0 | 6.82× faster |
| Arguments: prod dtype | 512 × 3, float64 | 7,050.0 | 1,030.0 | 6.84× faster |
| argmin | 3 elements | 836.0 | 122.0 | 6.85× faster |
| allclose | 1,024 elements | 11,404.0 | 1,642.0 | 6.95× faster |
| linspace: retstep=True | 8 samples | 2,655.0 | 380.0 | 6.99× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| round | 3 elements | 672.7 | 95.8 | 7.02× faster |
| linspace: dtype=bool | 8 samples | 3,090.0 | 440.0 | 7.02× faster |
| ones like | 3 elements | 780.5 | 111.0 | 7.03× faster |
| fabs | 1,024 elements | 2,122.0 | 299.5 | 7.09× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 190.0 | 7.11× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,350.0 | 190.0 | 7.11× faster |
| searchsorted | 3 elements | 650.5 | 91.5 | 7.11× faster |
| Arguments: interp period | 8 elements | 5,980.0 | 840.0 | 7.12× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 245.0 | 7.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| zeros like | 3 elements | 681.1 | 94.4 | 7.22× faster |
| tile | 1,024 elements | 2,250.5 | 311.0 | 7.24× faster |
| linspace: endpoint=False | 8 samples | 2,465.0 | 340.0 | 7.25× faster |
| isneginf | 3 elements | 823.5 | 113.0 | 7.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,389.9 | 190.0 | 7.32× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.0 | 240.0 | 7.33× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 420.0 | 7.33× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,600.0 | 1,000.0 | 7.60× faster |
| outer | 3 elements | 1,159.0 | 152.0 | 7.62× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,829.9 | 230.0 | 7.96× faster |
| prod | 3 elements | 969.5 | 120.0 | 8.08× faster |
| cumsum | 3 elements | 1,019.0 | 126.0 | 8.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| cumprod | 3 elements | 999.9 | 122.0 | 8.20× faster |
| interp.unordered | 1,024 elements | 46,844.0 | 5,714.5 | 8.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| amax | 3 elements | 911.9 | 109.6 | 8.32× faster |
| ptp | 3 elements | 1,413.5 | 167.5 | 8.44× faster |
| amin | 3 elements | 914.8 | 107.9 | 8.48× faster |
| diagflat | 3 elements | 2,646.5 | 309.0 | 8.56× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 750.0 | 8.60× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| squared distance | 3 elements | 630.8 | 72.8 | 8.66× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 750.0 | 8.67× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,950.0 | 800.0 | 8.69× faster |
| mean | 1,024 elements | 1,861.0 | 214.0 | 8.70× faster |
| 3D vector squared distance | pre-existing rows | 629.7 | 72.4 | 8.70× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| 2D vector squared distance | pre-existing rows | 654.8 | 73.0 | 8.97× faster |
| sum | 3 elements | 1,007.2 | 112.1 | 8.98× faster |
| isposinf | 3 elements | 1,023.0 | 113.0 | 9.05× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,450.0 | 270.0 | 9.07× faster |
| any | 3 elements | 1,403.5 | 154.0 | 9.11× faster |
| indices | 2 × 2 | 1,740.0 | 187.5 | 9.28× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,460.0 | 265.0 | 9.28× faster |
| 2D vector length (norm) | pre-existing rows | 746.9 | 79.3 | 9.42× faster |
| linspace: array endpoints, axis=1 | 512 samples | 16,205.0 | 1,715.0 | 9.45× faster |
| 3D vector length (norm) | pre-existing rows | 751.0 | 79.4 | 9.46× faster |
| any | 1,024 elements | 1,474.0 | 154.5 | 9.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| clip | 3 elements | 1,361.4 | 141.3 | 9.63× faster |
| linalg.norm | 3 elements | 795.2 | 82.5 | 9.64× faster |
| 2D vector distance | pre-existing rows | 1,049.0 | 108.8 | 9.64× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,800.0 | 700.0 | 9.71× faster |
| roll | 1,024 elements | 4,561.5 | 464.0 | 9.83× faster |
| interp.periodic | 3 elements | 5,625.5 | 571.5 | 9.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,470.0 | 860.0 | 9.85× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,680.0 | 170.0 | 9.88× faster |
| Output reuse: any | 512 × 3, float64 | 5,165.0 | 520.0 | 9.93× faster |
| 3D vector distance | pre-existing rows | 1,087.7 | 108.8 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,000.0 | 600.0 | 10.00× faster |
| distance | 3 elements | 1,052.7 | 103.3 | 10.19× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 230.0 | 10.22× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 600.0 | 10.33× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| all | 3 elements | 1,196.3 | 112.0 | 10.68× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,990.0 | 180.0 | 11.06× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| mean | 3 elements | 1,662.5 | 148.5 | 11.20× faster |
| nansum | 3 elements, finite/NaN | 2,298.5 | 202.5 | 11.35× faster |
| linalg.det | 3 × 3 | 1,486.9 | 130.8 | 11.37× faster |
| determinant | 3 × 3 | 1,481.5 | 129.8 | 11.41× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| Output reuse: var | 8 × 3, float64 | 5,290.0 | 450.0 | 11.76× faster |
| Output reuse: std | 8 × 3, float64 | 5,565.0 | 460.0 | 12.10× faster |
| linspace | 3 elements | 2,552.9 | 209.5 | 12.19× faster |
| Arguments: unique equal nan | 8 elements | 4,985.0 | 405.0 | 12.31× faster |
| unique: return counts | 8 elements | 5,090.0 | 410.0 | 12.41× faster |
| normalize | 3 elements | 1,224.7 | 96.5 | 12.69× faster |
| unique: axis=0, return counts | 512 × 2 | 139,679.8 | 10,999.9 | 12.70× faster |
| 3D vector normalization | pre-existing rows | 1,164.8 | 91.7 | 12.70× faster |
| random.randint | 3 elements | 2,667.5 | 210.0 | 12.70× faster |
| 2D vector normalization | pre-existing rows | 1,173.0 | 91.2 | 12.86× faster |
| Output reuse: all | 512 × 3, float64 | 6,190.0 | 480.0 | 12.90× faster |
| argwhere | 3 elements | 1,536.6 | 116.6 | 13.18× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,920.0 | 220.0 | 13.27× faster |
| unique: axis=0, return index | 512 × 2 | 142,314.8 | 10,580.0 | 13.45× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 153,374.8 | 11,270.0 | 13.61× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,905.0 | 580.0 | 13.63× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,315.0 | 655.0 | 14.22× faster |
| Arguments: unique options | 8 elements | 8,840.0 | 620.0 | 14.26× faster |
| roll | 3 elements | 4,212.5 | 289.0 | 14.58× faster |
| tile | 3 elements | 1,951.0 | 131.5 | 14.84× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,725.0 | 380.0 | 15.07× faster |
| Arguments: var correction | 8 × 3, float64 | 5,395.0 | 350.0 | 15.41× faster |
| nanmax | 3 elements, finite/NaN | 1,658.5 | 107.0 | 15.50× faster |
| Array protocol: contains | 3 int64 elements | 1,012.8 | 64.7 | 15.65× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,050.0 | 380.0 | 15.92× faster |
| Arguments: std correction | 8 × 3, float64 | 5,690.0 | 350.0 | 16.26× faster |
| nanmin | 3 elements, finite/NaN | 1,765.0 | 108.0 | 16.34× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,625.0 | 340.0 | 16.54× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,274.8 | 11,630.0 | 16.62× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,365.0 | 320.0 | 16.77× faster |
| unique | 3 elements | 5,200.0 | 226.4 | 22.97× faster |
| std | 3 elements | 5,158.0 | 203.5 | 25.35× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,700.0 | 715.0 | 27.55× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,155.0 | 700.0 | 31.65× faster |
| unique: axis=0, return index | 8 × 2 | 16,854.9 | 530.0 | 31.80× faster |
| unique: axis=0, return counts | 8 × 2 | 19,180.0 | 560.0 | 34.25× faster |
| isclose | 3 elements | 8,873.5 | 258.0 | 34.39× faster |
| allclose | 3 elements | 9,720.0 | 140.0 | 69.43× faster |
| 3D vector cross product | pre-existing rows | 10,921.0 | 98.4 | 110.99× faster |
| cross | 3 elements | 11,120.5 | 93.4 | 119.06× faster |
| Array protocol: repr | 3 int64 elements | 13,594.5 | 106.6 | 127.53× faster |
| coplanar | 4 points | 13,587.5 | 51.0 | 266.42× faster |
| coplanar | 1,024 points | 693,911.8 | 995.0 | 697.40× faster |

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
