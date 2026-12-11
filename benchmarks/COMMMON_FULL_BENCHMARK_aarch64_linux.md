# nvarray common-path full benchmark (aarch64, linux)

**2026-12-11 08:39 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1947/1997**
Median nvarray vs NumPy: **1.96× faster** · Average nvarray vs NumPy: **3.42× faster**

This build disables handwritten ARM NEON kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 421.0 | 881.5 | 2.09× slower |
| fmin **NumPy wins** | 1,024 elements | 458.0 | 874.5 | 1.91× slower |
| fmax **NumPy wins** | 1,024 elements | 474.5 | 865.5 | 1.82× slower |
| maximum **NumPy wins** | 1,024 elements | 431.2 | 723.6 | 1.68× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,217.3 | 2,033.2 | 1.67× slower |
| Array method: min **NumPy wins** | 1,024 elements | 469.9 | 771.9 | 1.64× slower |
| minimum **NumPy wins** | 1,024 elements | 448.0 | 722.5 | 1.61× slower |
| Array method: max **NumPy wins** | 1,024 elements | 493.3 | 773.1 | 1.57× slower |
| divide **NumPy wins** | 1,024 elements | 456.1 | 693.9 | 1.52× slower |
| true divide **NumPy wins** | 1,024 elements | 478.7 | 719.6 | 1.50× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,384.4 | 2,041.8 | 1.47× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 4,000.0 | 1.43× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 4,000.0 | 1.43× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 3,900.0 | 1.39× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 3,900.0 | 1.39× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 3,900.0 | 1.39× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 3,900.0 | 1.39× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 3,800.0 | 1.36× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 3,800.0 | 1.36× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 800.0 | 1,080.0 | 1.35× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 850.0 | 1,130.0 | 1.33× slower |
| sqrt **NumPy wins** | 1,024 elements | 599.6 | 777.0 | 1.30× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 4,100.0 | 1.28× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 850.0 | 1,080.0 | 1.27× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 4,000.0 | 1.27× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,100.0 | 3,900.0 | 1.26× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,200.0 | 4,000.0 | 1.25× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 870.0 | 1,080.0 | 1.24× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 3,900.0 | 1.24× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 3,800.0 | 1.23× slower |
| 2D amax reduction **NumPy wins** | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 3,800.0 | 1.23× slower |
| 2D amin reduction **NumPy wins** | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 3,900.0 | 1.22× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 860.0 | 1,020.0 | 1.19× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 840.0 | 970.0 | 1.15× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 850.0 | 960.0 | 1.13× slower |
| 2D sum reduction **NumPy wins** | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 2,800.0 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 65.5 | 70.0 | 1.07× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 57.0 | 1.07× slower |
| empty **NumPy wins** | 1,024 elements | 141.7 | 151.1 | 1.07× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.6 | 56.9 | 1.06× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 70.5 | 1.05× slower |
| zeros **NumPy wins** | 1,024 elements | 200.9 | 210.9 | 1.05× slower |
| Output reuse: arctan2 **NumPy wins** | 512 × 3, float64 | 11,020.0 | 11,360.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 68.0 | 1.01× slower |
| Output reuse: sign **NumPy wins** | 512 × 3, float64 | 950.0 | 960.0 | 1.01× slower |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 2,700.0 | same speed |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 12,600.0 | same speed |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 16,100.0 | same speed |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 2,600.0 | same speed |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 13,300.0 | 1.01× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 20,500.0 | 1.01× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 9,300.0 | 1.01× faster |
| expm1 | 1,024 elements | 3,854.5 | 3,810.5 | 1.01× faster |
| arctan2 | 1,024 elements | 8,387.6 | 8,277.2 | 1.01× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 9,590.0 | 1.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 11,900.0 | 1.02× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 11,500.0 | 1.02× faster |
| Array method: tolist | 3 elements | 128.4 | 126.2 | 1.02× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 11,300.0 | 1.02× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 10,340.0 | 1.02× faster |
| log10 | 1,024 elements | 5,259.5 | 5,160.0 | 1.02× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 7,425.0 | 1.02× faster |
| sinh | 1,024 elements | 6,436.5 | 6,310.0 | 1.02× faster |
| sqrt out | 512 elements | 480.0 | 470.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 9,200.0 | 1.02× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 16,100.0 | 1.02× faster |
| log1p | 1,024 elements | 4,944.5 | 4,837.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,900.0 | 1.02× faster |
| arcsinh | 1,024 elements | 6,870.5 | 6,717.5 | 1.02× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 7,160.0 | 1.02× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 20,600.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,100.0 | 9,850.0 | 1.03× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,205.0 | 6,050.0 | 1.03× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 18,900.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,900.0 | 14,500.0 | 1.03× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 5,680.0 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 212.1 | 205.9 | 1.03× faster |
| arccos | 1,024 elements | 4,280.0 | 4,154.1 | 1.03× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.0 | 6,260.0 | 1.03× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 11,250.0 | 1.03× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 4,810.0 | 1.03× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 5,340.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 12,000.0 | 1.03× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,900.0 | 1.03× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,900.0 | 1.03× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 14,700.0 | 1.03× faster |
| sign | 1,024 elements | 699.6 | 674.9 | 1.04× faster |
| ptp | 1,024 elements | 1,633.0 | 1,574.5 | 1.04× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 13,100.0 | 1.04× faster |
| arctan | 1,024 elements | 3,415.5 | 3,284.0 | 1.04× faster |
| arcsin | 1,024 elements | 4,102.0 | 3,934.5 | 1.04× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 9,300.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,132.5 | 82,563.0 | 1.04× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 11,500.0 | 1.04× faster |
| nvarray | 1,024 elements | 203.2 | 193.9 | 1.05× faster |
| Output reuse: tan | 512 × 3, float64 | 5,810.0 | 5,525.0 | 1.05× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 5,570.0 | 1.05× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 11,650.0 | 1.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,000.0 | 18,900.0 | 1.06× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 11,900.0 | 1.06× faster |
| cos | 1,024 elements | 4,488.9 | 4,239.3 | 1.06× faster |
| Array method: tolist | 1,024 elements | 16,460.5 | 15,531.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,681.5 | 68,506.5 | 1.06× faster |
| tan | 1,024 elements | 4,386.4 | 4,119.5 | 1.06× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 11,900.0 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,600.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 11,500.0 | 1.08× faster |
| bincount | 1,024 elements | 1,243.5 | 1,151.0 | 1.08× faster |
| sin out | 512 elements | 2,240.0 | 2,060.0 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,900.0 | 1.09× faster |
| sin | 1,024 elements | 4,077.9 | 3,734.1 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,750.0 | 8,900.0 | 1.10× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 1,000.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 8,900.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 8,900.0 | 1.10× faster |
| Output reuse: power | 512 × 3, float64 | 10,129.9 | 9,165.0 | 1.11× faster |
| nvarray | 3 elements | 129.4 | 116.9 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,260.0 | 6,555.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,201.5 | 64,268.5 | 1.11× faster |
| Array protocol: reversed | 3 int64 elements | 272.0 | 245.5 | 1.11× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 230.4 | 207.8 | 1.11× faster |
| floor | 1,024 elements | 372.7 | 336.0 | 1.11× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 900.0 | 1.11× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 950.0 | 850.0 | 1.12× faster |
| empty | 3 elements | 125.0 | 111.8 | 1.12× faster |
| logical and | 1,024 elements | 751.1 | 671.3 | 1.12× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Output reuse: ceil | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 840.0 | 1.13× faster |
| Output reuse: isfinite | 512 × 3, float64 | 430.0 | 380.0 | 1.13× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,350.0 | 10,900.0 | 1.13× faster |
| zeros | 3 elements | 129.7 | 114.3 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 222.5 | 196.0 | 1.14× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,216.5 | 50,401.5 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 8,800.0 | 1.14× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,600.0 | 9,300.0 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,125.0 | 1,860.0 | 1.14× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,800.0 | 1.15× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,350.0 | 1.15× faster |
| power | 1,024 elements | 7,160.7 | 6,223.8 | 1.15× faster |
| square | 1,024 elements | 398.0 | 345.0 | 1.15× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,300.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| right shift | 1,024 elements | 562.1 | 487.1 | 1.15× faster |
| trunc | 1,024 elements | 405.5 | 351.0 | 1.16× faster |
| Array method: transpose | 3 elements | 200.5 | 173.0 | 1.16× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 405.0 | 1.16× faster |
| Array method: tobytes | 3 elements | 101.9 | 87.7 | 1.16× faster |
| pow | 1,024 elements | 7,168.1 | 6,144.1 | 1.17× faster |
| isnan | 1,024 elements | 375.0 | 321.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,700.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,700.0 | 1.17× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| rint | 1,024 elements | 380.5 | 322.0 | 1.18× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,100.0 | 1.18× faster |
| multiply | 1,024 elements | 438.7 | 370.8 | 1.18× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,100.0 | 4,300.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,900.0 | 4,100.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 2,300.0 | 1.20× faster |
| integer negative | 1,024 elements, int64 | 357.9 | 299.2 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 155.0 | 129.0 | 1.20× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 4,390.0 | 1.20× faster |
| fromiter | 1,024 elements | 13,455.0 | 11,170.0 | 1.20× faster |
| Arguments: fromiter count | 512 Python integers | 6,935.0 | 5,730.0 | 1.21× faster |
| concatenate | 3 elements | 387.5 | 320.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| ceil | 1,024 elements | 376.3 | 308.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| add | 1,024 elements | 457.1 | 373.9 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 489.9 | 400.0 | 1.22× faster |
| log2 | 1,024 elements | 3,655.0 | 2,982.5 | 1.23× faster |
| isfinite | 1,024 elements | 358.5 | 292.0 | 1.23× faster |
| subtract | 1,024 elements | 462.4 | 376.4 | 1.23× faster |
| integer multiply | 1,024 elements, int64 | 614.2 | 499.3 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,672.0 | 1,354.5 | 1.23× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,080.0 | 10,590.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 8,500.0 | 1.24× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,000.0 | 8,900.0 | 1.24× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 1,050.0 | 1.24× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,125.0 | 10,600.0 | 1.24× faster |
| Array method: reshape | 1,024 elements | 178.7 | 144.2 | 1.24× faster |
| absolute | 1,024 elements | 383.8 | 309.6 | 1.24× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,315.0 | 10,730.0 | 1.24× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 8,600.0 | 1.24× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 265.0 | 1.25× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 4,240.0 | 1.25× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| operator.right shift | 1,024 elements | 575.7 | 460.1 | 1.25× faster |
| unique: return counts | 512 elements | 7,270.0 | 5,810.0 | 1.25× faster |
| arange | 1,024 elements | 620.7 | 492.9 | 1.26× faster |
| log | 1,024 elements | 3,628.5 | 2,879.0 | 1.26× faster |
| Array method: transpose | 1,024 elements | 203.0 | 161.0 | 1.26× faster |
| integer operator.negative | 1,024 elements, int64 | 375.2 | 296.6 | 1.27× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 790.0 | 1.27× faster |
| unique | 1,024 elements | 8,188.6 | 6,452.9 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,750.0 | 20,240.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,200.0 | 1.27× faster |
| integer power | 1,024 elements, int64 | 1,476.7 | 1,160.2 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,750.0 | 20,230.0 | 1.27× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,800.0 | 1.28× faster |
| isinf | 1,024 elements | 371.5 | 290.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,100.0 | 1.29× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 900.0 | 700.0 | 1.29× faster |
| interp | 1,024 elements | 3,308.0 | 2,572.0 | 1.29× faster |
| negative | 1,024 elements | 388.4 | 301.3 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 240.0 | 1.29× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 340.0 | 1.29× faster |
| Array method: ravel | 1,024 elements | 113.5 | 87.5 | 1.30× faster |
| Array method: ravel | 3 elements | 113.6 | 87.3 | 1.30× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,150.0 | 1.30× faster |
| deg2rad | 3 elements | 215.2 | 165.0 | 1.30× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 360.0 | 1.31× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 720.0 | 1.31× faster |
| integer pow | 1,024 elements, int64 | 1,514.6 | 1,159.9 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,380.0 | 20,190.0 | 1.31× faster |
| Array method: flatten | 1,024 elements | 311.9 | 238.6 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,450.0 | 20,210.0 | 1.31× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| integer operator.power | 1,024 elements, int64 | 1,520.7 | 1,158.0 | 1.31× faster |
| Output reuse: round | 512 × 3, float64 | 960.0 | 730.0 | 1.32× faster |
| Array method: copy | 1,024 elements | 311.6 | 236.4 | 1.32× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| integer operator.multiply | 1,024 elements, int64 | 670.9 | 508.5 | 1.32× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 530.0 | 1.32× faster |
| abs | 1,024 elements | 391.8 | 296.5 | 1.32× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 280.0 | 1.32× faster |
| logical xor | 1,024 elements | 855.4 | 646.8 | 1.32× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 310.0 | 1.32× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,210.0 | 1,670.0 | 1.32× faster |
| array | 3 elements | 228.0 | 172.2 | 1.32× faster |
| Output reuse: divmod | 8 × 3, float64 | 795.0 | 600.0 | 1.32× faster |
| concatenate | 1,024 elements | 706.0 | 532.5 | 1.33× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,000.0 | 1.33× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,050.0 | 790.0 | 1.33× faster |
| hypot | 1,024 elements | 4,249.1 | 3,193.3 | 1.33× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 600.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,900.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 900.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 450.0 | 1.33× faster |
| integer maximum | 1,024 elements, int64 | 423.6 | 317.5 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,290.0 | 965.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,535.0 | 21,340.0 | 1.34× faster |
| Output reuse: clip | 512 × 3, float64 | 1,810.0 | 1,350.0 | 1.34× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 425.0 | 1.34× faster |
| where(condition): 1d | 8 elements | 310.0 | 230.0 | 1.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,755.0 | 21,330.0 | 1.35× faster |
| remainder | 3 elements | 251.9 | 186.8 | 1.35× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 850.0 | 1.35× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,345.0 | 20,210.0 | 1.35× faster |
| radians | 3 elements | 225.0 | 165.8 | 1.36× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 950.0 | 700.0 | 1.36× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,000.0 | 1.36× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 280.0 | 1.36× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 280.0 | 1.36× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 420.0 | 1.36× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,370.0 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,605.0 | 3,390.0 | 1.36× faster |
| Output reuse: log1p | 8 × 3, float64 | 395.0 | 290.0 | 1.36× faster |
| logical not | 1,024 elements | 670.9 | 492.1 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| bitwise not | 1,024 elements | 443.7 | 325.1 | 1.36× faster |
| Array method: copy | 3 elements | 171.7 | 125.8 | 1.36× faster |
| integer less equal | 1,024 elements, int64 | 393.9 | 288.5 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,625.0 | 20,225.0 | 1.37× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 7,900.0 | 1.37× faster |
| pow | 3 elements | 258.3 | 188.9 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.5 | 8,700.0 | 1.37× faster |
| Array method: flatten | 3 elements | 173.8 | 126.9 | 1.37× faster |
| integer less | 1,024 elements, int64 | 395.0 | 287.9 | 1.37× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 8,600.0 | 1.37× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,500.0 | 4,000.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| rad2deg | 3 elements | 217.6 | 158.2 | 1.38× faster |
| Arguments: astype dtype | 512 × 3, float64 | 565.0 | 410.0 | 1.38× faster |
| degrees | 3 elements | 229.8 | 166.7 | 1.38× faster |
| equal | 1,024 elements | 402.4 | 291.9 | 1.38× faster |
| mod | 3 elements | 252.4 | 183.0 | 1.38× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 290.0 | 1.38× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 500.0 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.0 | 8,400.0 | 1.38× faster |
| integer equal | 1,024 elements, int64 | 417.2 | 301.8 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| divmod | 1,024 elements | 5,184.6 | 3,739.3 | 1.39× faster |
| integer operator.less equal | 1,024 elements, int64 | 419.4 | 302.2 | 1.39× faster |
| integer greater equal | 1,024 elements, int64 | 397.9 | 286.7 | 1.39× faster |
| Array method: astype | 1,024 elements | 458.2 | 329.7 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 2,300.0 | 1.39× faster |
| integer minimum | 1,024 elements, int64 | 437.3 | 314.3 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,188.6 | 854.0 | 1.39× faster |
| exp | 1,024 elements | 3,227.0 | 2,315.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,050.0 | 750.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| greater | 1,024 elements | 404.9 | 288.4 | 1.40× faster |
| integer greater | 1,024 elements, int64 | 404.9 | 288.4 | 1.40× faster |
| less equal | 1,024 elements | 404.2 | 287.9 | 1.40× faster |
| count nonzero | 1,024 elements | 509.5 | 362.5 | 1.41× faster |
| around.decimals | 1,024 elements | 2,078.0 | 1,478.0 | 1.41× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 640.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,455.0 | 5,300.0 | 1.41× faster |
| greater equal | 1,024 elements | 405.6 | 288.2 | 1.41× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 270.0 | 1.41× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| operator.floordiv | 1,024 elements | 1,202.6 | 853.0 | 1.41× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 255.0 | 1.41× faster |
| Array method: reshape | 3 elements | 167.5 | 118.5 | 1.41× faster |
| integer subtract | 1,024 elements, int64 | 462.0 | 326.3 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 850.0 | 600.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 600.0 | 1.42× faster |
| squeeze | 1 × 3 | 248.0 | 175.0 | 1.42× faster |
| var | 1,024 elements | 5,549.5 | 3,911.5 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,995.0 | 3,520.0 | 1.42× faster |
| less | 1,024 elements | 406.3 | 285.7 | 1.42× faster |
| atleast 1d | 3 elements | 205.0 | 144.0 | 1.42× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,444.2 | 1,014.3 | 1.42× faster |
| random.seed | seed value | 1,449.5 | 1,017.5 | 1.42× faster |
| add | 3 elements | 255.8 | 179.5 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| bitwise and | 1,024 elements | 462.5 | 323.5 | 1.43× faster |
| var | 3 elements | 4,801.5 | 3,353.0 | 1.43× faster |
| atleast 1d | 1,024 elements | 208.5 | 145.5 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| amin | 1,024 elements | 1,060.0 | 738.1 | 1.44× faster |
| argmax | 1,024 elements | 1,048.0 | 728.0 | 1.44× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,930.0 | 2,035.0 | 1.44× faster |
| multiply | 3 elements | 247.2 | 171.6 | 1.44× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,100.0 | 2,150.0 | 1.44× faster |
| operator.divmod | 1,024 elements | 1,902.1 | 1,318.5 | 1.44× faster |
| operator.left shift | 1,024 elements | 532.6 | 369.1 | 1.44× faster |
| integer operator.less | 1,024 elements, int64 | 414.4 | 287.1 | 1.44× faster |
| bitwise xor | 1,024 elements | 483.7 | 335.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 270.0 | 1.44× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 450.0 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,791.9 | 1,932.8 | 1.44× faster |
| subtract | 3 elements | 259.6 | 179.7 | 1.44× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,350.0 | 1.45× faster |
| left shift | 1,024 elements | 504.0 | 348.3 | 1.45× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,450.0 | 1.45× faster |
| integer operator.greater equal | 1,024 elements, int64 | 418.6 | 288.8 | 1.45× faster |
| bincount | 3 elements | 251.5 | 173.5 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 1,000.0 | 1.45× faster |
| integer divmod | 1,024 elements, int64 | 1,893.1 | 1,305.4 | 1.45× faster |
| integer operator.greater | 1,024 elements, int64 | 446.9 | 307.3 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,200.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 440.0 | 1.45× faster |
| amax | 1,024 elements | 1,098.3 | 754.6 | 1.46× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,325.0 | 910.0 | 1.46× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,240.0 | 850.0 | 1.46× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 650.0 | 1.46× faster |
| integer operator.equal | 1,024 elements, int64 | 421.4 | 287.9 | 1.46× faster |
| power | 3 elements | 271.1 | 185.1 | 1.46× faster |
| flip | 1,024 elements | 363.5 | 248.0 | 1.47× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| round.decimals | 1,024 elements | 2,145.5 | 1,461.5 | 1.47× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 3,400.0 | 1.47× faster |
| integer mod | 1,024 elements, int64 | 1,610.2 | 1,093.2 | 1.47× faster |
| integer remainder | 1,024 elements, int64 | 1,610.9 | 1,093.5 | 1.47× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,641.4 | 1,114.0 | 1.47× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 570.0 | 1.47× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,640.0 | 2,470.0 | 1.47× faster |
| integer abs | 1,024 elements, int64 | 441.3 | 299.0 | 1.48× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| empty like | 1,024 elements | 230.5 | 156.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,300.0 | 1.48× faster |
| bitwise or | 1,024 elements | 496.5 | 335.3 | 1.48× faster |
| Output reuse: signbit | 512 × 3, float64 | 400.0 | 270.0 | 1.48× faster |
| trunc | 3 elements | 241.0 | 162.5 | 1.48× faster |
| where(condition): 2d | 8 × 2 | 490.0 | 330.0 | 1.48× faster |
| flip | 3 elements | 370.5 | 249.5 | 1.48× faster |
| not equal | 1,024 elements | 439.6 | 295.6 | 1.49× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 840.0 | 1.49× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| floor divide | 3 elements | 249.9 | 167.5 | 1.49× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 750.0 | 1.49× faster |
| integer absolute | 1,024 elements, int64 | 443.8 | 297.1 | 1.49× faster |
| integer add | 1,024 elements, int64 | 500.1 | 334.4 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,350.0 | 900.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 8,200.0 | 1.50× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 8,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,100.0 | 3,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 180.0 | 1.50× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 300.0 | 1.50× faster |
| Output reuse: log | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| fabs | 3 elements | 238.5 | 159.0 | 1.50× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.2 | 177.5 | 1.51× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 8,000.0 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,050.0 | 8,000.0 | 1.51× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,080.0 | 4,700.0 | 1.51× faster |
| Output reuse: right shift | 512 × 3, int64 | 785.0 | 520.0 | 1.51× faster |
| bitwise invert | 1,024 elements | 473.3 | 313.3 | 1.51× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 8,000.0 | 1.51× faster |
| float64 | scalar 1,024 | 123.5 | 81.5 | 1.52× faster |
| integer not equal | 1,024 elements, int64 | 435.3 | 287.2 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,700.0 | 1.52× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 6,900.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 190.0 | 1.53× faster |
| fromiter | 3 elements | 429.0 | 281.0 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.0 | 4,670.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,185.0 | 4,050.0 | 1.53× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 6,800.0 | 1.53× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,220.0 | 4,060.0 | 1.53× faster |
| square | 3 elements | 243.0 | 158.5 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 2,050.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| Output reuse: tan | 8 × 3, float64 | 385.0 | 250.0 | 1.54× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,050.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,400.0 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| vecdot | 1,024 elements | 863.0 | 559.5 | 1.54× faster |
| integer operator.invert | 1,024 elements, int64 | 460.4 | 298.2 | 1.54× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 6,200.0 | 1.55× faster |
| copysign | 3 elements | 261.0 | 168.5 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 6,500.0 | 1.55× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 119.0 | 1.55× faster |
| invert | 1,024 elements | 465.6 | 299.4 | 1.56× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 700.0 | 1.56× faster |
| iterable | 1,024 elements | 111.5 | 71.5 | 1.56× faster |
| Output reuse: sin | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.2 | 168.5 | 1.56× faster |
| empty like | 3 elements | 207.0 | 132.5 | 1.56× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 7,100.0 | 1.56× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 550.0 | 1.56× faster |
| indices | 32 × 32 | 2,440.0 | 1,559.5 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 3D vector addition | pre-existing rows | 265.9 | 169.8 | 1.57× faster |
| iterable | 3 elements | 112.0 | 71.5 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D vector addition | pre-existing rows | 266.2 | 169.7 | 1.57× faster |
| remainder | 1,024 elements | 5,001.8 | 3,185.2 | 1.57× faster |
| integer operator.subtract | 1,024 elements, int64 | 519.6 | 330.8 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| take | 1,024 elements | 1,336.0 | 849.5 | 1.57× faster |
| integer operator.add | 1,024 elements, int64 | 493.9 | 313.5 | 1.58× faster |
| random.rand | 1,024 elements | 3,957.0 | 2,509.5 | 1.58× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 410.0 | 260.0 | 1.58× faster |
| operator.xor | 1,024 elements | 533.1 | 338.0 | 1.58× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 450.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| fmax | 3 elements | 269.0 | 170.0 | 1.58× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,291.2 | 815.3 | 1.58× faster |
| integer operator.not equal | 1,024 elements, int64 | 455.3 | 287.2 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,550.0 | 3,500.0 | 1.59× faster |
| fmin | 3 elements | 277.5 | 175.0 | 1.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 2,900.0 | 1.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 750.0 | 1.59× faster |
| repeat | 1,024 elements | 1,904.5 | 1,199.5 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| frombuffer.writable | 3 elements | 188.5 | 118.5 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 7,100.0 | 1.59× faster |
| logical or | 1,024 elements | 744.1 | 467.3 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 6,700.0 | 1.60× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 575.0 | 360.0 | 1.60× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 512.0 | 320.2 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,000.0 | 2,500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| Array protocol: unpickle | 3 int64 elements | 2,633.7 | 1,644.3 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 7,300.0 | 1.60× faster |
| Array method: all | 1,024 elements | 789.6 | 492.0 | 1.60× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 595.0 | 370.0 | 1.61× faster |
| true divide | 3 elements | 249.3 | 154.8 | 1.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| signbit | 1,024 elements | 348.0 | 216.0 | 1.61× faster |
| integer operator.absolute | 1,024 elements, int64 | 478.4 | 296.2 | 1.62× faster |
| floor divide | 1,024 elements | 4,859.5 | 3,006.9 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,450.0 | 1.62× faster |
| arctan2 | 3 elements | 261.7 | 161.2 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 700.0 | 1.63× faster |
| mod | 1,024 elements | 4,878.0 | 2,994.1 | 1.63× faster |
| sinh | 3 elements | 254.5 | 156.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,450.0 | 1.63× faster |
| Output reuse: left shift | 512 × 3, int64 | 800.0 | 490.0 | 1.63× faster |
| log10 | 3 elements | 247.5 | 151.5 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| logical or | 3 elements | 246.0 | 150.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 700.0 | 1.64× faster |
| isnan | 3 elements | 241.5 | 147.0 | 1.64× faster |
| expm1 | 3 elements | 241.5 | 147.0 | 1.64× faster |
| copy | 1,024 elements | 462.5 | 281.5 | 1.64× faster |
| 2D vector subtraction | pre-existing rows | 277.3 | 168.6 | 1.64× faster |
| arcsin | 3 elements | 245.0 | 148.5 | 1.65× faster |
| 3D vector subtraction | pre-existing rows | 278.9 | 168.9 | 1.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 4,100.0 | 1.66× faster |
| log2 | 3 elements | 240.5 | 145.0 | 1.66× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 235.0 | 1.66× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 880.0 | 530.0 | 1.66× faster |
| arctan | 3 elements | 242.0 | 145.5 | 1.66× faster |
| integer divmod | 3 elements, int64 | 531.1 | 319.2 | 1.66× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 600.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,500.0 | 1.67× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| log1p | 3 elements | 248.5 | 148.5 | 1.67× faster |
| integer greater | 3 elements, int64 | 242.7 | 144.9 | 1.67× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| operator.divmod | 3 elements | 564.0 | 335.3 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| divide | 3 elements | 247.5 | 146.9 | 1.68× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 350.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| rint | 3 elements | 236.5 | 140.0 | 1.69× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 355.0 | 1.69× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,550.0 | 2,100.0 | 1.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| log | 3 elements | 242.5 | 143.0 | 1.70× faster |
| logical xor | 3 elements | 255.4 | 150.6 | 1.70× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,570.0 | 925.0 | 1.70× faster |
| integer multiply | 3 elements, int64 | 238.4 | 140.4 | 1.70× faster |
| prod | 1,024 elements | 2,327.5 | 1,370.5 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| in-place mod | 3 elements | 850.0 | 500.0 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,350.0 | 1.70× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 340.0 | 1.71× faster |
| hypot | 3 elements | 248.1 | 145.4 | 1.71× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 495.0 | 290.0 | 1.71× faster |
| fmin.different | 3 elements | 237.5 | 139.0 | 1.71× faster |
| exp | 3 elements | 244.5 | 143.0 | 1.71× faster |
| signbit | 3 elements | 237.0 | 138.5 | 1.71× faster |
| integer true divide | 1,024 elements, int64 | 1,200.5 | 701.5 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 1,150.0 | 1.71× faster |
| integer less | 3 elements, int64 | 242.6 | 141.6 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| bitwise invert | 3 elements | 214.3 | 124.8 | 1.72× faster |
| integer add | 3 elements, int64 | 239.9 | 139.3 | 1.72× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 551.3 | 320.1 | 1.72× faster |
| arange | 3 elements | 279.9 | 162.2 | 1.73× faster |
| arcsinh | 3 elements | 272.0 | 157.5 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| integer equal | 3 elements, int64 | 240.6 | 139.2 | 1.73× faster |
| Array method: astype | 3 elements | 232.4 | 134.3 | 1.73× faster |
| bitwise or | 3 elements | 239.3 | 138.2 | 1.73× faster |
| minimum | 3 elements | 244.7 | 141.3 | 1.73× faster |
| integer less equal | 3 elements, int64 | 240.9 | 139.1 | 1.73× faster |
| isinf | 3 elements | 242.0 | 139.5 | 1.73× faster |
| Output reuse: isnan | 8 × 3, float64 | 295.0 | 170.0 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,500.0 | 7,200.0 | 1.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,850.0 | 7,400.0 | 1.74× faster |
| bitwise and | 3 elements | 242.1 | 139.4 | 1.74× faster |
| array split | 1,024 elements | 4,469.5 | 2,573.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,300.0 | 1.74× faster |
| isfinite | 3 elements | 244.5 | 140.5 | 1.74× faster |
| integer not equal | 3 elements, int64 | 254.6 | 146.2 | 1.74× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,285.0 | 9,350.0 | 1.74× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 700.0 | 1.74× faster |
| sin | 3 elements | 219.5 | 125.9 | 1.74× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,280.0 | 4,170.0 | 1.75× faster |
| tan | 3 elements | 229.8 | 131.5 | 1.75× faster |
| integer power | 3 elements, int64 | 239.5 | 137.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| Output reuse: rint | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| integer pow | 3 elements, int64 | 240.8 | 137.5 | 1.75× faster |
| maximum | 3 elements | 248.1 | 141.6 | 1.75× faster |
| cos | 3 elements | 218.8 | 124.8 | 1.75× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| atleast 2d | 3 elements | 398.5 | 226.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 170.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| integer abs | 3 elements, int64 | 216.7 | 122.6 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,745.0 | 16,225.0 | 1.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,050.0 | 6,800.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| arccos | 3 elements | 220.1 | 124.0 | 1.77× faster |
| floor | 3 elements | 226.7 | 127.6 | 1.78× faster |
| not equal | 3 elements | 247.7 | 139.4 | 1.78× faster |
| integer remainder | 3 elements, int64 | 250.6 | 141.0 | 1.78× faster |
| integer subtract | 3 elements, int64 | 239.1 | 134.5 | 1.78× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| ceil | 3 elements | 226.9 | 127.5 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,900.0 | 1.78× faster |
| integer positive | 3 elements, int64 | 213.9 | 120.0 | 1.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,900.0 | 6,100.0 | 1.79× faster |
| right shift | 3 elements | 256.5 | 143.5 | 1.79× faster |
| greater equal | 3 elements | 248.1 | 138.8 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,700.0 | 7,100.0 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 950.0 | 1.79× faster |
| left shift | 3 elements | 245.7 | 137.2 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 335.0 | 1.79× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 290.0 | 1.79× faster |
| less | 3 elements | 250.8 | 139.8 | 1.79× faster |
| ndim | 1,024 elements | 160.0 | 89.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,000.0 | 1.80× faster |
| less equal | 3 elements | 261.9 | 145.5 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| positive | 3 elements | 216.6 | 120.2 | 1.80× faster |
| atleast 2d | 1,024 elements | 391.5 | 217.0 | 1.80× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,800.0 | 1.81× faster |
| argmin | 1,024 elements | 1,063.5 | 589.0 | 1.81× faster |
| greater | 3 elements | 250.1 | 138.4 | 1.81× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,500.0 | 830.0 | 1.81× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,300.0 | 1.81× faster |
| integer divide | 1,024 elements, int64 | 1,205.1 | 666.2 | 1.81× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,275.0 | 16,180.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| bitwise not | 3 elements | 224.9 | 124.2 | 1.81× faster |
| invert | 3 elements | 226.1 | 124.8 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: negative | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,536.1 | 2,500.3 | 1.81× faster |
| sqrt | 3 elements | 216.5 | 119.3 | 1.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,800.0 | 1.82× faster |
| integer greater equal | 3 elements, int64 | 255.7 | 140.7 | 1.82× faster |
| logical and | 3 elements | 255.6 | 140.6 | 1.82× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,550.0 | 1,400.0 | 1.82× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 280.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,750.0 | 1.83× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,800.0 | 5,900.0 | 1.83× faster |
| 3D vector component-wise division | pre-existing rows | 273.4 | 149.3 | 1.83× faster |
| integer mod | 3 elements, int64 | 244.3 | 133.4 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,720.0 | 4,210.0 | 1.83× faster |
| ndim | 3 elements | 160.5 | 87.5 | 1.83× faster |
| integer floor divide | 3 elements, int64 | 252.7 | 137.7 | 1.84× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 6,100.0 | 1.84× faster |
| logical not | 3 elements | 218.3 | 118.7 | 1.84× faster |
| sign | 3 elements | 221.6 | 120.4 | 1.84× faster |
| bitwise xor | 3 elements | 254.0 | 137.9 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,900.0 | 1.84× faster |
| integer maximum | 3 elements, int64 | 238.4 | 129.3 | 1.84× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 3,300.0 | 1.85× faster |
| integer absolute | 3 elements, int64 | 214.8 | 116.2 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| diagonal | 32 × 32 | 527.0 | 284.5 | 1.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,700.0 | 1.85× faster |
| Output reuse: abs | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| copy | 3 elements | 310.5 | 167.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,800.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,400.0 | 1.86× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| split | 1,024 elements | 4,987.5 | 2,676.0 | 1.86× faster |
| interp.periodic | 1,024 elements | 24,885.0 | 13,333.0 | 1.87× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,500.0 | 1.87× faster |
| diagonal | 1 × 3 | 529.5 | 283.5 | 1.87× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,450.0 | 3,450.0 | 1.87× faster |
| integer minimum | 3 elements, int64 | 242.0 | 129.4 | 1.87× faster |
| unravel index | 3 elements | 505.5 | 270.0 | 1.87× faster |
| equal | 3 elements | 258.6 | 138.1 | 1.87× faster |
| integer negative | 3 elements, int64 | 224.5 | 119.8 | 1.87× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| column stack | 1,024 elements | 1,785.0 | 951.5 | 1.88× faster |
| 3D vector absolute value | pre-existing rows | 223.0 | 118.7 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| frombuffer | 1,024 elements | 219.5 | 116.5 | 1.88× faster |
| 2D vector absolute value | pre-existing rows | 222.8 | 118.1 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,800.0 | 1.89× faster |
| integer operator.power | 3 elements, int64 | 259.7 | 137.3 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| integer operator.less equal | 3 elements, int64 | 265.8 | 140.2 | 1.90× faster |
| negative | 3 elements | 228.7 | 120.6 | 1.90× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 6,300.0 | 1.90× faster |
| integer operator.less | 3 elements, int64 | 265.7 | 139.4 | 1.91× faster |
| integer operator.greater | 3 elements, int64 | 266.1 | 139.5 | 1.91× faster |
| array split | 3 elements | 3,883.0 | 2,035.5 | 1.91× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,450.0 | 6,000.0 | 1.91× faster |
| integer operator.equal | 3 elements, int64 | 278.1 | 145.7 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,650.0 | 6,100.0 | 1.91× faster |
| frombuffer | 3 elements | 223.0 | 116.5 | 1.91× faster |
| integer operator.not equal | 3 elements, int64 | 265.6 | 138.7 | 1.91× faster |
| integer operator.absolute | 3 elements, int64 | 234.4 | 122.1 | 1.92× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,465.0 | 14,815.0 | 1.92× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 386.5 | 201.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| Output reuse: take | 512 × 3, float64 | 2,050.0 | 1,065.0 | 1.92× faster |
| integer operator.bitwise and | 3 elements, int64 | 283.4 | 146.9 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| random.uniform | 1,024 elements | 4,955.5 | 2,559.0 | 1.94× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,440.0 | 1,260.0 | 1.94× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.6 | 137.6 | 1.94× faster |
| integer operator.remainder | 3 elements, int64 | 274.1 | 141.3 | 1.94× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,850.0 | 6,100.0 | 1.94× faster |
| 2D vector component-wise division | pre-existing rows | 275.1 | 141.6 | 1.94× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,279.9 | 1,170.0 | 1.95× faster |
| squeeze | 1 × 16 × 64 | 233.0 | 119.5 | 1.95× faster |
| integer operator.positive | 3 elements, int64 | 232.4 | 119.1 | 1.95× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,000.0 | 510.0 | 1.96× faster |
| integer operator.subtract | 3 elements, int64 | 273.5 | 139.4 | 1.96× faster |
| vstack | 1,024 elements | 1,725.5 | 878.0 | 1.97× faster |
| integer operator.greater equal | 3 elements, int64 | 275.5 | 140.0 | 1.97× faster |
| operator.xor | 3 elements | 284.4 | 144.3 | 1.97× faster |
| integer operator.invert | 3 elements, int64 | 232.5 | 117.8 | 1.97× faster |
| absolute | 3 elements | 224.7 | 113.8 | 1.97× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 370.5 | 187.5 | 1.98× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 560.0 | 1.98× faster |
| abs | 3 elements | 237.2 | 119.5 | 1.98× faster |
| where | 1,024 elements | 1,053.6 | 530.7 | 1.99× faster |
| 3D vector unary plus | pre-existing rows | 249.8 | 125.1 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 650.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 900.0 | 450.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.0 | 890.0 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 205.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,820.0 | 910.0 | 2.00× faster |
| integer operator.negative | 3 elements, int64 | 234.9 | 117.1 | 2.01× faster |
| normalize | 1,024 elements | 1,915.2 | 954.7 | 2.01× faster |
| 2D vector negation | pre-existing rows | 236.1 | 117.6 | 2.01× faster |
| integer positive | 1,024 elements, int64 | 455.7 | 226.0 | 2.02× faster |
| integer operator.add | 3 elements, int64 | 266.7 | 131.8 | 2.02× faster |
| operator.floordiv | 3 elements | 277.0 | 136.7 | 2.03× faster |
| integer operator.multiply | 3 elements, int64 | 276.6 | 136.5 | 2.03× faster |
| 3D vector negation | pre-existing rows | 237.6 | 116.9 | 2.03× faster |
| operator.right shift | 3 elements | 280.5 | 137.8 | 2.04× faster |
| integer operator.positive | 1,024 elements, int64 | 449.0 | 220.2 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,300.0 | 2.04× faster |
| split | 3 elements | 4,578.0 | 2,234.5 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| Array protocol: pickle | 3 int64 elements | 4,135.5 | 2,014.1 | 2.05× faster |
| copysign | 1,024 elements | 717.0 | 348.5 | 2.06× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,480.0 | 14,810.0 | 2.06× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 7,800.0 | 2.06× faster |
| linalg.norm | 1,024 elements | 1,224.8 | 593.2 | 2.06× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,350.0 | 2,100.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,350.0 | 7,400.0 | 2.07× faster |
| isscalar | 3 elements | 533.5 | 257.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,600.0 | 15,610.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| isscalar | 1,024 elements | 527.0 | 251.5 | 2.10× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 1,000.0 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,450.0 | 690.0 | 2.10× faster |
| operator.left shift | 3 elements | 288.9 | 137.4 | 2.10× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,150.0 | 3,400.0 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,800.0 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,850.0 | 6,100.0 | 2.11× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,215.0 | 14,815.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 7,100.0 | 2.11× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 350.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 250.0 | 2.12× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,500.0 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,150.0 | 1,000.0 | 2.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,150.0 | 1,000.0 | 2.15× faster |
| Output reuse: add | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 5,850.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,760.0 | 1,280.0 | 2.16× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,250.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,050.0 | 1,400.0 | 2.18× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,100.0 | 2.18× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| size | 1,024 elements | 199.5 | 90.5 | 2.20× faster |
| nonzero | 3 elements | 410.5 | 186.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,250.0 | 6,000.0 | 2.21× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,020.0 | 460.0 | 2.22× faster |
| size | 3 elements | 201.0 | 90.5 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| result type | 3 elements | 165.9 | 74.0 | 2.24× faster |
| full | 1,024 elements | 704.5 | 313.5 | 2.25× faster |
| around.decimals | 3 elements | 1,538.0 | 684.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 800.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place left shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place right shift | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,650.0 | 3,400.0 | 2.25× faster |
| Output reuse: vecdot | 8 × 3, float64 | 720.0 | 320.0 | 2.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,760.0 | 2,110.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 750.0 | 2.27× faster |
| round.decimals | 3 elements | 1,564.0 | 688.5 | 2.27× faster |
| full like | 1,024 elements | 857.0 | 377.0 | 2.27× faster |
| array equiv | 1,024 elements | 1,236.0 | 540.0 | 2.29× faster |
| column stack | 3 elements | 1,233.5 | 537.5 | 2.29× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,350.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| searchsorted | 1,024 elements | 9,175.0 | 3,988.0 | 2.30× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,260.0 | 980.0 | 2.31× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,260.0 | 545.0 | 2.31× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,550.0 | 670.0 | 2.31× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 950.0 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| eye | 32 × 32 | 1,005.5 | 433.0 | 2.32× faster |
| ones | 1,024 elements | 779.9 | 334.7 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| Array method: max | 3 elements | 361.8 | 154.6 | 2.34× faster |
| Output reuse: multiply | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,150.0 | 490.0 | 2.35× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 510.0 | 2.35× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 4,500.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,650.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: greater equal | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| divmod | 3 elements | 553.3 | 233.3 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,200.0 | 2.38× faster |
| array equal | 1,024 elements | 1,059.5 | 445.5 | 2.38× faster |
| Arguments: index range | 512 × 3, float64 | 17,960.0 | 7,530.0 | 2.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 440.0 | 2.39× faster |
| Array method: min | 3 elements | 359.7 | 150.5 | 2.39× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| unravel index | 1,024 elements | 1,904.0 | 793.0 | 2.40× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,050.0 | 850.0 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,160.0 | 480.0 | 2.42× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,160.0 | 480.0 | 2.42× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,600.0 | 1,900.0 | 2.42× faster |
| result type | 1,024 elements | 175.3 | 72.4 | 2.42× faster |
| unique: return index | 512 elements | 9,045.0 | 3,730.0 | 2.42× faster |
| random.rand | 3 elements | 424.5 | 175.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,200.0 | 4,200.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,950.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,850.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,020.0 | 830.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,760.0 | 720.0 | 2.44× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Array method: prod | 3 elements | 448.0 | 183.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| diag | 3 elements | 774.0 | 313.5 | 2.47× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,050.0 | 2.48× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,420.0 | 975.0 | 2.48× faster |
| sort | 3 elements, non-monotonic | 571.5 | 230.0 | 2.48× faster |
| where(condition): 2d | 512 × 2 | 4,105.0 | 1,650.0 | 2.49× faster |
| eye | 2 × 2 | 743.5 | 297.5 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,679.9 | 670.0 | 2.51× faster |
| Arguments: unique equal nan | 512 elements | 6,985.0 | 2,775.0 | 2.52× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,555.0 | 1,410.0 | 2.52× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| Arguments: tobytes order | 512 × 3, float64 | 860.0 | 340.0 | 2.53× faster |
| Arguments: reshape copy | 8 × 3, float64 | 810.0 | 320.0 | 2.53× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,805.0 | 710.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| squared distance | 1,024 elements | 1,282.9 | 503.7 | 2.55× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 5,100.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| bool | scalar 3 | 184.0 | 71.5 | 2.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,220.0 | 860.0 | 2.58× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,640.0 | 1,410.0 | 2.58× faster |
| shape | 3 elements | 182.0 | 70.5 | 2.58× faster |
| shape | 1,024 elements | 182.0 | 70.5 | 2.58× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 550.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,550.0 | 4,800.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 650.0 | 2.62× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,600.0 | 2.62× faster |
| clip | 1,024 elements | 1,661.8 | 634.7 | 2.62× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 4,200.0 | 2.62× faster |
| bool | scalar 1,024 | 187.5 | 71.5 | 2.62× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 720.0 | 2.62× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,950.0 | 740.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,300.0 | 3,900.0 | 2.64× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,950.0 | 4,900.0 | 2.64× faster |
| array equiv | 3 elements | 1,023.5 | 387.0 | 2.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,880.0 | 710.0 | 2.65× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,490.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,800.0 | 4,800.0 | 2.67× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| stack | 1,024 elements | 1,796.1 | 673.0 | 2.67× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,340.0 | 500.0 | 2.68× faster |
| reshape | 1,024 elements | 512.0 | 190.5 | 2.69× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,315.0 | 860.0 | 2.69× faster |
| transpose | 16 × 64 | 314.5 | 116.5 | 2.70× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,215.0 | 820.0 | 2.70× faster |
| diff | 1,024 elements | 1,685.0 | 623.0 | 2.70× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 850.0 | 2.71× faster |
| positive | 1,024 elements | 609.0 | 224.8 | 2.71× faster |
| outer | 1,024 elements | 6,419.5 | 2,366.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| nonzero | 1,024 elements | 2,283.5 | 840.5 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,500.0 | 2.72× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,350.0 | 2,700.0 | 2.72× faster |
| transpose | 1 × 3 | 316.0 | 116.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| isneginf | 1,024 elements | 1,096.5 | 402.0 | 2.73× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 750.0 | 2.73× faster |
| around | 1,024 elements | 892.5 | 326.5 | 2.73× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| Output reuse: sum | 512 × 3, float64 | 4,710.0 | 1,710.0 | 2.75× faster |
| Array method: any | 3 elements | 780.5 | 283.0 | 2.76× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,600.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 550.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,950.0 | 700.0 | 2.79× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,550.0 | 2,350.0 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,150.0 | 2,200.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Arguments: full like shape | 8 × 3, float64 | 840.0 | 300.0 | 2.80× faster |
| round | 1,024 elements | 860.8 | 307.4 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 301.5 | 107.5 | 2.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,600.0 | 2.81× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 3,900.0 | 2.82× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 300.0 | 2.83× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,600.0 | 2.85× faster |
| Output reuse: stack | 8 × 3, float64 | 1,680.0 | 590.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: index range | 8 × 3, float64 | 1,430.0 | 500.0 | 2.86× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,030.0 | 360.0 | 2.86× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 670.0 | 2.87× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,400.0 | 2.88× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 506.1 | 175.8 | 2.88× faster |
| all | 1,024 elements | 1,371.3 | 476.2 | 2.88× faster |
| Arguments: interp period | 512 elements | 9,595.0 | 3,330.0 | 2.88× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,800.0 | 2,700.0 | 2.89× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,300.0 | 2.89× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 501.5 | 173.4 | 2.89× faster |
| Array protocol: iter | 3 int64 elements | 452.5 | 156.1 | 2.90× faster |
| array equal | 3 elements | 912.0 | 314.5 | 2.90× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,000.0 | 2.90× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 300.0 | 2.90× faster |
| vstack | 3 elements | 1,591.5 | 547.5 | 2.91× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 490.3 | 168.6 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D vector addition | indexed row, tuple as right operand | 513.5 | 176.4 | 2.91× faster |
| ravel multi index | 3 elements | 623.0 | 214.0 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,300.0 | 790.0 | 2.91× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.0 | 171.5 | 2.92× faster |
| reshape | 3 elements | 509.5 | 174.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,600.0 | 2,600.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,796.0 | 612.5 | 2.93× faster |
| count nonzero | 3 elements | 227.5 | 77.5 | 2.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 520.6 | 177.3 | 2.94× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,050.0 | 2,400.0 | 2.94× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 1,120.0 | 2.94× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,390.0 | 810.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| stack | 3 elements | 1,315.2 | 444.9 | 2.96× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,550.0 | 1,200.0 | 2.96× faster |
| flatnonzero | 1,024 elements | 2,665.5 | 900.5 | 2.96× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,600.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,450.0 | 5,200.0 | 2.97× faster |
| Output reuse: std | 512 × 3, float64 | 14,725.0 | 4,950.0 | 2.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,250.0 | 2,100.0 | 2.98× faster |
| trace | 32 × 32 | 756.0 | 253.5 | 2.98× faster |
| random.randint | 1,024 elements | 8,857.0 | 2,969.5 | 2.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,827.0 | 612.0 | 2.99× faster |
| diag | 32 elements | 1,271.0 | 425.0 | 2.99× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,450.0 | 5,500.0 | 2.99× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 508.2 | 169.9 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,860.0 | 620.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| identity | 32 × 32 | 1,397.0 | 465.5 | 3.00× faster |
| 3D vector addition | indexed row, tuple as right operand | 526.1 | 175.3 | 3.00× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 512.7 | 170.7 | 3.00× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.7 | 172.3 | 3.00× faster |
| 2D vector addition | indexed row, tuple as left operand | 510.5 | 169.9 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,950.0 | 5,300.0 | 3.01× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 511.7 | 169.0 | 3.03× faster |
| int64 | scalar 3 | 215.0 | 71.0 | 3.03× faster |
| int64 | scalar 1,024 | 213.5 | 70.5 | 3.03× faster |
| intp | scalar 3 | 213.5 | 70.5 | 3.03× faster |
| Array method: sum | 1,024 elements | 517.1 | 170.5 | 3.03× faster |
| intp | scalar 1,024 | 214.0 | 70.5 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,300.0 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,220.0 | 730.0 | 3.04× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| fliplr | 3 elements | 281.5 | 92.5 | 3.04× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,350.0 | 1,100.0 | 3.05× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,300.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,793.0 | 7,080.4 | 3.08× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 422.6 | 137.0 | 3.08× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 522.3 | 169.3 | 3.09× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 521.5 | 169.0 | 3.09× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,005.0 | 5,510.0 | 3.09× faster |
| matmul | 1,024 elements | 886.2 | 287.1 | 3.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,100.0 | 2,300.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 521.3 | 168.6 | 3.09× faster |
| 2D vector addition | existing row, tuple as left operand | 428.6 | 138.5 | 3.09× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 355.0 | 3.10× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| flatnonzero | 3 elements | 758.0 | 244.5 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| 3D vector addition | indexed row, tuple as left operand | 525.7 | 169.4 | 3.10× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 3D vector addition | existing row, tuple as left operand | 446.4 | 143.3 | 3.12× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 250.0 | 3.12× faster |
| rad2deg | 1,024 elements | 1,185.3 | 379.8 | 3.12× faster |
| 2D vector subtraction | existing row, tuple as right operand | 426.1 | 136.4 | 3.12× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,400.0 | 3.12× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 800.0 | 3.12× faster |
| fliplr | 1,024 elements | 283.0 | 90.5 | 3.13× faster |
| Arguments: unique options | 512 elements | 16,635.0 | 5,300.0 | 3.14× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,965.0 | 4,760.0 | 3.14× faster |
| Array protocol: iter | 1,024 int64 elements | 23,178.0 | 7,346.0 | 3.16× faster |
| trace | 1 × 3 | 766.0 | 242.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 900.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,050.0 | 3.17× faster |
| distance | 1,024 elements | 1,808.2 | 568.7 | 3.18× faster |
| frombuffer.offset | 1,024 elements | 412.0 | 129.5 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| matmul | 3 elements | 464.9 | 145.4 | 3.20× faster |
| linspace: dtype=int64 | 512 samples | 3,970.0 | 1,240.0 | 3.20× faster |
| frombuffer.offset | 3 elements | 416.5 | 130.0 | 3.20× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 418.5 | 130.4 | 3.21× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,640.0 | 820.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D vector subtraction | existing row, tuple as left operand | 426.1 | 131.9 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| where | 3 elements | 482.9 | 149.4 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,135.0 | 660.0 | 3.23× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,620.0 | 500.0 | 3.24× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,650.0 | 2,050.0 | 3.24× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| deg2rad | 1,024 elements | 1,188.8 | 364.8 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,500.0 | 2,300.0 | 3.26× faster |
| Array method: any | 1,024 elements | 877.5 | 269.0 | 3.26× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,415.0 | 4,110.0 | 3.26× faster |
| cumprod | 1,024 elements | 4,404.6 | 1,348.0 | 3.27× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 670.0 | 3.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| Array protocol: repr | 1,024 int64 elements | 17,702.0 | 5,398.4 | 3.28× faster |
| 2D vector addition | existing row, tuple as right operand | 429.1 | 130.6 | 3.29× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,810.0 | 855.0 | 3.29× faster |
| broadcast arrays | 3 elements | 913.0 | 277.5 | 3.29× faster |
| integer true divide | 3 elements, int64 | 516.5 | 156.8 | 3.29× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| full like | 3 elements | 625.5 | 189.5 | 3.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,745.0 | 4,760.0 | 3.31× faster |
| Arguments: std correction | 512 × 3, float64 | 15,715.0 | 4,750.0 | 3.31× faster |
| 3D vector subtraction | existing row, tuple as right operand | 453.3 | 136.8 | 3.31× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 433.9 | 130.9 | 3.31× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 630.0 | 3.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,930.0 | 580.0 | 3.33× faster |
| 3D vector addition | existing row, tuple as right operand | 454.2 | 136.3 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,050.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 750.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 921.5 | 276.0 | 3.34× faster |
| ones like | 1,024 elements | 1,090.0 | 325.5 | 3.35× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 421.7 | 125.5 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| moveaxis | 16 × 64 | 2,036.0 | 605.0 | 3.37× faster |
| degrees | 1,024 elements | 1,217.7 | 361.7 | 3.37× faster |
| Array method: sum | 3 elements | 380.4 | 112.9 | 3.37× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.8 | 132.3 | 3.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 441.5 | 130.6 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 450.7 | 133.1 | 3.39× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 230.0 | 3.39× faster |
| radians | 1,024 elements | 1,249.3 | 367.0 | 3.40× faster |
| integer divide | 3 elements, int64 | 535.9 | 157.1 | 3.41× faster |
| diff | 3 elements | 1,378.0 | 403.5 | 3.42× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,075.0 | 900.0 | 3.42× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 400.0 | 3.43× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,250.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| integer operator.true divide | 3 elements, int64 | 558.6 | 161.4 | 3.46× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 458.0 | 132.1 | 3.47× faster |
| isposinf | 1,024 elements | 1,395.5 | 402.5 | 3.47× faster |
| Output reuse: mean | 512 × 3, float64 | 5,930.0 | 1,710.0 | 3.47× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 520.0 | 3.48× faster |
| hstack | 1,024 elements | 1,362.1 | 391.2 | 3.48× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.8 | 126.0 | 3.50× faster |
| meshgrid | two 32-element vectors | 8,283.0 | 2,367.0 | 3.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,150.0 | 900.0 | 3.50× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,680.0 | 480.0 | 3.50× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,940.0 | 550.0 | 3.53× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,300.0 | 3.54× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 870.0 | 3.54× faster |
| linspace: dtype=bool | 512 samples | 3,595.0 | 1,015.0 | 3.54× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,680.0 | 1,600.0 | 3.55× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,385.0 | 390.0 | 3.55× faster |
| moveaxis | 1 × 3 | 2,091.5 | 587.5 | 3.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 470.0 | 3.57× faster |
| zeros like: dtype=bool | 512 elements | 860.0 | 240.0 | 3.58× faster |
| vecdot | 3 elements | 425.5 | 118.5 | 3.59× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,660.0 | 740.0 | 3.59× faster |
| integer operator.matmul | 3 elements, int64 | 477.9 | 132.6 | 3.60× faster |
| take | 3 elements | 687.0 | 190.5 | 3.61× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,300.0 | 360.0 | 3.61× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,230.0 | 3,370.0 | 3.63× faster |
| ix  | 1,024 elements | 1,735.6 | 477.7 | 3.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 220.0 | 3.64× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,190.0 | 600.0 | 3.65× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,690.0 | 1,280.0 | 3.66× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 1,290.0 | 3.67× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 220.0 | 3.68× faster |
| identity | 2 × 2 | 1,187.5 | 321.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,050.0 | 3.71× faster |
| Arguments: searchsorted right | 8 elements | 800.0 | 215.0 | 3.72× faster |
| full | 3 elements | 489.5 | 131.5 | 3.72× faster |
| operator.matmul | 1,024 elements | 914.0 | 245.5 | 3.72× faster |
| rollaxis | 1 × 3 | 500.0 | 134.0 | 3.73× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,310.0 | 1,415.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| rollaxis | 16 × 64 | 501.5 | 133.5 | 3.76× faster |
| broadcast shapes | 1,024 elements | 880.5 | 234.0 | 3.76× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 210.0 | 3.81× faster |
| repeat | 3 elements | 634.5 | 166.5 | 3.81× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,310.0 | 1,390.0 | 3.82× faster |
| broadcast shapes | 3 elements | 896.0 | 234.0 | 3.83× faster |
| dot | 1,024 elements | 790.3 | 205.8 | 3.84× faster |
| inner | 1,024 elements | 884.0 | 230.0 | 3.84× faster |
| Output reuse: var | 512 × 3, float64 | 14,340.0 | 3,730.0 | 3.84× faster |
| ix  | 3 elements | 1,739.9 | 452.4 | 3.85× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 650.0 | 3.85× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,850.0 | 1,000.0 | 3.85× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,245.0 | 840.0 | 3.86× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,905.0 | 750.0 | 3.87× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 1,600.0 | 3.88× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 250.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,010.0 | 2,310.0 | 3.90× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 205.0 | 3.90× faster |
| interp.unordered | 3 elements | 551.5 | 141.0 | 3.91× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 585.0 | 3.91× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 250.0 | 3.92× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,505.0 | 380.0 | 3.96× faster |
| squared length | 1,024 elements | 820.1 | 205.3 | 3.99× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 950.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 1,100.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| interp | 3 elements | 559.5 | 139.5 | 4.01× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,290.0 | 820.0 | 4.01× faster |
| expand dims | 1,024 elements | 1,181.5 | 292.5 | 4.04× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| linspace: endpoint=False | 512 samples | 2,880.0 | 710.0 | 4.06× faster |
| expand dims | 3 elements | 1,188.5 | 290.0 | 4.10× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,020.0 | 980.0 | 4.10× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Array method: all | 3 elements | 616.6 | 149.7 | 4.12× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| broadcast to | 3 elements | 1,598.0 | 383.5 | 4.17× faster |
| cumsum | 1,024 elements | 4,411.5 | 1,056.5 | 4.18× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,475.0 | 3,425.0 | 4.23× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,650.0 | 1,100.0 | 4.23× faster |
| broadcast to | 1,024 elements | 1,606.0 | 379.0 | 4.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,340.0 | 1,725.0 | 4.26× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,220.0 | 990.0 | 4.26× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,365.0 | 1,015.0 | 4.30× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,335.0 | 6,025.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| operator.matmul | 3 elements | 456.0 | 104.0 | 4.38× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,500.0 | 570.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.0 | 1,120.0 | 4.43× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,710.0 | 1,060.0 | 4.44× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,970.0 | 665.0 | 4.47× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 960.0 | 4.48× faster |
| std | 1,024 elements | 5,967.0 | 1,332.0 | 4.48× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,130.0 | 3,375.0 | 4.48× faster |
| Arguments: var correction | 512 × 3, float64 | 15,255.0 | 3,395.0 | 4.49× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 26,990.0 | 6,005.0 | 4.49× faster |
| argwhere | 1,024 elements | 3,523.5 | 780.6 | 4.51× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| meshgrid | two 3-element vectors | 7,618.5 | 1,678.5 | 4.54× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,835.0 | 6,330.0 | 4.56× faster |
| 2D vector cross product | pre-existing rows | 335.4 | 72.8 | 4.61× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,800.0 | 390.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| ones | 3 elements | 544.1 | 117.5 | 4.63× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,705.0 | 580.0 | 4.66× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 210.0 | 4.67× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 360.0 | 4.69× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 210.0 | 4.76× faster |
| 3D vector dot product | pre-existing rows | 351.5 | 73.6 | 4.78× faster |
| hstack | 3 elements | 922.0 | 192.4 | 4.79× faster |
| array | 1,024 elements | 18,847.0 | 3,878.9 | 4.86× faster |
| dot | 3 elements | 357.8 | 73.6 | 4.86× faster |
| inner | 3 elements | 445.0 | 91.5 | 4.86× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,735.0 | 560.0 | 4.88× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,705.0 | 5,840.0 | 4.92× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 600.0 | 5.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,825.0 | 5,560.0 | 5.00× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,715.0 | 5,510.0 | 5.03× faster |
| Array method: mean | 1,024 elements | 1,612.0 | 320.0 | 5.04× faster |
| 2D vector unary plus | pre-existing rows | 600.0 | 118.8 | 5.05× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,715.0 | 5,090.0 | 5.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 170.0 | 5.06× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,975.0 | 5,310.0 | 5.08× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,120.0 | 220.0 | 5.09× faster |
| zeros like | 1,024 elements | 912.4 | 177.4 | 5.14× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,840.0 | 930.0 | 5.20× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 27,875.1 | 5,340.0 | 5.22× faster |
| 2D vector dot product | pre-existing rows | 380.6 | 72.9 | 5.22× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,935.0 | 370.0 | 5.23× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 260.0 | 5.23× faster |
| determinant | 32 × 32 | 6,271.7 | 1,198.4 | 5.23× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,980.0 | 1,710.0 | 5.25× faster |
| around | 3 elements | 730.0 | 138.0 | 5.29× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,455.0 | 5,000.0 | 5.29× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 360.0 | 5.31× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| Output reuse: prod | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| linalg.det | 32 × 32 | 6,900.0 | 1,292.2 | 5.34× faster |
| ravel multi index | 1,024 elements | 3,734.5 | 698.5 | 5.35× faster |
| cross | 1,024 × 3 | 17,171.5 | 3,171.1 | 5.41× faster |
| unique: return index | 8 elements | 2,950.0 | 540.0 | 5.46× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,905.0 | 1,260.0 | 5.48× faster |
| nansum | 1,024 elements, finite/NaN | 4,594.5 | 836.5 | 5.49× faster |
| linspace: dtype=int64 | 8 samples | 3,310.0 | 600.0 | 5.52× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,770.0 | 500.0 | 5.54× faster |
| Array method: mean | 3 elements | 1,421.5 | 255.0 | 5.57× faster |
| searchsorted | 3 elements | 649.5 | 116.5 | 5.58× faster |
| random.uniform | 3 elements | 1,129.0 | 202.5 | 5.58× faster |
| argsort | 3 elements, non-monotonic | 871.5 | 155.5 | 5.60× faster |
| ones like | 3 elements | 775.5 | 138.0 | 5.62× faster |
| 2D vector squared length | pre-existing rows | 387.8 | 69.0 | 5.62× faster |
| squared length | 3 elements | 409.1 | 72.7 | 5.63× faster |
| outer | 3 elements | 1,103.0 | 196.0 | 5.63× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 230.0 | 5.65× faster |
| isclose | 1,024 elements | 10,282.0 | 1,797.5 | 5.72× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,030.0 | 180.0 | 5.72× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,730.0 | 300.0 | 5.77× faster |
| Array protocol: contains | 1,024 int64 elements | 1,179.1 | 203.0 | 5.81× faster |
| round | 3 elements | 671.2 | 115.4 | 5.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,455.0 | 1,790.0 | 5.84× faster |
| 3D vector squared length | pre-existing rows | 408.2 | 69.8 | 5.85× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,135.0 | 1,730.0 | 5.86× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.1 | 1,720.0 | 5.86× faster |
| linspace: dtype=float64 | 8 samples | 2,890.0 | 490.0 | 5.90× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,170.0 | 2,720.0 | 5.94× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,045.0 | 175.0 | 5.97× faster |
| zeros like | 3 elements | 714.6 | 119.3 | 5.99× faster |
| argmin | 3 elements | 818.5 | 136.5 | 6.00× faster |
| linspace | 1,024 elements | 3,301.8 | 550.5 | 6.00× faster |
| diagflat | 3 elements | 2,336.0 | 386.0 | 6.05× faster |
| isneginf | 3 elements | 838.0 | 138.0 | 6.07× faster |
| Output reuse: amin | 8 × 3, float64 | 1,400.0 | 230.0 | 6.09× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,175.0 | 850.0 | 6.09× faster |
| tile | 1,024 elements | 2,247.0 | 368.0 | 6.11× faster |
| Arguments: interp period | 8 elements | 5,770.0 | 940.0 | 6.14× faster |
| diagflat | 32 elements | 2,927.5 | 475.5 | 6.16× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,110.0 | 180.0 | 6.17× faster |
| argmax | 3 elements | 784.5 | 126.0 | 6.23× faster |
| fabs | 1,024 elements | 2,141.5 | 343.0 | 6.24× faster |
| linspace: dtype=bool | 8 samples | 3,090.0 | 490.0 | 6.31× faster |
| indices | 2 × 2 | 1,777.0 | 273.5 | 6.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,100.0 | 6.55× faster |
| sum | 1,024 elements | 1,144.4 | 174.8 | 6.55× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,395.0 | 210.0 | 6.64× faster |
| linspace: endpoint=False | 8 samples | 2,470.0 | 370.0 | 6.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 1,100.0 | 6.68× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,410.0 | 210.0 | 6.71× faster |
| Output reuse: vecdot | 512 × 3, float64 | 11,635.0 | 1,720.0 | 6.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 1,250.0 | 6.80× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,770.0 | 260.0 | 6.81× faster |
| cumsum | 3 elements | 1,042.0 | 153.0 | 6.81× faster |
| linspace: retstep=True | 8 samples | 2,695.0 | 395.0 | 6.82× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,550.0 | 1,100.0 | 6.86× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,240.0 | 180.0 | 6.89× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| allclose | 1,024 elements | 11,482.5 | 1,643.5 | 6.99× faster |
| interp.periodic | 3 elements | 5,584.5 | 793.0 | 7.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,100.0 | 7.09× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 250.0 | 7.12× faster |
| cumprod | 3 elements | 965.3 | 133.1 | 7.25× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,310.0 | 180.0 | 7.28× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 420.0 | 7.31× faster |
| any | 3 elements | 1,287.5 | 176.0 | 7.32× faster |
| prod | 3 elements | 1,005.5 | 134.5 | 7.48× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,820.0 | 240.0 | 7.58× faster |
| isposinf | 3 elements | 1,041.5 | 137.0 | 7.60× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,950.0 | 900.0 | 7.72× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,950.0 | 900.0 | 7.72× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 900.0 | 7.78× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 900.0 | 7.78× faster |
| ptp | 3 elements | 1,506.5 | 186.0 | 8.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,350.0 | 900.0 | 8.17× faster |
| Output reuse: amin | 512 × 3, float64 | 8,510.0 | 1,040.0 | 8.18× faster |
| clip | 3 elements | 1,340.2 | 163.7 | 8.19× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 900.0 | 8.22× faster |
| any | 1,024 elements | 1,456.0 | 177.0 | 8.23× faster |
| amin | 3 elements | 923.3 | 111.6 | 8.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 900.0 | 8.33× faster |
| amax | 3 elements | 969.7 | 115.9 | 8.37× faster |
| 3D vector squared distance | pre-existing rows | 617.1 | 72.6 | 8.50× faster |
| mean | 1,024 elements | 1,998.0 | 233.5 | 8.56× faster |
| interp.unordered | 1,024 elements | 46,680.5 | 5,450.5 | 8.56× faster |
| sum | 3 elements | 959.5 | 111.4 | 8.61× faster |
| squared distance | 3 elements | 627.7 | 72.5 | 8.66× faster |
| roll | 1,024 elements | 4,530.5 | 520.0 | 8.71× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,470.0 | 960.0 | 8.82× faster |
| 2D vector squared distance | pre-existing rows | 645.3 | 73.1 | 8.83× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 700.0 | 8.86× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 200.0 | 9.05× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| 3D vector distance | pre-existing rows | 1,075.8 | 117.0 | 9.19× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,490.0 | 270.0 | 9.22× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| Output reuse: any | 512 × 3, float64 | 4,920.0 | 520.0 | 9.46× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 650.0 | 9.54× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,670.0 | 175.0 | 9.54× faster |
| 2D vector distance | pre-existing rows | 1,072.9 | 112.4 | 9.55× faster |
| Output reuse: mean | 8 × 3, float64 | 2,390.0 | 250.0 | 9.56× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 700.0 | 9.57× faster |
| distance | 3 elements | 1,076.3 | 110.9 | 9.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,706.5 | 2,020.0 | 9.76× faster |
| nansum | 3 elements, finite/NaN | 2,462.5 | 250.5 | 9.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 700.0 | 9.86× faster |
| linalg.norm | 3 elements | 791.3 | 78.8 | 10.04× faster |
| 3D vector length (norm) | pre-existing rows | 793.4 | 78.7 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| 2D vector length (norm) | pre-existing rows | 803.3 | 79.0 | 10.17× faster |
| all | 3 elements | 1,161.2 | 113.1 | 10.27× faster |
| Output reuse: all | 512 × 3, float64 | 5,045.0 | 480.0 | 10.51× faster |
| normalize | 3 elements | 1,196.9 | 112.6 | 10.63× faster |
| unique: return counts | 8 elements | 5,140.0 | 480.0 | 10.71× faster |
| Arguments: unique equal nan | 8 elements | 5,015.0 | 460.0 | 10.90× faster |
| mean | 3 elements | 1,806.5 | 165.5 | 10.92× faster |
| Output reuse: std | 8 × 3, float64 | 5,570.0 | 510.0 | 10.92× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,030.0 | 185.0 | 10.97× faster |
| Output reuse: var | 8 × 3, float64 | 5,290.0 | 480.0 | 11.02× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,715.5 | 1,696.5 | 11.03× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,740.0 | 245.0 | 11.18× faster |
| linspace | 3 elements | 2,444.3 | 216.4 | 11.30× faster |
| tile | 3 elements | 1,950.5 | 171.5 | 11.37× faster |
| random.randint | 3 elements | 2,702.5 | 236.0 | 11.45× faster |
| determinant | 3 × 3 | 1,487.8 | 129.6 | 11.48× faster |
| Arguments: unique options | 8 elements | 8,730.0 | 760.0 | 11.49× faster |
| 2D vector normalization | pre-existing rows | 1,295.3 | 112.2 | 11.54× faster |
| 3D vector normalization | pre-existing rows | 1,306.3 | 112.5 | 11.61× faster |
| argwhere | 3 elements | 1,567.5 | 133.7 | 11.72× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,780.0 | 730.0 | 12.03× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 187,200.0 | 14,855.0 | 12.60× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,910.0 | 620.0 | 12.76× faster |
| roll | 3 elements | 4,426.0 | 332.0 | 13.33× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,775.0 | 410.0 | 14.09× faster |
| Arguments: var correction | 8 × 3, float64 | 5,425.0 | 380.0 | 14.28× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,070.0 | 410.0 | 14.80× faster |
| Arguments: std correction | 8 × 3, float64 | 5,675.0 | 375.0 | 15.13× faster |
| nanmax | 3 elements, finite/NaN | 1,691.0 | 110.0 | 15.37× faster |
| Array protocol: contains | 3 int64 elements | 1,012.3 | 64.7 | 15.65× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,690.0 | 360.0 | 15.81× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,420.0 | 340.0 | 15.94× faster |
| nanmin | 3 elements, finite/NaN | 1,776.5 | 107.0 | 16.60× faster |
| linalg.det | 3 × 3 | 2,400.0 | 129.3 | 18.56× faster |
| unique | 3 elements | 4,700.0 | 252.4 | 18.62× faster |
| std | 3 elements | 5,175.0 | 226.5 | 22.85× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 147,685.0 | 5,810.0 | 25.42× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,684.9 | 770.0 | 25.56× faster |
| unique: axis=0, return index | 8 × 2 | 16,995.0 | 650.0 | 26.15× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,925.0 | 810.0 | 27.07× faster |
| unique: axis=0, return counts | 8 × 2 | 18,245.0 | 640.0 | 28.51× faster |
| isclose | 3 elements | 8,363.5 | 282.0 | 29.66× faster |
| unique: axis=0, return counts | 512 × 2 | 134,300.0 | 4,340.0 | 30.94× faster |
| unique: axis=0, return index | 512 × 2 | 147,165.0 | 4,190.0 | 35.12× faster |
| allclose | 3 elements | 9,487.5 | 148.5 | 63.89× faster |
| 3D vector cross product | pre-existing rows | 10,975.0 | 119.5 | 91.84× faster |
| cross | 3 elements | 10,987.0 | 119.1 | 92.25× faster |
| Array protocol: repr | 3 int64 elements | 13,602.0 | 113.5 | 119.84× faster |
| coplanar | 4 points | 14,261.0 | 53.5 | 266.56× faster |
| coplanar | 1,024 points | 691,898.7 | 979.0 | 706.74× faster |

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
