# nvarray common-path full benchmark (aarch64, linux)

Measured on `fluffy` (Linux ARM64 WSL) from the `integration/shared-transcendentals` working tree with the shared `exp` and `expm1` changes. The current target policy scores **1,922 of 1,997** cases as meeting their targets.

**2026-12-14 18:45 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1971/1997**
Median nvarray vs NumPy: **2.14× faster** · Average nvarray vs NumPy: **3.57× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 426.0 | 792.5 | 1.86× slower |
| Array method: max **NumPy wins** | 1,024 elements | 485.4 | 897.2 | 1.85× slower |
| fmax **NumPy wins** | 1,024 elements | 449.5 | 827.5 | 1.84× slower |
| Array method: min **NumPy wins** | 1,024 elements | 482.7 | 878.7 | 1.82× slower |
| fmin **NumPy wins** | 1,024 elements | 453.0 | 823.5 | 1.82× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,215.2 | 2,033.5 | 1.67× slower |
| minimum **NumPy wins** | 1,024 elements | 434.3 | 644.9 | 1.48× slower |
| maximum **NumPy wins** | 1,024 elements | 453.8 | 673.7 | 1.48× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,378.4 | 2,025.7 | 1.47× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 790.0 | 1,140.0 | 1.44× slower |
| true divide **NumPy wins** | 1,024 elements | 454.6 | 651.9 | 1.43× slower |
| divide **NumPy wins** | 1,024 elements | 460.2 | 649.9 | 1.41× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 850.0 | 1,140.0 | 1.34× slower |
| ptp **NumPy wins** | 1,024 elements | 1,539.0 | 2,049.0 | 1.33× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 840.0 | 1,080.0 | 1.29× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 880.0 | 1,090.0 | 1.24× slower |
| sqrt **NumPy wins** | 1,024 elements | 580.0 | 705.4 | 1.22× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 900.0 | 1,020.0 | 1.13× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.5 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.5 | 1.04× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,950.0 | 10,300.0 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 55.0 | 56.3 | 1.02× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.0 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 68.5 | 69.5 | 1.01× slower |
| Output reuse: power **NumPy wins** | 512 × 3, float64 | 10,120.0 | 10,230.0 | 1.01× slower |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 960.0 | same speed |
| Array method: tolist | 3 elements | 127.7 | 127.0 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 215.1 | 213.6 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,900.0 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 9,400.0 | 1.02× faster |
| sqrt out | 512 elements | 470.0 | 460.0 | 1.02× faster |
| Array protocol: len | 3 int64 elements | 56.4 | 54.0 | 1.04× faster |
| Array method: tobytes | 3 elements | 96.1 | 91.5 | 1.05× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 9,000.0 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,913.0 | 15,059.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,755.5 | 82,630.5 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 9,100.0 | 1.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,500.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,550.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 9,000.0 | 1.08× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,114.9 | 1,960.0 | 1.08× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,315.0 | 70,343.0 | 1.08× faster |
| sign | 1,024 elements | 696.2 | 639.7 | 1.09× faster |
| Array protocol: reversed | 3 int64 elements | 265.5 | 243.2 | 1.09× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 10,000.0 | 1.10× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 765.0 | 1.11× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,888.0 | 65,274.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.5 | 195.5 | 1.13× faster |
| Output reuse: maximum | 512 × 3, float64 | 870.0 | 770.0 | 1.13× faster |
| ceil | 1,024 elements | 454.6 | 401.7 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,976.5 | 52,087.5 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 8,300.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 8,700.0 | 1.14× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 420.0 | 1.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,255.0 | 6,340.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,300.0 | 1.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 2,700.0 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 8,700.0 | 1.15× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 825.0 | 1.15× faster |
| logical and | 1,024 elements | 750.7 | 651.7 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 390.0 | 1.15× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 380.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 420.0 | 1.17× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 420.0 | 1.17× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 10,000.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,050.0 | 2,600.0 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,300.0 | 1.17× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| bincount | 1,024 elements | 1,291.0 | 1,098.5 | 1.18× faster |
| power | 1,024 elements | 6,808.2 | 5,758.7 | 1.18× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,450.0 | 1.18× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 420.0 | 1.19× faster |
| Array method: transpose | 3 elements | 195.5 | 164.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 2,600.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 198.0 | 166.0 | 1.19× faster |
| Output reuse: isinf | 512 × 3, float64 | 455.0 | 380.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 750.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| interp | 1,024 elements | 3,336.5 | 2,759.5 | 1.21× faster |
| Array method: prod | 1,024 elements | 1,710.0 | 1,414.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 4,200.0 | 1.21× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 9,800.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,100.0 | 1.22× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 9,900.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| Output reuse: floor | 512 × 3, float64 | 485.0 | 395.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 2,600.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,350.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 168.1 | 135.6 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,500.0 | 1.24× faster |
| pow | 1,024 elements | 6,803.4 | 5,484.4 | 1.24× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,030.0 | 830.0 | 1.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 9,800.0 | 1.24× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,505.0 | 21,240.0 | 1.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 2,200.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 4,200.0 | 1.26× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 790.0 | 1.27× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,500.0 | 1.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,300.0 | 1,025.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| right shift | 1,024 elements | 573.2 | 450.9 | 1.27× faster |
| zeros | 1,024 elements | 215.8 | 169.7 | 1.27× faster |
| Array method: ravel | 1,024 elements | 114.6 | 90.1 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,110.0 | 21,310.0 | 1.27× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,200.0 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,150.0 | 21,300.0 | 1.27× faster |
| integer negative | 1,024 elements, int64 | 361.9 | 283.7 | 1.28× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 540.0 | 1.28× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| empty | 1,024 elements | 141.7 | 110.7 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 4,200.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| Array method: ravel | 3 elements | 115.3 | 89.4 | 1.29× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.0 | 171.8 | 1.29× faster |
| amax | 1,024 elements | 1,058.3 | 818.1 | 1.29× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 5,665.0 | 1.29× faster |
| hypot | 1,024 elements | 4,276.3 | 3,282.8 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| amin | 1,024 elements | 1,053.5 | 807.0 | 1.31× faster |
| subtract | 1,024 elements | 422.5 | 322.6 | 1.31× faster |
| random.rand | 1,024 elements | 3,833.0 | 2,920.5 | 1.31× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 16,030.0 | 12,155.0 | 1.32× faster |
| unique | 1,024 elements | 8,213.0 | 6,224.8 | 1.32× faster |
| Output reuse: tan | 512 × 3, float64 | 5,820.0 | 4,410.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 710.0 | 1.32× faster |
| nvarray | 3 elements | 128.9 | 97.3 | 1.32× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 16,050.0 | 12,075.0 | 1.33× faster |
| exp | 1,024 elements | 3,193.5 | 2,397.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 600.0 | 450.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| in-place floor divide | 3 elements | 800.0 | 600.0 | 1.33× faster |
| arange | 1,024 elements | 620.9 | 465.1 | 1.33× faster |
| add | 1,024 elements | 433.9 | 323.7 | 1.34× faster |
| floor | 1,024 elements | 372.6 | 277.5 | 1.34× faster |
| multiply | 1,024 elements | 439.2 | 326.9 | 1.34× faster |
| arctan | 1,024 elements | 3,448.5 | 2,556.0 | 1.35× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,880.0 | 20,650.0 | 1.35× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,340.0 | 20,984.9 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,250.0 | 2,400.0 | 1.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,250.0 | 2,400.0 | 1.35× faster |
| divmod | 1,024 elements | 5,205.4 | 3,842.2 | 1.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 700.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,910.0 | 21,280.0 | 1.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 8,600.0 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,381.6 | 1,014.1 | 1.36× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 16,459.9 | 12,075.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,200.0 | 1.36× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,140.0 | 21,270.0 | 1.37× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 270.0 | 1.37× faster |
| operator.right shift | 1,024 elements | 591.6 | 431.6 | 1.37× faster |
| logical xor | 1,024 elements | 852.0 | 621.0 | 1.37× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 8,500.0 | 1.38× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 225.0 | 1.38× faster |
| nvarray | 1,024 elements | 210.6 | 152.6 | 1.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,545.0 | 20,645.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| square | 1,024 elements | 393.5 | 283.5 | 1.39× faster |
| abs | 1,024 elements | 385.0 | 277.1 | 1.39× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 410.0 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,280.0 | 920.0 | 1.39× faster |
| rint | 1,024 elements | 388.0 | 278.5 | 1.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,090.0 | 780.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 400.0 | 1.40× faster |
| trunc | 1,024 elements | 404.0 | 288.5 | 1.40× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,170.0 | 835.0 | 1.40× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 570.0 | 1.40× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,435.0 | 5,279.9 | 1.41× faster |
| isfinite | 1,024 elements | 357.0 | 253.5 | 1.41× faster |
| operator.floordiv | 1,024 elements | 1,224.6 | 866.9 | 1.41× faster |
| isinf | 1,024 elements | 359.0 | 254.0 | 1.41× faster |
| Output reuse: clip | 512 × 3, float64 | 1,855.0 | 1,310.0 | 1.42× faster |
| count nonzero | 1,024 elements | 512.0 | 361.5 | 1.42× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,860.8 | 2,019.6 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 850.0 | 600.0 | 1.42× faster |
| isnan | 1,024 elements | 361.0 | 254.5 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,520.0 | 1.42× faster |
| atleast 1d | 1,024 elements | 205.5 | 144.5 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,000.0 | 1.43× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 400.0 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,470.0 | 1.43× faster |
| empty | 3 elements | 125.8 | 87.9 | 1.43× faster |
| fromiter | 1,024 elements | 13,463.0 | 9,387.5 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 7,600.0 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,050.0 | 8,400.0 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,184.1 | 825.1 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 800.0 | 1.44× faster |
| array | 3 elements | 219.9 | 152.9 | 1.44× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 180.0 | 125.0 | 1.44× faster |
| Array method: reshape | 3 elements | 168.2 | 116.8 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,950.0 | 7,600.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 7,900.0 | 1.44× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 200.0 | 1.45× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,840.0 | 4,710.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,120.0 | 770.0 | 1.45× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,150.0 | 4,915.0 | 1.45× faster |
| random.seed | seed value | 1,386.5 | 952.0 | 1.46× faster |
| concatenate | 3 elements | 390.0 | 267.5 | 1.46× faster |
| absolute | 1,024 elements | 384.5 | 263.2 | 1.46× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 8,000.0 | 1.46× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 3,770.0 | 1.46× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 7,300.0 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 300.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 640.0 | 1.47× faster |
| squeeze | 1 × 3 | 231.5 | 157.5 | 1.47× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 780.0 | 530.0 | 1.47× faster |
| argmax | 1,024 elements | 1,067.5 | 724.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| arctan2 | 1,024 elements | 8,400.8 | 5,679.9 | 1.48× faster |
| Array protocol: unpickle | 3 int64 elements | 2,644.6 | 1,786.1 | 1.48× faster |
| zeros | 3 elements | 134.9 | 91.1 | 1.48× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 270.0 | 1.48× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 3,280.0 | 1.48× faster |
| log | 1,024 elements | 3,602.5 | 2,428.5 | 1.48× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 525.0 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 530.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,660.0 | 2,455.0 | 1.49× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,880.0 | 1,930.0 | 1.49× faster |
| integer less equal | 1,024 elements, int64 | 397.3 | 265.8 | 1.49× faster |
| integer operator.negative | 1,024 elements, int64 | 414.9 | 277.5 | 1.50× faster |
| log2 | 1,024 elements | 3,655.5 | 2,440.5 | 1.50× faster |
| integer mod | 1,024 elements, int64 | 1,619.5 | 1,080.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 7,000.0 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,805.0 | 3,870.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 1,926.1 | 1,283.4 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,904.1 | 1,268.5 | 1.50× faster |
| integer remainder | 1,024 elements, int64 | 1,623.6 | 1,081.5 | 1.50× faster |
| remainder | 3 elements | 253.1 | 168.2 | 1.50× faster |
| greater equal | 1,024 elements | 401.9 | 266.6 | 1.51× faster |
| float64 | scalar 3 | 129.0 | 85.5 | 1.51× faster |
| flip | 1,024 elements | 343.5 | 227.5 | 1.51× faster |
| integer operator.less | 1,024 elements, int64 | 418.2 | 276.7 | 1.51× faster |
| flip | 3 elements | 347.0 | 229.5 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,100.0 | 8,000.0 | 1.51× faster |
| integer greater | 1,024 elements, int64 | 416.4 | 275.2 | 1.51× faster |
| mod | 3 elements | 254.2 | 167.7 | 1.52× faster |
| negative | 1,024 elements | 406.0 | 267.5 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| logical not | 1,024 elements | 706.6 | 465.3 | 1.52× faster |
| Array method: copy | 1,024 elements | 317.2 | 208.8 | 1.52× faster |
| Output reuse: sin | 512 × 3, float64 | 5,860.0 | 3,850.0 | 1.52× faster |
| integer greater equal | 1,024 elements, int64 | 400.4 | 263.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 2,200.0 | 1.52× faster |
| integer less | 1,024 elements, int64 | 398.7 | 261.8 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| concatenate | 1,024 elements | 699.5 | 458.5 | 1.53× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 4,070.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 7,000.0 | 1.53× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 425.0 | 1.53× faster |
| greater | 1,024 elements | 406.3 | 265.5 | 1.53× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,800.0 | 7,700.0 | 1.53× faster |
| pow | 3 elements | 258.5 | 168.6 | 1.53× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,305.0 | 850.0 | 1.54× faster |
| float64 | scalar 1,024 | 129.0 | 84.0 | 1.54× faster |
| radians | 3 elements | 215.4 | 140.2 | 1.54× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,400.0 | 1,560.0 | 1.54× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,600.0 | 1.54× faster |
| Arguments: take clip | 512 × 3, float64 | 1,895.0 | 1,230.0 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 790.0 | 1.54× faster |
| equal | 1,024 elements | 405.1 | 262.2 | 1.55× faster |
| Array method: astype | 1,024 elements | 456.6 | 295.5 | 1.55× faster |
| less | 1,024 elements | 412.0 | 266.4 | 1.55× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,644.7 | 1,063.2 | 1.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 420.0 | 1.55× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 465.0 | 1.55× faster |
| integer add | 1,024 elements, int64 | 473.3 | 305.4 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| integer equal | 1,024 elements, int64 | 406.5 | 261.8 | 1.55× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,050.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,750.0 | 2,400.0 | 1.56× faster |
| add | 3 elements | 245.4 | 157.0 | 1.56× faster |
| atleast 1d | 3 elements | 208.0 | 133.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 7,800.0 | 1.56× faster |
| Array method: copy | 3 elements | 170.5 | 109.0 | 1.56× faster |
| power | 3 elements | 272.0 | 173.8 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,005.0 | 3,830.0 | 1.57× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 3,550.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 6,300.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 280.0 | 1.57× faster |
| deg2rad | 3 elements | 232.4 | 147.4 | 1.58× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,600.0 | 1.58× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 7,600.0 | 1.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 500.0 | 1.58× faster |
| integer operator.greater equal | 1,024 elements, int64 | 436.9 | 276.5 | 1.58× faster |
| integer operator.greater | 1,024 elements, int64 | 416.7 | 263.6 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 380.0 | 240.0 | 1.58× faster |
| multiply | 3 elements | 244.5 | 154.4 | 1.58× faster |
| degrees | 3 elements | 226.3 | 142.9 | 1.58× faster |
| around.decimals | 1,024 elements | 2,220.0 | 1,401.0 | 1.58× faster |
| tan | 1,024 elements | 4,683.0 | 2,950.3 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Array method: flatten | 3 elements | 176.0 | 110.8 | 1.59× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,570.0 | 3,500.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,900.0 | 2,450.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 6,200.0 | 1.60× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,950.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: divide | 512 × 3, float64 | 720.0 | 450.0 | 1.60× faster |
| iterable | 3 elements | 112.0 | 70.0 | 1.60× faster |
| subtract | 3 elements | 247.4 | 154.5 | 1.60× faster |
| iterable | 1,024 elements | 113.0 | 70.5 | 1.60× faster |
| Array method: all | 1,024 elements | 810.3 | 505.3 | 1.60× faster |
| left shift | 1,024 elements | 506.6 | 315.6 | 1.61× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 5,900.0 | 1.61× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 489.2 | 303.8 | 1.61× faster |
| less equal | 1,024 elements | 428.2 | 265.4 | 1.61× faster |
| var | 3 elements | 4,778.0 | 2,960.0 | 1.61× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 520.0 | 1.62× faster |
| where(condition): 2d | 8 × 2 | 485.0 | 300.0 | 1.62× faster |
| not equal | 1,024 elements | 446.1 | 275.9 | 1.62× faster |
| var | 1,024 elements | 5,633.0 | 3,483.5 | 1.62× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 7,600.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| indices | 32 × 32 | 2,426.5 | 1,498.5 | 1.62× faster |
| integer absolute | 1,024 elements, int64 | 443.1 | 273.6 | 1.62× faster |
| Array method: flatten | 1,024 elements | 322.5 | 199.1 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| random.uniform | 1,024 elements | 4,807.5 | 2,965.0 | 1.62× faster |
| arcsin | 1,024 elements | 4,094.5 | 2,521.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| integer operator.equal | 1,024 elements, int64 | 430.5 | 264.7 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 2,950.0 | 1.63× faster |
| Output reuse: power | 8 × 3, float64 | 570.0 | 350.0 | 1.63× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,500.0 | 920.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 6,500.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 6,800.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 6,800.0 | 1.63× faster |
| sin out | 512 elements | 2,370.0 | 1,450.0 | 1.63× faster |
| rad2deg | 3 elements | 228.0 | 139.4 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 435.4 | 266.1 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 550.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| bitwise and | 1,024 elements | 474.6 | 289.2 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 700.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| prod | 1,024 elements | 2,214.0 | 1,344.0 | 1.65× faster |
| operator.left shift | 1,024 elements | 548.2 | 332.5 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| bitwise or | 1,024 elements | 476.6 | 288.1 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,600.0 | 1.66× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 7,600.0 | 1.66× faster |
| floor divide | 3 elements | 250.4 | 150.7 | 1.66× faster |
| integer not equal | 1,024 elements, int64 | 460.3 | 276.5 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,000.0 | 6,000.0 | 1.67× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 5,700.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| mod | 1,024 elements | 4,909.9 | 2,942.3 | 1.67× faster |
| invert | 1,024 elements | 445.9 | 266.7 | 1.67× faster |
| bitwise invert | 1,024 elements | 446.1 | 266.6 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,900.0 | 4,120.0 | 1.67× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 4,000.0 | 1.68× faster |
| bitwise not | 1,024 elements | 468.6 | 279.7 | 1.68× faster |
| Output reuse: less equal | 512 × 3, float64 | 595.0 | 355.0 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| floor divide | 1,024 elements | 5,041.7 | 3,001.3 | 1.68× faster |
| sin | 1,024 elements | 3,935.3 | 2,340.1 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| sin out | 8 elements | 320.0 | 190.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| bitwise xor | 1,024 elements | 506.2 | 300.4 | 1.69× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,350.0 | 800.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 225.0 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| integer abs | 1,024 elements, int64 | 480.2 | 283.6 | 1.69× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,775.5 | 11,074.5 | 1.70× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 165.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 849.5 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 8,000.0 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 5,700.0 | 1.70× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 2,050.0 | 1.71× faster |
| bincount | 3 elements | 242.5 | 142.0 | 1.71× faster |
| take | 1,024 elements | 1,384.5 | 809.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Output reuse: greater | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 350.0 | 1.71× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,700.0 | 1.72× faster |
| remainder | 1,024 elements | 5,093.9 | 2,967.1 | 1.72× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,950.0 | 2,300.0 | 1.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 7,800.0 | 1.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,800.0 | 8,600.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,800.0 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,190.0 | 1.72× faster |
| integer operator.subtract | 1,024 elements, int64 | 490.4 | 284.6 | 1.72× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 290.0 | 1.72× faster |
| integer multiply | 1,024 elements, int64 | 626.6 | 363.3 | 1.72× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,700.0 | 1.73× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| integer operator.invert | 1,024 elements, int64 | 471.2 | 271.8 | 1.73× faster |
| Output reuse: take | 8 × 3, float64 | 1,110.0 | 640.0 | 1.73× faster |
| 2D vector subtraction | pre-existing rows | 264.7 | 152.0 | 1.74× faster |
| integer subtract | 1,024 elements, int64 | 495.4 | 284.4 | 1.74× faster |
| Output reuse: equal | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.5 | 261.6 | 1.75× faster |
| 3D vector addition | pre-existing rows | 266.3 | 152.4 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 505.6 | 289.3 | 1.75× faster |
| integer operator.absolute | 1,024 elements, int64 | 464.0 | 265.3 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 3,680.0 | 1.75× faster |
| 2D vector component-wise multiplication | pre-existing rows | 270.0 | 154.1 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,393.5 | 2,505.6 | 1.75× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,400.0 | 6,500.0 | 1.75× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 285.0 | 1.75× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 490.0 | 1.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,100.0 | 8,600.0 | 1.76× faster |
| operator.xor | 1,024 elements | 510.0 | 290.3 | 1.76× faster |
| 2D vector addition | pre-existing rows | 265.5 | 151.1 | 1.76× faster |
| Output reuse: concatenate | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| copysign | 3 elements | 262.0 | 148.5 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,290.0 | 9,215.0 | 1.77× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 650.0 | 1.77× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 650.0 | 1.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 633.1 | 357.4 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,550.0 | 2,000.0 | 1.77× faster |
| logical or | 1,024 elements | 749.6 | 421.8 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| log1p | 1,024 elements | 4,997.5 | 2,797.5 | 1.79× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 6,700.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,150.0 | 1,200.0 | 1.79× faster |
| vecdot | 1,024 elements | 875.0 | 488.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,200.0 | 2,900.0 | 1.79× faster |
| Output reuse: sign | 8 × 3, float64 | 305.0 | 170.0 | 1.79× faster |
| integer operator.add | 1,024 elements, int64 | 507.7 | 282.8 | 1.80× faster |
| operator.divmod | 3 elements | 569.3 | 316.9 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 150.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 3,050.0 | 1.80× faster |
| fromiter | 3 elements | 429.0 | 237.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| integer minimum | 1,024 elements, int64 | 444.8 | 245.0 | 1.82× faster |
| fmax | 3 elements | 264.5 | 145.5 | 1.82× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 500.0 | 1.82× faster |
| logical or | 3 elements | 247.5 | 135.9 | 1.82× faster |
| logical xor | 3 elements | 249.2 | 136.8 | 1.82× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| true divide | 3 elements | 237.8 | 130.4 | 1.82× faster |
| frombuffer.writable | 3 elements | 188.0 | 103.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 290.0 | 1.83× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,415.0 | 1,320.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,350.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| argmin | 1,024 elements | 1,059.0 | 576.0 | 1.84× faster |
| frombuffer.writable | 1,024 elements | 189.5 | 103.0 | 1.84× faster |
| Output reuse: cos | 8 × 3, float64 | 405.0 | 220.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 3D vector component-wise multiplication | pre-existing rows | 284.6 | 154.4 | 1.84× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 3D vector subtraction | pre-existing rows | 283.1 | 153.1 | 1.85× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,850.0 | 1,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| round.decimals | 1,024 elements | 2,460.5 | 1,330.0 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,399.5 | 6,700.0 | 1.85× faster |
| fabs | 3 elements | 243.5 | 131.5 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,350.0 | 1.85× faster |
| trunc | 3 elements | 242.0 | 130.5 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,600.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| fmin | 3 elements | 265.0 | 142.5 | 1.86× faster |
| atleast 2d | 1,024 elements | 379.5 | 204.0 | 1.86× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 215.0 | 1.86× faster |
| empty like | 3 elements | 204.0 | 109.5 | 1.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,700.0 | 1.86× faster |
| ndim | 3 elements | 161.5 | 86.5 | 1.87× faster |
| divide | 3 elements | 243.3 | 130.3 | 1.87× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,672.0 | 10,531.0 | 1.87× faster |
| array split | 1,024 elements | 4,463.0 | 2,387.5 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,400.0 | 1.87× faster |
| unique: return counts | 512 elements | 7,590.0 | 4,055.0 | 1.87× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,000.0 | 6,400.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,000.0 | 6,400.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 6,400.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| arange | 3 elements | 273.4 | 145.8 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,400.0 | 3,400.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 350.0 | 1.89× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,830.0 | 970.0 | 1.89× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 265.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| logical and | 3 elements | 245.3 | 129.8 | 1.89× faster |
| signbit | 1,024 elements | 339.5 | 179.5 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: remainder | 8 × 3, float64 | 530.0 | 280.0 | 1.89× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,900.0 | 1.89× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,410.0 | 15,510.0 | 1.90× faster |
| integer maximum | 1,024 elements, int64 | 457.6 | 240.9 | 1.90× faster |
| expm1 | 3 elements | 236.5 | 124.5 | 1.90× faster |
| integer divmod | 3 elements, int64 | 560.7 | 295.1 | 1.90× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,205.0 | 1,160.0 | 1.90× faster |
| integer pow | 1,024 elements, int64 | 1,496.8 | 787.3 | 1.90× faster |
| exp | 3 elements | 234.0 | 123.0 | 1.90× faster |
| atleast 2d | 3 elements | 410.0 | 215.5 | 1.90× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,920.0 | 4,160.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 6,400.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,300.0 | 5,400.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 550.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 220.0 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,005.0 | 15,175.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,750.0 | 4,040.0 | 1.92× faster |
| maximum | 3 elements | 249.1 | 129.8 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| expm1 | 1,024 elements | 3,853.5 | 2,005.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| integer floor divide | 3 elements, int64 | 239.3 | 124.4 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 670.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 1,486.5 | 772.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| square | 3 elements | 243.0 | 126.0 | 1.93× faster |
| integer pow | 3 elements, int64 | 239.3 | 124.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,099.5 | 1,600.0 | 1.94× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,400.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 630.0 | 325.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| Array method: astype | 3 elements | 227.2 | 117.0 | 1.94× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 3,160.0 | 1.94× faster |
| log2 | 3 elements | 240.0 | 123.5 | 1.94× faster |
| cos | 1,024 elements | 5,292.9 | 2,723.6 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,236.8 | 634.5 | 1.95× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,900.0 | 2,000.0 | 1.95× faster |
| floor | 3 elements | 217.3 | 111.0 | 1.96× faster |
| hypot | 3 elements | 245.0 | 125.0 | 1.96× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,150.0 | 6,700.0 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,519.0 | 773.6 | 1.96× faster |
| ceil | 3 elements | 223.9 | 113.9 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,160.0 | 590.0 | 1.97× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 3,000.0 | 1.97× faster |
| arctan2 | 3 elements | 259.7 | 131.8 | 1.97× faster |
| integer not equal | 3 elements, int64 | 240.6 | 121.7 | 1.98× faster |
| rint | 3 elements | 236.5 | 119.5 | 1.98× faster |
| tan | 3 elements | 219.4 | 110.7 | 1.98× faster |
| signbit | 3 elements | 232.0 | 117.0 | 1.98× faster |
| integer power | 3 elements, int64 | 239.4 | 120.7 | 1.98× faster |
| bitwise and | 3 elements | 241.4 | 121.7 | 1.98× faster |
| integer less equal | 3 elements, int64 | 242.3 | 122.1 | 1.98× faster |
| integer true divide | 1,024 elements, int64 | 1,260.5 | 633.8 | 1.99× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,554.9 | 780.0 | 1.99× faster |
| minimum | 3 elements | 248.1 | 124.4 | 1.99× faster |
| integer less | 3 elements, int64 | 243.6 | 122.0 | 2.00× faster |
| interp.periodic | 1,024 elements | 24,908.0 | 12,467.5 | 2.00× faster |
| greater | 3 elements | 248.1 | 124.1 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,700.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 220.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| equal | 3 elements | 247.6 | 123.7 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,170.0 | 16,055.0 | 2.00× faster |
| integer greater equal | 3 elements, int64 | 242.3 | 120.9 | 2.00× faster |
| integer maximum | 3 elements, int64 | 240.5 | 120.0 | 2.00× faster |
| bitwise xor | 3 elements | 243.3 | 121.3 | 2.01× faster |
| ndim | 1,024 elements | 170.5 | 85.0 | 2.01× faster |
| log10 | 1,024 elements | 5,287.5 | 2,635.5 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,450.0 | 5,700.0 | 2.01× faster |
| integer add | 3 elements, int64 | 246.0 | 122.4 | 2.01× faster |
| greater equal | 3 elements | 248.5 | 123.6 | 2.01× faster |
| integer greater | 3 elements, int64 | 241.2 | 119.9 | 2.01× faster |
| log10 | 3 elements | 245.5 | 122.0 | 2.01× faster |
| linalg.norm | 1,024 elements | 1,245.6 | 618.9 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 5,500.0 | 2.02× faster |
| not equal | 3 elements | 247.3 | 122.5 | 2.02× faster |
| integer equal | 3 elements, int64 | 244.1 | 120.8 | 2.02× faster |
| bitwise or | 3 elements | 242.3 | 119.9 | 2.02× faster |
| normalize | 1,024 elements | 1,872.7 | 925.2 | 2.02× faster |
| arctan | 3 elements | 243.0 | 120.0 | 2.02× faster |
| array split | 3 elements | 3,838.5 | 1,894.5 | 2.03× faster |
| right shift | 3 elements | 244.5 | 120.6 | 2.03× faster |
| log1p | 3 elements | 247.5 | 122.0 | 2.03× faster |
| copy | 1,024 elements | 459.0 | 226.0 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 376.0 | 185.0 | 2.03× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 7,900.0 | 2.04× faster |
| less equal | 3 elements | 263.5 | 129.2 | 2.04× faster |
| integer mod | 3 elements, int64 | 240.8 | 117.7 | 2.05× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,764.9 | 16,005.0 | 2.05× faster |
| integer multiply | 3 elements, int64 | 238.6 | 116.3 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| less | 3 elements | 249.7 | 121.5 | 2.06× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,333.0 | 648.1 | 2.06× faster |
| integer remainder | 3 elements, int64 | 242.7 | 117.8 | 2.06× faster |
| split | 1,024 elements | 5,043.0 | 2,447.5 | 2.06× faster |
| left shift | 3 elements | 245.5 | 119.0 | 2.06× faster |
| arcsin | 3 elements | 249.0 | 120.5 | 2.07× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,100.0 | 7,300.0 | 2.07× faster |
| integer negative | 3 elements, int64 | 214.9 | 103.8 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: divide | 8 × 3, float64 | 435.0 | 210.0 | 2.07× faster |
| Output reuse: arccos | 8 × 3, float64 | 415.0 | 200.0 | 2.08× faster |
| sin | 3 elements | 219.9 | 105.7 | 2.08× faster |
| log | 3 elements | 253.0 | 121.5 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,000.0 | 2,400.0 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| arccos | 3 elements | 219.8 | 105.3 | 2.09× faster |
| diagonal | 1 × 3 | 525.0 | 251.5 | 2.09× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 7,900.0 | 2.09× faster |
| fmin.different | 3 elements | 239.5 | 114.5 | 2.09× faster |
| where | 1,024 elements | 1,079.0 | 515.8 | 2.09× faster |
| integer minimum | 3 elements, int64 | 240.8 | 115.1 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,400.0 | 2.09× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 210.0 | 2.10× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,070.0 | 510.0 | 2.10× faster |
| isnan | 3 elements | 242.5 | 115.5 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,050.0 | 500.0 | 2.10× faster |
| isscalar | 3 elements | 524.5 | 249.5 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,200.0 | 5,800.0 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| sign | 3 elements | 219.2 | 104.0 | 2.11× faster |
| diagonal | 32 × 32 | 523.0 | 248.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| column stack | 1,024 elements | 1,656.5 | 784.5 | 2.11× faster |
| isfinite | 3 elements | 243.0 | 115.0 | 2.11× faster |
| sinh | 3 elements | 253.5 | 119.5 | 2.12× faster |
| Output reuse: take | 512 × 3, float64 | 2,080.0 | 980.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 5,600.0 | 2.12× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 550.0 | 2.13× faster |
| copy | 3 elements | 304.5 | 143.0 | 2.13× faster |
| arcsinh | 3 elements | 254.5 | 119.5 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,350.0 | 7,200.0 | 2.13× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| 3D vector component-wise division | pre-existing rows | 271.7 | 127.0 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,700.0 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 7,100.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 205.0 | 2.15× faster |
| round.decimals | 3 elements | 1,594.5 | 742.0 | 2.15× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 3,300.0 | 2.15× faster |
| invert | 3 elements | 224.7 | 104.4 | 2.15× faster |
| isinf | 3 elements | 244.5 | 113.5 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,900.0 | 2.16× faster |
| empty like | 1,024 elements | 229.0 | 106.0 | 2.16× faster |
| integer subtract | 3 elements, int64 | 261.7 | 120.9 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 376.0 | 173.7 | 2.16× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| integer operator.not equal | 3 elements, int64 | 276.9 | 127.8 | 2.17× faster |
| cos | 3 elements | 242.5 | 111.9 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 272.6 | 125.7 | 2.17× faster |
| frombuffer | 3 elements | 223.5 | 103.0 | 2.17× faster |
| integer operator.greater equal | 3 elements, int64 | 263.3 | 121.3 | 2.17× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,600.0 | 5,800.0 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 6,900.0 | 2.17× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,500.0 | 690.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,350.0 | 2,000.0 | 2.17× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 1,700.0 | 2.18× faster |
| squeeze | 1 × 16 × 64 | 234.5 | 107.5 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 550.0 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| logical not | 3 elements | 219.3 | 100.4 | 2.18× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,050.0 | 2.19× faster |
| Output reuse: hypot | 8 × 3, float64 | 515.0 | 235.0 | 2.19× faster |
| operator.floordiv | 3 elements | 264.8 | 120.6 | 2.20× faster |
| bitwise not | 3 elements | 229.5 | 104.4 | 2.20× faster |
| positive | 3 elements | 219.4 | 99.8 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.0 | 3,620.0 | 2.20× faster |
| frombuffer | 1,024 elements | 223.5 | 101.5 | 2.20× faster |
| integer operator.greater | 3 elements, int64 | 265.8 | 120.5 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,450.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,450.0 | 2.21× faster |
| integer absolute | 3 elements, int64 | 224.5 | 101.7 | 2.21× faster |
| integer operator.bitwise and | 3 elements, int64 | 280.8 | 127.1 | 2.21× faster |
| isscalar | 1,024 elements | 528.0 | 238.5 | 2.21× faster |
| operator.right shift | 3 elements | 276.5 | 124.8 | 2.22× faster |
| Array protocol: pickle | 3 int64 elements | 4,200.5 | 1,895.8 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 450.0 | 2.22× faster |
| size | 1,024 elements | 200.0 | 90.0 | 2.22× faster |
| Output reuse: minimum | 8 × 3, float64 | 445.0 | 200.0 | 2.23× faster |
| size | 3 elements | 200.5 | 90.0 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 273.2 | 122.5 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.3 | 121.9 | 2.23× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.0 | 550.0 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| arccos | 1,024 elements | 4,354.6 | 1,942.3 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| integer operator.equal | 3 elements, int64 | 275.3 | 122.3 | 2.25× faster |
| split | 3 elements | 4,375.0 | 1,935.0 | 2.26× faster |
| bitwise invert | 3 elements | 225.2 | 99.6 | 2.26× faster |
| integer operator.multiply | 3 elements, int64 | 265.8 | 117.5 | 2.26× faster |
| integer positive | 1,024 elements, int64 | 460.9 | 203.7 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,850.0 | 1,700.0 | 2.26× faster |
| Output reuse: stack | 512 × 3, float64 | 4,780.0 | 2,110.0 | 2.27× faster |
| integer positive | 3 elements, int64 | 226.1 | 99.6 | 2.27× faster |
| operator.xor | 3 elements | 284.8 | 125.3 | 2.27× faster |
| integer operator.less equal | 3 elements, int64 | 276.3 | 121.5 | 2.27× faster |
| sqrt | 3 elements | 212.4 | 93.4 | 2.27× faster |
| integer operator.invert | 3 elements, int64 | 233.6 | 102.5 | 2.28× faster |
| operator.left shift | 3 elements | 277.9 | 121.9 | 2.28× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,665.0 | 3,360.0 | 2.28× faster |
| integer operator.less | 3 elements, int64 | 274.9 | 120.5 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,900.0 | 830.0 | 2.29× faster |
| integer operator.add | 3 elements, int64 | 278.5 | 121.4 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 670.0 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 690.0 | 300.0 | 2.30× faster |
| searchsorted | 1,024 elements | 9,133.0 | 3,965.0 | 2.30× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| copysign | 1,024 elements | 712.0 | 307.5 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D vector absolute value | pre-existing rows | 222.5 | 95.4 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| integer abs | 3 elements, int64 | 227.1 | 97.0 | 2.34× faster |
| integer operator.subtract | 3 elements, int64 | 269.3 | 114.8 | 2.35× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 340.0 | 2.35× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 440.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,970.0 | 830.0 | 2.37× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 800.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 950.0 | 400.0 | 2.38× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,850.0 | 1,200.0 | 2.38× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,200.0 | 2.38× faster |
| integer operator.remainder | 3 elements, int64 | 276.9 | 116.2 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 485.9 | 203.8 | 2.38× faster |
| Output reuse: not equal | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,055.0 | 440.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D vector unary plus | pre-existing rows | 248.8 | 103.6 | 2.40× faster |
| abs | 3 elements | 224.6 | 93.5 | 2.40× faster |
| 3D vector absolute value | pre-existing rows | 225.0 | 93.5 | 2.41× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,100.0 | 2.41× faster |
| result type | 3 elements | 173.0 | 71.8 | 2.41× faster |
| 3D vector negation | pre-existing rows | 236.9 | 98.3 | 2.41× faster |
| integer operator.positive | 3 elements, int64 | 236.7 | 98.2 | 2.41× faster |
| result type | 1,024 elements | 167.8 | 69.5 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Array method: min | 3 elements | 369.1 | 152.7 | 2.42× faster |
| Array method: max | 3 elements | 371.9 | 153.8 | 2.42× faster |
| absolute | 3 elements | 226.0 | 93.2 | 2.42× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,820.0 | 750.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.negative | 3 elements, int64 | 237.4 | 97.6 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,650.0 | 1,500.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,265.0 | 930.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| negative | 3 elements | 230.4 | 94.5 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 980.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 3D vector unary plus | pre-existing rows | 249.3 | 101.8 | 2.45× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,900.0 | 2,000.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,675.0 | 680.0 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| integer operator.absolute | 3 elements, int64 | 235.9 | 95.6 | 2.47× faster |
| arcsinh | 1,024 elements | 6,906.0 | 2,794.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,570.0 | 1,430.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Output reuse: round | 8 × 3, float64 | 800.0 | 320.0 | 2.50× faster |
| Arguments: unique equal nan | 512 elements | 6,955.0 | 2,780.0 | 2.50× faster |
| repeat | 1,024 elements | 1,865.0 | 744.5 | 2.51× faster |
| Array method: prod | 3 elements | 436.0 | 174.0 | 2.51× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 730.0 | 2.51× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 780.0 | 310.0 | 2.52× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 770.0 | 2.52× faster |
| vstack | 1,024 elements | 1,647.5 | 650.0 | 2.53× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 690.0 | 2.54× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,275.0 | 890.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,750.0 | 2.56× faster |
| column stack | 3 elements | 1,133.0 | 441.5 | 2.57× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,570.0 | 1,390.0 | 2.57× faster |
| bool | scalar 1,024 | 191.5 | 74.5 | 2.57× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 290.5 | 113.0 | 2.57× faster |
| unravel index | 3 elements | 501.5 | 194.5 | 2.58× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 310.0 | 2.58× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,100.0 | 1,200.0 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| array equiv | 1,024 elements | 1,235.0 | 477.0 | 2.59× faster |
| 2D vector negation | pre-existing rows | 250.5 | 96.7 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,100.0 | 2.59× faster |
| diag | 32 elements | 948.5 | 365.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| where(condition): 2d | 512 × 2 | 4,165.0 | 1,600.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,810.5 | 694.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,255.0 | 480.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| shape | 1,024 elements | 182.5 | 69.5 | 2.63× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 460.0 | 2.63× faster |
| bool | scalar 3 | 187.0 | 71.0 | 2.63× faster |
| nonzero | 3 elements | 408.5 | 155.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| full | 1,024 elements | 700.0 | 265.0 | 2.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 700.0 | 2.64× faster |
| squared distance | 1,024 elements | 1,258.2 | 476.0 | 2.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 730.0 | 2.64× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 310.0 | 2.65× faster |
| shape | 3 elements | 184.0 | 69.5 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,100.0 | 3,800.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,500.0 | 2.67× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,050.0 | 2.67× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,295.0 | 860.0 | 2.67× faster |
| array equal | 1,024 elements | 1,073.5 | 401.5 | 2.67× faster |
| Arguments: index range | 512 × 3, float64 | 17,115.0 | 6,365.0 | 2.69× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,920.0 | 1,450.0 | 2.70× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,435.0 | 900.0 | 2.71× faster |
| ones | 1,024 elements | 773.1 | 285.5 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,800.0 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| reshape | 1,024 elements | 505.5 | 185.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,300.0 | 4,500.0 | 2.73× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 3,850.0 | 2.74× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,000.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| sinh | 1,024 elements | 6,442.5 | 2,334.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,970.0 | 1,800.0 | 2.76× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,050.0 | 2.76× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,050.0 | 2.76× faster |
| Arguments: interp period | 512 elements | 9,465.0 | 3,425.0 | 2.76× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| divmod | 3 elements | 553.1 | 199.1 | 2.78× faster |
| vstack | 3 elements | 1,239.5 | 445.0 | 2.79× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| clip | 1,024 elements | 1,724.3 | 618.4 | 2.79× faster |
| around.decimals | 3 elements | 1,799.5 | 644.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,150.0 | 4,350.0 | 2.79× faster |
| all | 1,024 elements | 1,314.5 | 470.6 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 550.0 | 2.80× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,180.0 | 420.0 | 2.81× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 850.0 | 2.82× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.0 | 800.0 | 2.84× faster |
| nanmin | 1,024 elements, finite/NaN | 1,835.0 | 643.5 | 2.85× faster |
| outer | 1,024 elements | 6,476.0 | 2,268.5 | 2.85× faster |
| full like | 1,024 elements | 841.0 | 294.5 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,200.0 | 420.0 | 2.86× faster |
| nanmax | 1,024 elements, finite/NaN | 1,767.0 | 617.5 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 590.0 | 2.86× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 2,300.0 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 820.0 | 2.88× faster |
| stack | 1,024 elements | 1,783.2 | 617.2 | 2.89× faster |
| nonzero | 1,024 elements | 2,332.5 | 806.0 | 2.89× faster |
| Array protocol: iter | 3 int64 elements | 464.5 | 159.8 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| transpose | 1 × 3 | 312.0 | 107.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,350.0 | 2.94× faster |
| transpose | 16 × 64 | 313.0 | 106.5 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,650.0 | 900.0 | 2.94× faster |
| array equiv | 3 elements | 1,024.0 | 347.5 | 2.95× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| count nonzero | 3 elements | 227.5 | 77.0 | 2.95× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 490.0 | 2.96× faster |
| diag | 3 elements | 755.0 | 255.0 | 2.96× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,175.0 | 730.0 | 2.98× faster |
| Array method: any | 3 elements | 734.5 | 245.5 | 2.99× faster |
| random.randint | 1,024 elements | 8,770.0 | 2,930.0 | 2.99× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,855.0 | 4,960.0 | 2.99× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,341.0 | 7,125.4 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 630.0 | 3.00× faster |
| intp | scalar 3 | 209.0 | 69.5 | 3.01× faster |
| intp | scalar 1,024 | 211.0 | 70.0 | 3.01× faster |
| random.rand | 3 elements | 391.0 | 129.5 | 3.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,935.0 | 640.0 | 3.02× faster |
| Array method: sum | 1,024 elements | 535.6 | 176.5 | 3.03× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 345.0 | 3.04× faster |
| isneginf | 1,024 elements | 1,113.0 | 365.5 | 3.05× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,200.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,550.0 | 2,150.0 | 3.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,200.0 | 3.05× faster |
| Output reuse: std | 512 × 3, float64 | 14,815.0 | 4,860.0 | 3.05× faster |
| eye | 2 × 2 | 739.5 | 242.5 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 950.0 | 3.05× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,110.0 | 690.0 | 3.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,150.0 | 3.07× faster |
| Output reuse: clip | 8 × 3, float64 | 1,520.0 | 495.0 | 3.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 700.0 | 3.07× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 6,200.0 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,150.0 | 2,000.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| flatnonzero | 1,024 elements | 2,656.5 | 861.0 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| eye | 32 × 32 | 1,041.0 | 336.5 | 3.09× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,200.0 | 6,200.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,250.0 | 4,900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,200.0 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,900.0 | 3.12× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,470.0 | 470.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,150.0 | 3.13× faster |
| int64 | scalar 3 | 232.0 | 74.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,100.0 | 3.14× faster |
| positive | 1,024 elements | 615.1 | 196.0 | 3.14× faster |
| fliplr | 3 elements | 282.5 | 90.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,100.0 | 3.14× faster |
| diff | 1,024 elements | 1,609.0 | 511.5 | 3.15× faster |
| matmul | 3 elements | 473.3 | 150.4 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,180.0 | 690.0 | 3.16× faster |
| round | 1,024 elements | 839.1 | 265.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| reshape | 3 elements | 531.0 | 167.5 | 3.17× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| Array protocol: repr | 1,024 int64 elements | 18,352.0 | 5,758.5 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,030.0 | 4,705.0 | 3.19× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,525.0 | 790.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,100.0 | 4,700.0 | 3.21× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 700.0 | 3.21× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,550.0 | 1,100.0 | 3.23× faster |
| int64 | scalar 1,024 | 226.0 | 70.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,750.0 | 2,400.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| around | 1,024 elements | 885.5 | 274.0 | 3.23× faster |
| Array protocol: iter | 1,024 int64 elements | 22,614.0 | 6,996.4 | 3.23× faster |
| trace | 32 × 32 | 750.0 | 232.0 | 3.23× faster |
| array equal | 3 elements | 857.0 | 265.0 | 3.23× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 510.7 | 157.4 | 3.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,400.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 2,000.0 | 3.25× faster |
| linspace: dtype=float64 | 512 samples | 3,515.0 | 1,080.0 | 3.25× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,350.0 | 3.26× faster |
| stack | 3 elements | 1,394.6 | 427.1 | 3.27× faster |
| sort | 3 elements, non-monotonic | 560.0 | 171.5 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,050.0 | 320.0 | 3.28× faster |
| Output reuse: mean | 512 × 3, float64 | 5,940.0 | 1,800.0 | 3.30× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 6,300.0 | 3.30× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| Output reuse: argmax | 8 × 3, float64 | 795.0 | 240.0 | 3.31× faster |
| matmul | 1,024 elements | 922.1 | 278.1 | 3.32× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 515.4 | 155.4 | 3.32× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 524.4 | 157.9 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,650.0 | 2,300.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 540.0 | 3.33× faster |
| Arguments: std correction | 512 × 3, float64 | 15,725.0 | 4,689.9 | 3.35× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 531.8 | 158.2 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,920.0 | 570.0 | 3.37× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 503.0 | 149.3 | 3.37× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,750.0 | 2,300.0 | 3.37× faster |
| linspace: dtype=int64 | 512 samples | 3,945.0 | 1,170.0 | 3.37× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 507.2 | 150.1 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,200.0 | 650.0 | 3.38× faster |
| Arguments: ones like shape | 8 × 3, float64 | 880.0 | 260.0 | 3.38× faster |
| fliplr | 1,024 elements | 278.0 | 82.0 | 3.39× faster |
| 2D vector addition | indexed row, tuple as right operand | 508.9 | 150.0 | 3.39× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,050.0 | 6,200.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| cumprod | 1,024 elements | 4,482.2 | 1,314.5 | 3.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 850.0 | 3.41× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 850.0 | 3.41× faster |
| 2D vector addition | indexed row, tuple as left operand | 513.0 | 150.3 | 3.41× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 514.6 | 150.7 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| Array method: sum | 3 elements | 359.5 | 105.0 | 3.42× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 519.6 | 151.3 | 3.43× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,450.0 | 1,000.0 | 3.45× faster |
| 3D vector addition | indexed row, tuple as left operand | 531.7 | 153.5 | 3.46× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 501.7 | 144.8 | 3.46× faster |
| Array method: any | 1,024 elements | 862.5 | 248.5 | 3.47× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 3D vector addition | indexed row, tuple as right operand | 519.6 | 148.4 | 3.50× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 521.3 | 148.8 | 3.50× faster |
| ix  | 1,024 elements | 1,691.2 | 481.0 | 3.52× faster |
| broadcast arrays | 1,024 elements | 907.5 | 258.0 | 3.52× faster |
| ones like | 1,024 elements | 979.5 | 278.0 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,050.0 | 3.52× faster |
| flatnonzero | 3 elements | 745.0 | 211.0 | 3.53× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D vector addition | existing row, tuple as left operand | 425.1 | 119.8 | 3.55× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 245.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| broadcast arrays | 3 elements | 905.5 | 254.0 | 3.56× faster |
| integer true divide | 3 elements, int64 | 515.8 | 144.5 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| trace | 1 × 3 | 791.0 | 220.5 | 3.59× faster |
| 2D vector addition | existing row, tuple as right operand | 423.7 | 117.9 | 3.59× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,710.0 | 475.0 | 3.60× faster |
| Arguments: searchsorted right | 512 elements | 810.0 | 225.0 | 3.60× faster |
| distance | 1,024 elements | 1,826.1 | 505.0 | 3.62× faster |
| frombuffer.offset | 3 elements | 410.5 | 113.5 | 3.62× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,580.0 | 1,540.0 | 3.62× faster |
| moveaxis | 16 × 64 | 1,998.5 | 551.5 | 3.62× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 552.7 | 152.0 | 3.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,820.0 | 500.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,920.0 | 800.0 | 3.65× faster |
| moveaxis | 1 × 3 | 2,023.5 | 553.5 | 3.66× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 434.4 | 118.5 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| linspace: dtype=bool | 512 samples | 3,560.0 | 970.0 | 3.67× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.0 | 770.0 | 3.68× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,050.0 | 1,100.0 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 418.3 | 113.6 | 3.68× faster |
| ix  | 3 elements | 1,717.1 | 465.7 | 3.69× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,250.0 | 610.0 | 3.69× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 544.3 | 147.1 | 3.70× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 421.8 | 113.8 | 3.71× faster |
| frombuffer.offset | 1,024 elements | 420.0 | 113.0 | 3.72× faster |
| integer divide | 3 elements, int64 | 513.0 | 137.8 | 3.72× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,350.0 | 3.73× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,750.0 | 1,270.0 | 3.74× faster |
| Output reuse: amax | 512 × 3, float64 | 8,495.0 | 2,270.0 | 3.74× faster |
| hstack | 1,024 elements | 1,366.4 | 364.9 | 3.74× faster |
| linspace: retstep=True | 512 samples | 3,075.0 | 820.0 | 3.75× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,100.0 | 1,360.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| operator.matmul | 1,024 elements | 865.5 | 230.0 | 3.76× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 428.3 | 113.8 | 3.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,260.0 | 3.77× faster |
| vecdot | 3 elements | 421.0 | 111.5 | 3.78× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,210.0 | 4,290.0 | 3.78× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,285.0 | 340.0 | 3.78× faster |
| 2D vector subtraction | existing row, tuple as left operand | 432.7 | 114.1 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| broadcast shapes | 1,024 elements | 884.0 | 232.5 | 3.80× faster |
| Arguments: searchsorted right | 8 elements | 800.0 | 210.0 | 3.81× faster |
| where | 3 elements | 526.8 | 138.2 | 3.81× faster |
| ravel multi index | 3 elements | 614.0 | 161.0 | 3.81× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 430.1 | 112.6 | 3.82× faster |
| isposinf | 1,024 elements | 1,397.5 | 365.5 | 3.82× faster |
| deg2rad | 1,024 elements | 1,251.0 | 327.1 | 3.82× faster |
| radians | 1,024 elements | 1,191.5 | 311.3 | 3.83× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,985.0 | 1,040.0 | 3.83× faster |
| identity | 32 × 32 | 1,387.5 | 362.0 | 3.83× faster |
| 2D vector subtraction | existing row, tuple as right operand | 450.5 | 117.4 | 3.84× faster |
| Array method: all | 3 elements | 613.1 | 158.6 | 3.87× faster |
| squared length | 1,024 elements | 824.5 | 213.0 | 3.87× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 441.5 | 114.0 | 3.87× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 442.4 | 114.0 | 3.88× faster |
| inner | 1,024 elements | 889.0 | 229.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 850.0 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,985.0 | 2,310.0 | 3.89× faster |
| integer operator.matmul | 3 elements, int64 | 484.0 | 124.3 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector subtraction | existing row, tuple as left operand | 445.9 | 114.3 | 3.90× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 442.6 | 112.7 | 3.93× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 350.0 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,550.0 | 900.0 | 3.94× faster |
| diff | 3 elements | 1,405.0 | 355.5 | 3.95× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,985.0 | 755.0 | 3.95× faster |
| 3D vector addition | existing row, tuple as right operand | 467.9 | 118.2 | 3.96× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,305.0 | 580.0 | 3.97× faster |
| integer operator.true divide | 3 elements, int64 | 537.7 | 135.2 | 3.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,445.0 | 360.0 | 4.01× faster |
| broadcast shapes | 3 elements | 928.0 | 230.5 | 4.03× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,210.0 | 1,040.0 | 4.05× faster |
| rollaxis | 1 × 3 | 504.0 | 124.5 | 4.05× faster |
| rollaxis | 16 × 64 | 506.0 | 124.0 | 4.08× faster |
| take | 3 elements | 655.0 | 160.5 | 4.08× faster |
| dot | 1,024 elements | 848.1 | 207.6 | 4.09× faster |
| 3D vector addition | existing row, tuple as left operand | 466.7 | 113.9 | 4.10× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: var | 512 × 3, float64 | 14,305.0 | 3,475.0 | 4.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 1,500.0 | 4.13× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 565.0 | 4.14× faster |
| identity | 2 × 2 | 1,098.0 | 264.5 | 4.15× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,900.0 | 7,420.0 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,750.0 | 900.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,975.0 | 710.0 | 4.19× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,000.0 | 1,670.0 | 4.19× faster |
| 3D vector subtraction | existing row, tuple as right operand | 471.7 | 112.3 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,480.0 | 350.0 | 4.23× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,355.0 | 3,360.0 | 4.27× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,494.9 | 7,115.0 | 4.29× faster |
| Output reuse: prod | 512 × 3, float64 | 4,335.0 | 1,010.0 | 4.29× faster |
| meshgrid | two 32-element vectors | 8,921.5 | 2,064.5 | 4.32× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,370.0 | 3,320.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,510.0 | 810.0 | 4.33× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,399.9 | 6,310.0 | 4.34× faster |
| 2D vector cross product | pre-existing rows | 334.6 | 76.5 | 4.37× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,780.0 | 1,090.0 | 4.39× faster |
| expand dims | 3 elements | 1,180.0 | 268.5 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| expand dims | 1,024 elements | 1,182.5 | 268.0 | 4.41× faster |
| unique: return index | 512 elements | 8,960.0 | 2,030.0 | 4.41× faster |
| cumsum | 1,024 elements | 4,459.5 | 1,004.0 | 4.44× faster |
| zeros like: dtype=int | 8 elements | 800.0 | 180.0 | 4.44× faster |
| linspace: endpoint=False | 512 samples | 2,900.0 | 650.0 | 4.46× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| operator.matmul | 3 elements | 432.0 | 96.5 | 4.48× faster |
| std | 1,024 elements | 5,944.5 | 1,326.5 | 4.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,370.0 | 970.0 | 4.51× faster |
| Arguments: var correction | 512 × 3, float64 | 15,160.0 | 3,350.0 | 4.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,185.0 | 5,990.0 | 4.54× faster |
| broadcast to | 1,024 elements | 1,585.0 | 348.5 | 4.55× faster |
| full like | 3 elements | 608.0 | 133.5 | 4.55× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,400.0 | 4.58× faster |
| full | 3 elements | 474.5 | 103.0 | 4.61× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| broadcast to | 3 elements | 1,613.5 | 346.0 | 4.66× faster |
| argwhere | 1,024 elements | 3,471.3 | 742.8 | 4.67× faster |
| rad2deg | 1,024 elements | 1,247.7 | 265.6 | 4.70× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| degrees | 1,024 elements | 1,188.2 | 252.0 | 4.72× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,755.0 | 370.0 | 4.74× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,720.0 | 980.0 | 4.82× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,060.0 | 220.0 | 4.82× faster |
| inner | 3 elements | 446.0 | 92.5 | 4.82× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 200.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| array | 1,024 elements | 19,924.0 | 4,095.1 | 4.87× faster |
| interp.unordered | 3 elements | 558.0 | 114.5 | 4.87× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 800.0 | 4.88× faster |
| repeat | 3 elements | 637.5 | 130.0 | 4.90× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,030.0 | 210.0 | 4.90× faster |
| interp | 3 elements | 554.0 | 112.5 | 4.92× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,110.0 | 630.0 | 4.94× faster |
| 2D vector dot product | pre-existing rows | 380.1 | 76.5 | 4.97× faster |
| 3D vector dot product | pre-existing rows | 366.8 | 73.5 | 4.99× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,349.9 | 5,280.0 | 4.99× faster |
| dot | 3 elements | 364.5 | 72.9 | 5.00× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,680.0 | 930.0 | 5.03× faster |
| cross | 1,024 × 3 | 16,276.0 | 3,226.4 | 5.04× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,845.0 | 5,310.0 | 5.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 170.0 | 5.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,365.0 | 5,800.0 | 5.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,440.0 | 5,800.0 | 5.08× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,214.9 | 5,550.0 | 5.08× faster |
| meshgrid | two 3-element vectors | 7,239.5 | 1,423.0 | 5.09× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,085.0 | 5,320.0 | 5.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,470.0 | 680.0 | 5.10× faster |
| Array method: mean | 1,024 elements | 1,620.5 | 317.5 | 5.10× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,890.0 | 370.0 | 5.11× faster |
| linalg.det | 32 × 32 | 6,541.6 | 1,277.4 | 5.12× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,030.0 | 200.0 | 5.15× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,855.0 | 360.0 | 5.15× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,895.0 | 1,330.0 | 5.18× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,785.0 | 5,545.0 | 5.19× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,630.0 | 5.20× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 250.0 | 5.24× faster |
| 3D vector squared length | pre-existing rows | 386.8 | 73.8 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,990.0 | 1,710.0 | 5.26× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,505.0 | 5,010.0 | 5.29× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,700.0 | 510.0 | 5.29× faster |
| determinant | 32 × 32 | 6,426.4 | 1,209.8 | 5.31× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,830.0 | 530.0 | 5.34× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 230.0 | 5.43× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,890.0 | 530.0 | 5.45× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,960.0 | 3,100.0 | 5.47× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,375.0 | 250.0 | 5.50× faster |
| hstack | 3 elements | 953.7 | 173.3 | 5.50× faster |
| 2D vector squared length | pre-existing rows | 407.5 | 73.6 | 5.54× faster |
| Output reuse: amax | 8 × 3, float64 | 1,385.0 | 250.0 | 5.54× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,530.0 | 1,720.0 | 5.54× faster |
| squared length | 3 elements | 393.7 | 70.0 | 5.62× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,950.0 | 340.0 | 5.74× faster |
| Arguments: unique options | 512 elements | 16,600.0 | 2,890.0 | 5.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,231.4 | 213.9 | 5.76× faster |
| Output reuse: amin | 8 × 3, float64 | 1,385.0 | 240.0 | 5.77× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,390.0 | 2,290.0 | 5.85× faster |
| Array method: mean | 3 elements | 1,419.5 | 241.5 | 5.88× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| isclose | 1,024 elements | 10,266.5 | 1,740.0 | 5.90× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 220.0 | 5.91× faster |
| ones | 3 elements | 551.1 | 93.0 | 5.93× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,719.9 | 290.0 | 5.93× faster |
| linspace: dtype=int64 | 8 samples | 3,275.0 | 550.0 | 5.95× faster |
| diagflat | 32 elements | 2,532.0 | 422.5 | 5.99× faster |
| ravel multi index | 1,024 elements | 3,801.0 | 628.0 | 6.05× faster |
| nansum | 1,024 elements, finite/NaN | 4,308.5 | 711.0 | 6.06× faster |
| unique: return index | 8 elements | 2,795.0 | 450.0 | 6.21× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 210.0 | 6.24× faster |
| around | 3 elements | 722.0 | 114.5 | 6.31× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| zeros like | 1,024 elements | 922.3 | 144.1 | 6.40× faster |
| sum | 1,024 elements | 1,120.0 | 173.0 | 6.47× faster |
| linspace | 1,024 elements | 3,237.5 | 498.6 | 6.49× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,250.0 | 500.0 | 6.50× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 11,895.0 | 1,830.0 | 6.50× faster |
| argmax | 3 elements | 766.5 | 117.5 | 6.52× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 11,940.0 | 1,830.0 | 6.52× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 12,420.0 | 1,875.0 | 6.62× faster |
| argmin | 3 elements | 779.0 | 116.5 | 6.69× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 430.0 | 6.70× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,280.0 | 190.0 | 6.74× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,470.0 | 810.0 | 6.75× faster |
| ones like | 3 elements | 773.0 | 113.5 | 6.81× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| searchsorted | 3 elements | 643.5 | 92.5 | 6.96× faster |
| linspace: dtype=bool | 8 samples | 3,075.0 | 440.0 | 6.99× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 1,000.0 | 7.00× faster |
| allclose | 1,024 elements | 11,481.0 | 1,639.0 | 7.00× faster |
| argsort | 3 elements, non-monotonic | 892.0 | 127.0 | 7.02× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 250.0 | 7.04× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,225.0 | 1,730.0 | 7.07× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,275.0 | 180.0 | 7.08× faster |
| tile | 1,024 elements | 2,245.5 | 314.0 | 7.15× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,395.0 | 195.0 | 7.15× faster |
| zeros like | 3 elements | 726.4 | 101.4 | 7.16× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 370.0 | 7.22× faster |
| round | 3 elements | 688.0 | 95.3 | 7.22× faster |
| Arguments: interp period | 8 elements | 6,095.0 | 840.0 | 7.26× faster |
| fabs | 1,024 elements | 2,134.5 | 293.5 | 7.27× faster |
| isneginf | 3 elements | 820.0 | 112.5 | 7.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| diagflat | 3 elements | 2,289.0 | 313.5 | 7.30× faster |
| outer | 3 elements | 1,101.5 | 150.0 | 7.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,350.0 | 1,000.0 | 7.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 1,000.0 | 7.40× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 330.0 | 7.42× faster |
| random.uniform | 3 elements | 1,235.5 | 165.0 | 7.49× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 400.0 | 7.67× faster |
| cumsum | 3 elements | 997.5 | 128.5 | 7.76× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,790.0 | 230.0 | 7.78× faster |
| interp.unordered | 1,024 elements | 42,283.0 | 5,327.5 | 7.94× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 230.0 | 7.96× faster |
| any | 3 elements | 1,225.0 | 152.0 | 8.06× faster |
| cumprod | 3 elements | 973.0 | 118.9 | 8.18× faster |
| prod | 3 elements | 983.0 | 120.0 | 8.19× faster |
| 2D vector squared distance | pre-existing rows | 640.7 | 77.8 | 8.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,599.5 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| 3D vector squared distance | pre-existing rows | 640.6 | 77.3 | 8.29× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 220.0 | 8.32× faster |
| amax | 3 elements | 960.0 | 115.0 | 8.35× faster |
| amin | 3 elements | 912.5 | 107.4 | 8.50× faster |
| ptp | 3 elements | 1,423.5 | 167.5 | 8.50× faster |
| squared distance | 3 elements | 620.1 | 72.7 | 8.53× faster |
| sum | 3 elements | 940.5 | 109.5 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| mean | 1,024 elements | 1,847.5 | 212.5 | 8.69× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 550.0 | 8.89× faster |
| any | 1,024 elements | 1,359.5 | 152.0 | 8.94× faster |
| 2D vector length (norm) | pre-existing rows | 744.2 | 83.1 | 8.96× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| isposinf | 3 elements | 1,028.5 | 114.0 | 9.02× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,305.0 | 250.0 | 9.22× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,310.0 | 250.0 | 9.24× faster |
| 3D vector length (norm) | pre-existing rows | 792.6 | 85.3 | 9.29× faster |
| indices | 2 × 2 | 1,731.0 | 186.0 | 9.31× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 650.0 | 9.38× faster |
| Output reuse: mean | 8 × 3, float64 | 2,360.0 | 250.0 | 9.44× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,700.0 | 180.0 | 9.44× faster |
| linalg.norm | 3 elements | 752.7 | 79.1 | 9.52× faster |
| 2D vector distance | pre-existing rows | 1,045.2 | 108.8 | 9.61× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,440.0 | 870.0 | 9.70× faster |
| clip | 3 elements | 1,407.0 | 144.7 | 9.72× faster |
| roll | 1,024 elements | 4,516.5 | 457.5 | 9.87× faster |
| interp.periodic | 3 elements | 5,768.5 | 582.5 | 9.90× faster |
| all | 3 elements | 1,124.9 | 112.7 | 9.98× faster |
| distance | 3 elements | 1,092.7 | 108.7 | 10.05× faster |
| Output reuse: all | 512 × 3, float64 | 5,040.0 | 500.0 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 600.0 | 10.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 600.0 | 10.58× faster |
| 3D vector distance | pre-existing rows | 1,090.2 | 103.0 | 10.58× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 600.0 | 10.67× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,000.0 | 180.0 | 11.11× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,700.0 | 600.0 | 11.17× faster |
| nansum | 3 elements, finite/NaN | 2,312.0 | 206.5 | 11.20× faster |
| mean | 3 elements | 1,661.5 | 148.0 | 11.23× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,730.0 | 240.0 | 11.38× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,850.0 | 600.0 | 11.42× faster |
| linalg.det | 3 × 3 | 1,485.0 | 129.2 | 11.49× faster |
| linspace | 3 elements | 2,453.4 | 207.2 | 11.84× faster |
| unique: axis=0, return counts | 512 × 2 | 138,204.9 | 11,540.0 | 11.98× faster |
| Output reuse: std | 8 × 3, float64 | 5,585.0 | 465.0 | 12.01× faster |
| 3D vector normalization | pre-existing rows | 1,227.0 | 101.5 | 12.09× faster |
| Output reuse: var | 8 × 3, float64 | 5,320.0 | 440.0 | 12.09× faster |
| 2D vector normalization | pre-existing rows | 1,188.3 | 97.4 | 12.20× faster |
| unique: return counts | 8 elements | 5,140.0 | 420.0 | 12.24× faster |
| Arguments: unique equal nan | 8 elements | 4,980.0 | 405.0 | 12.30× faster |
| determinant | 3 × 3 | 1,591.1 | 129.0 | 12.33× faster |
| unique: axis=0, return index | 512 × 2 | 142,104.9 | 11,170.0 | 12.72× faster |
| normalize | 3 elements | 1,167.4 | 91.4 | 12.77× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,444.9 | 11,315.0 | 13.21× faster |
| argwhere | 3 elements | 1,554.2 | 117.1 | 13.27× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,820.0 | 655.0 | 13.47× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,850.0 | 580.0 | 13.53× faster |
| random.randint | 3 elements | 2,750.0 | 201.5 | 13.65× faster |
| roll | 3 elements | 4,256.5 | 293.5 | 14.50× faster |
| Arguments: unique options | 8 elements | 8,995.0 | 620.0 | 14.51× faster |
| Arguments: var correction | 8 × 3, float64 | 5,395.0 | 360.0 | 14.99× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,655.0 | 375.0 | 15.08× faster |
| nanmax | 3 elements, finite/NaN | 1,699.0 | 112.5 | 15.10× faster |
| tile | 3 elements | 1,976.5 | 130.5 | 15.15× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,790.0 | 380.0 | 15.24× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,040.0 | 390.0 | 15.49× faster |
| Array protocol: contains | 3 int64 elements | 1,062.3 | 68.2 | 15.58× faster |
| nanmin | 3 elements, finite/NaN | 1,680.0 | 107.0 | 15.70× faster |
| Arguments: std correction | 8 × 3, float64 | 5,665.0 | 360.0 | 15.74× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,370.0 | 340.0 | 15.79× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,309.9 | 11,605.0 | 17.43× faster |
| unique | 3 elements | 4,500.0 | 221.1 | 20.35× faster |
| std | 3 elements | 5,159.5 | 207.5 | 24.87× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,645.0 | 710.0 | 27.67× faster |
| unique: axis=0, return index | 8 × 2 | 16,250.0 | 540.0 | 30.09× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,260.0 | 700.0 | 33.23× faster |
| unique: axis=0, return counts | 8 × 2 | 18,805.0 | 545.0 | 34.50× faster |
| isclose | 3 elements | 8,386.0 | 239.5 | 35.01× faster |
| allclose | 3 elements | 9,527.5 | 141.5 | 67.33× faster |
| 3D vector cross product | pre-existing rows | 10,997.5 | 100.0 | 109.98× faster |
| Array protocol: repr | 3 int64 elements | 12,878.5 | 112.2 | 114.78× faster |
| cross | 3 elements | 11,075.0 | 94.6 | 117.07× faster |
| coplanar | 4 points | 13,477.5 | 51.0 | 264.26× faster |
| coplanar | 1,024 points | 680,136.7 | 1,064.0 | 639.23× faster |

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
