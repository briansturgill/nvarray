# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 13:24 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1974/1997**
Median nvarray vs NumPy: **2.25× faster** · Average nvarray vs NumPy: **3.73× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 425.0 | 792.0 | 1.86× slower |
| Array method: min **NumPy wins** | 1,024 elements | 470.0 | 873.4 | 1.86× slower |
| fmin **NumPy wins** | 1,024 elements | 456.0 | 826.5 | 1.81× slower |
| Array method: max **NumPy wins** | 1,024 elements | 464.4 | 841.1 | 1.81× slower |
| fmax **NumPy wins** | 1,024 elements | 496.0 | 823.5 | 1.66× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,222.7 | 2,023.1 | 1.65× slower |
| divide **NumPy wins** | 1,024 elements | 457.9 | 676.5 | 1.48× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,389.8 | 2,039.2 | 1.47× slower |
| maximum **NumPy wins** | 1,024 elements | 437.0 | 633.3 | 1.45× slower |
| minimum **NumPy wins** | 1,024 elements | 442.1 | 632.2 | 1.43× slower |
| true divide **NumPy wins** | 1,024 elements | 453.2 | 631.8 | 1.39× slower |
| ptp **NumPy wins** | 1,024 elements | 1,569.5 | 2,051.5 | 1.31× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 840.0 | 1,070.0 | 1.27× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 850.0 | 1,080.0 | 1.27× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 840.0 | 1,020.0 | 1.21× slower |
| sqrt **NumPy wins** | 1,024 elements | 612.0 | 735.5 | 1.20× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 900.0 | 1,080.0 | 1.20× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 79.0 | 1.17× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 890.0 | 1,025.0 | 1.15× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 68.0 | 73.0 | 1.07× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| Array method: tolist **NumPy wins** | 3 elements | 127.3 | 129.1 | 1.01× slower |
| Array protocol: len | 1,024 int64 elements | 56.4 | 56.3 | 1.00× faster |
| Array protocol: len | 3 int64 elements | 56.3 | 56.2 | 1.00× faster |
| Output reuse: sign | 512 × 3, float64 | 965.0 | 960.0 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 9,800.0 | 1.02× faster |
| sqrt out | 512 elements | 500.0 | 490.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 9,300.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,500.0 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 10,129.9 | 9,690.0 | 1.05× faster |
| Array method: tobytes | 1,024 elements | 210.1 | 200.3 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,215.5 | 70,004.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 90,615.0 | 85,141.0 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 9,000.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,900.0 | 1.09× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 500.0 | 1.10× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 500.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 8,900.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,800.0 | 1.10× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,060.0 | 11,840.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,020.0 | 66,058.0 | 1.11× faster |
| Array method: tobytes | 3 elements | 96.1 | 86.7 | 1.11× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,900.0 | 8,900.0 | 1.11× faster |
| sign | 1,024 elements | 704.0 | 631.4 | 1.11× faster |
| Array method: tolist | 1,024 elements | 16,874.5 | 15,118.0 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 4,200.0 | 1.12× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 271.6 | 241.7 | 1.12× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 800.0 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 390.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,874.0 | 51,747.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| bincount | 1,024 elements | 1,263.5 | 1,103.0 | 1.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,035.0 | 11,360.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,700.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,700.0 | 1.15× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 2,700.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 2,650.0 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,700.0 | 1.16× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,700.0 | 1.16× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,305.0 | 6,285.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,270.0 | 11,350.0 | 1.17× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 735.0 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 480.0 | 410.0 | 1.17× faster |
| Array method: tolist.rows | 3 × 3 float64 | 233.0 | 199.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,700.0 | 1.17× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 725.0 | 1.17× faster |
| Array method: prod | 1,024 elements | 1,729.0 | 1,474.5 | 1.17× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| logical and | 1,024 elements | 750.6 | 637.2 | 1.18× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,250.0 | 8,700.0 | 1.18× faster |
| interp | 1,024 elements | 3,307.0 | 2,794.0 | 1.18× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Array method: transpose | 3 elements | 200.0 | 168.5 | 1.19× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 790.0 | 1.19× faster |
| Array method: transpose | 1,024 elements | 200.0 | 168.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 2,600.0 | 1.19× faster |
| Output reuse: isnan | 512 × 3, float64 | 455.0 | 380.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 500.0 | 1.20× faster |
| Output reuse: floor | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.0 | 1,850.0 | 1.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 9,130.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,150.0 | 2,600.0 | 1.21× faster |
| pow | 1,024 elements | 6,805.8 | 5,597.2 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,300.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,100.0 | 1.22× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,200.0 | 1.23× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.0 | 119.5 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 9,750.0 | 1.24× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 4,100.0 | 1.24× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: abs | 512 × 3, float64 | 500.0 | 400.0 | 1.25× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,700.0 | 1.26× faster |
| unique | 1,024 elements | 8,218.0 | 6,510.4 | 1.26× faster |
| exp | 1,024 elements | 3,201.0 | 2,533.0 | 1.26× faster |
| power | 1,024 elements | 6,800.0 | 5,379.1 | 1.26× faster |
| random.rand | 1,024 elements | 3,818.5 | 3,007.0 | 1.27× faster |
| amax | 1,024 elements | 1,026.8 | 805.5 | 1.27× faster |
| arctan | 1,024 elements | 3,438.5 | 2,688.5 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 4,200.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 9,800.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| rint | 1,024 elements | 421.5 | 326.5 | 1.29× faster |
| amin | 1,024 elements | 1,028.6 | 794.7 | 1.29× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,580.0 | 21,245.0 | 1.30× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 26,220.0 | 20,190.0 | 1.30× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,335.0 | 20,220.0 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: ravel | 1,024 elements | 113.4 | 86.6 | 1.31× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 800.0 | 1.31× faster |
| Output reuse: negative | 512 × 3, float64 | 525.0 | 400.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,490.0 | 20,180.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,500.0 | 20,150.0 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 710.0 | 1.32× faster |
| Array method: ravel | 3 elements | 114.8 | 86.6 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 2,300.0 | 1.33× faster |
| zeros | 1,024 elements | 211.6 | 159.3 | 1.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| right shift | 1,024 elements | 560.7 | 419.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,095.0 | 20,220.0 | 1.34× faster |
| trunc | 1,024 elements | 388.0 | 289.0 | 1.34× faster |
| Array method: reshape | 1,024 elements | 176.2 | 130.4 | 1.35× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,305.0 | 965.0 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 4,500.0 | 1.36× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 29,340.0 | 21,585.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,380.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,000.0 | 730.0 | 1.37× faster |
| isfinite | 1,024 elements | 351.0 | 255.5 | 1.37× faster |
| operator.right shift | 1,024 elements | 571.8 | 416.1 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| isinf | 1,024 elements | 357.0 | 259.5 | 1.38× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 7,850.0 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 9,000.0 | 1.38× faster |
| hypot | 1,024 elements | 4,223.9 | 3,062.0 | 1.38× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| arange | 1,024 elements | 621.7 | 447.8 | 1.39× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 222.8 | 160.3 | 1.39× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,400.0 | 8,900.0 | 1.39× faster |
| square | 1,024 elements | 396.5 | 284.5 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,500.0 | 2,500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| random.seed | seed value | 1,331.5 | 951.0 | 1.40× faster |
| logical xor | 1,024 elements | 852.0 | 608.4 | 1.40× faster |
| count nonzero | 1,024 elements | 512.0 | 365.5 | 1.40× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 870.0 | 1.40× faster |
| add | 1,024 elements | 434.3 | 309.4 | 1.40× faster |
| floor | 1,024 elements | 390.6 | 278.0 | 1.41× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,435.0 | 5,250.0 | 1.42× faster |
| subtract | 1,024 elements | 428.0 | 301.9 | 1.42× faster |
| log2 | 1,024 elements | 3,649.5 | 2,570.0 | 1.42× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,040.0 | 730.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,400.0 | 8,000.0 | 1.43× faster |
| negative | 1,024 elements | 377.3 | 264.7 | 1.43× faster |
| sin out | 512 elements | 2,240.0 | 1,570.0 | 1.43× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,457.5 | 1,020.9 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 910.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,865.0 | 20,205.0 | 1.43× faster |
| fromiter | 1,024 elements | 13,552.5 | 9,482.5 | 1.43× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,735.0 | 1,913.6 | 1.43× faster |
| ceil | 1,024 elements | 379.1 | 265.0 | 1.43× faster |
| isnan | 1,024 elements | 364.5 | 254.5 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,680.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| multiply | 1,024 elements | 438.6 | 305.1 | 1.44× faster |
| log | 1,024 elements | 3,653.5 | 2,539.0 | 1.44× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,970.0 | 3,450.0 | 1.44× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 215.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| abs | 1,024 elements | 391.0 | 270.1 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| Output reuse: invert | 512 × 3, int64 | 580.0 | 400.0 | 1.45× faster |
| zeros | 3 elements | 129.6 | 89.3 | 1.45× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,200.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,184.8 | 811.2 | 1.46× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 650.0 | 1.46× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 12,000.0 | 8,200.0 | 1.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,055.0 | 720.0 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,300.0 | 7,700.0 | 1.47× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 680.0 | 1.47× faster |
| argmax | 1,024 elements | 1,063.0 | 722.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| integer operator.negative | 1,024 elements, int64 | 375.0 | 254.4 | 1.47× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,220.0 | 4,205.0 | 1.48× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 540.0 | 1.48× faster |
| nvarray | 1,024 elements | 200.9 | 135.5 | 1.48× faster |
| arctan2 | 1,024 elements | 8,377.7 | 5,632.5 | 1.49× faster |
| empty | 1,024 elements | 149.2 | 100.3 | 1.49× faster |
| absolute | 1,024 elements | 382.4 | 256.2 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,340.0 | 1.50× faster |
| flip | 3 elements | 349.0 | 233.0 | 1.50× faster |
| Array method: reshape | 3 elements | 167.7 | 111.8 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 4,870.0 | 1.51× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,900.0 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,220.9 | 810.3 | 1.51× faster |
| Output reuse: cos | 512 × 3, float64 | 5,820.0 | 3,860.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,830.0 | 3,850.0 | 1.51× faster |
| nvarray | 3 elements | 129.8 | 85.7 | 1.51× faster |
| empty | 3 elements | 123.9 | 81.8 | 1.51× faster |
| integer negative | 1,024 elements, int64 | 411.1 | 271.3 | 1.52× faster |
| Output reuse: clip | 512 × 3, float64 | 1,940.0 | 1,280.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,840.0 | 3,845.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,670.0 | 2,415.0 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,350.0 | 2,200.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,050.0 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 420.0 | 1.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 510.0 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,610.7 | 1,052.0 | 1.53× faster |
| logical not | 1,024 elements | 673.6 | 439.8 | 1.53× faster |
| operator.divmod | 1,024 elements | 2,014.5 | 1,313.3 | 1.53× faster |
| float64 | scalar 3 | 123.5 | 80.5 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| atleast 1d | 3 elements | 213.5 | 139.0 | 1.54× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,175.0 | 4,670.0 | 1.54× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 800.0 | 520.0 | 1.54× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 3,610.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,550.0 | 2,300.0 | 1.54× faster |
| Output reuse: exp | 8 × 3, float64 | 355.0 | 230.0 | 1.54× faster |
| flip | 1,024 elements | 357.5 | 231.5 | 1.54× faster |
| integer divmod | 1,024 elements, int64 | 2,018.9 | 1,305.5 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 650.0 | 420.0 | 1.55× faster |
| integer remainder | 1,024 elements, int64 | 1,699.3 | 1,097.8 | 1.55× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 8,200.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,250.0 | 7,900.0 | 1.55× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 730.0 | 470.0 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 900.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| var | 1,024 elements | 5,560.5 | 3,571.5 | 1.56× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,300.0 | 7,900.0 | 1.56× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 2,950.0 | 1.56× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,140.0 | 730.0 | 1.56× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,390.0 | 1,530.0 | 1.56× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,250.0 | 800.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,200.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,200.0 | 7,800.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| divmod | 1,024 elements | 5,815.7 | 3,713.1 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| integer operator.less equal | 1,024 elements, int64 | 413.7 | 264.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 420.0 | 1.57× faster |
| squeeze | 1 × 3 | 246.0 | 156.5 | 1.57× faster |
| concatenate | 1,024 elements | 728.0 | 463.0 | 1.57× faster |
| Output reuse: sin | 512 × 3, float64 | 6,165.0 | 3,920.0 | 1.57× faster |
| indices | 32 × 32 | 2,375.5 | 1,509.5 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,050.0 | 1.57× faster |
| iterable | 1,024 elements | 111.0 | 70.5 | 1.57× faster |
| integer equal | 1,024 elements, int64 | 417.5 | 264.7 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 416.9 | 264.1 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| integer less equal | 1,024 elements, int64 | 416.6 | 263.6 | 1.58× faster |
| iterable | 3 elements | 111.5 | 70.5 | 1.58× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,661.6 | 1,050.5 | 1.58× faster |
| integer less | 1,024 elements, int64 | 414.6 | 262.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 3,000.0 | 1.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| arcsin | 1,024 elements | 4,062.5 | 2,558.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| atleast 1d | 1,024 elements | 215.5 | 135.5 | 1.59× faster |
| Array protocol: unpickle | 3 int64 elements | 2,512.6 | 1,577.9 | 1.59× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 6,200.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,155.0 | 4,460.0 | 1.60× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 380.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,100.0 | 1.61× faster |
| less equal | 1,024 elements | 405.1 | 252.0 | 1.61× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,600.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,350.0 | 6,400.0 | 1.62× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 445.0 | 1.62× faster |
| around.decimals | 1,024 elements | 2,296.0 | 1,419.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| greater | 1,024 elements | 406.1 | 250.6 | 1.62× faster |
| bitwise xor | 1,024 elements | 474.7 | 292.8 | 1.62× faster |
| remainder | 1,024 elements | 5,138.4 | 3,168.9 | 1.62× faster |
| Array method: astype | 1,024 elements | 453.0 | 279.3 | 1.62× faster |
| less | 1,024 elements | 408.4 | 251.8 | 1.62× faster |
| var | 3 elements | 4,856.5 | 2,991.0 | 1.62× faster |
| greater equal | 1,024 elements | 408.6 | 251.5 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| where(condition): 1d | 8 elements | 310.0 | 190.0 | 1.63× faster |
| Array method: all | 1,024 elements | 779.6 | 476.9 | 1.63× faster |
| round.decimals | 1,024 elements | 2,308.5 | 1,412.0 | 1.63× faster |
| random.uniform | 1,024 elements | 4,806.0 | 2,938.5 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,750.0 | 2,900.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,550.0 | 7,050.0 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| Output reuse: sqrt | 8 × 3, float64 | 295.0 | 180.0 | 1.64× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 250.0 | 1.64× faster |
| deg2rad | 3 elements | 225.0 | 137.1 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 700.0 | 1.64× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 700.0 | 1.64× faster |
| Output reuse: arctan | 8 × 3, float64 | 370.0 | 225.0 | 1.64× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 760.0 | 1.64× faster |
| integer greater | 1,024 elements, int64 | 415.2 | 252.2 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 416.8 | 252.7 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| floor divide | 1,024 elements | 5,130.5 | 3,107.2 | 1.65× faster |
| add | 3 elements | 242.8 | 147.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,100.0 | 6,700.0 | 1.66× faster |
| integer subtract | 1,024 elements, int64 | 476.2 | 287.3 | 1.66× faster |
| Array method: copy | 3 elements | 172.4 | 103.9 | 1.66× faster |
| Arguments: transpose axes | 8 × 3, float64 | 440.0 | 265.0 | 1.66× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 940.0 | 565.0 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,150.0 | 6,700.0 | 1.66× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,870.0 | 4,110.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,050.0 | 6,600.0 | 1.67× faster |
| log1p | 1,024 elements | 5,038.5 | 3,008.0 | 1.68× faster |
| mod | 1,024 elements | 4,862.8 | 2,898.4 | 1.68× faster |
| radians | 3 elements | 218.0 | 129.9 | 1.68× faster |
| Output reuse: divide | 512 × 3, float64 | 705.0 | 420.0 | 1.68× faster |
| Arguments: take clip | 512 × 3, float64 | 2,000.0 | 1,190.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| multiply | 3 elements | 242.8 | 144.3 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 2,050.0 | 1.68× faster |
| concatenate | 3 elements | 441.0 | 262.0 | 1.68× faster |
| subtract | 3 elements | 242.6 | 144.1 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 920.0 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| degrees | 3 elements | 216.7 | 128.4 | 1.69× faster |
| equal | 1,024 elements | 423.9 | 251.0 | 1.69× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,250.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,250.0 | 1.69× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 225.0 | 1.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 4,200.0 | 1.69× faster |
| take | 1,024 elements | 1,375.5 | 813.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| bitwise and | 1,024 elements | 469.7 | 277.5 | 1.69× faster |
| left shift | 1,024 elements | 546.7 | 322.9 | 1.69× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 490.0 | 1.69× faster |
| rad2deg | 3 elements | 217.0 | 128.1 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,300.0 | 1.70× faster |
| array | 3 elements | 234.0 | 138.0 | 1.70× faster |
| Array method: flatten | 1,024 elements | 325.4 | 191.8 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,950.0 | 5,850.0 | 1.70× faster |
| bitwise or | 1,024 elements | 472.6 | 277.8 | 1.70× faster |
| Arguments: transpose axes | 512 × 3, float64 | 460.0 | 270.0 | 1.70× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 750.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,050.0 | 1.71× faster |
| integer operator.add | 1,024 elements, int64 | 484.6 | 283.8 | 1.71× faster |
| integer abs | 1,024 elements, int64 | 460.8 | 269.7 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 431.6 | 252.6 | 1.71× faster |
| Output reuse: concatenate | 8 × 3, float64 | 565.0 | 330.0 | 1.71× faster |
| prod | 1,024 elements | 2,220.0 | 1,295.5 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,123.3 | 2,401.4 | 1.72× faster |
| invert | 1,024 elements | 466.9 | 271.8 | 1.72× faster |
| integer operator.greater | 1,024 elements, int64 | 435.1 | 253.1 | 1.72× faster |
| remainder | 3 elements | 256.4 | 149.1 | 1.72× faster |
| integer operator.invert | 1,024 elements, int64 | 453.5 | 263.6 | 1.72× faster |
| Output reuse: sign | 8 × 3, float64 | 309.9 | 180.0 | 1.72× faster |
| power | 3 elements | 257.1 | 149.3 | 1.72× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,800.0 | 1.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,490.0 | 8,990.0 | 1.72× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 4,250.0 | 1.72× faster |
| pow | 3 elements | 257.7 | 149.4 | 1.72× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| vecdot | 1,024 elements | 848.0 | 490.5 | 1.73× faster |
| integer operator.equal | 1,024 elements, int64 | 439.0 | 253.6 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 505.1 | 291.7 | 1.73× faster |
| operator.left shift | 1,024 elements | 527.6 | 304.2 | 1.73× faster |
| integer multiply | 1,024 elements, int64 | 614.4 | 353.8 | 1.74× faster |
| Array method: flatten | 3 elements | 176.7 | 101.5 | 1.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,550.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,100.0 | 2,350.0 | 1.74× faster |
| bitwise invert | 1,024 elements | 453.3 | 259.5 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 240.0 | 1.75× faster |
| copysign | 3 elements | 258.5 | 147.5 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 205.0 | 1.76× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,350.0 | 1,900.0 | 1.76× faster |
| not equal | 1,024 elements | 441.3 | 250.1 | 1.76× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,700.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| mod | 3 elements | 250.7 | 142.0 | 1.77× faster |
| integer absolute | 1,024 elements, int64 | 452.9 | 256.5 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 495.3 | 280.4 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,150.0 | 650.0 | 1.77× faster |
| integer add | 1,024 elements, int64 | 503.5 | 284.2 | 1.77× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,806.0 | 11,173.5 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| Output reuse: expm1 | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| Array method: copy | 1,024 elements | 340.8 | 191.8 | 1.78× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 450.0 | 1.78× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,900.0 | 1.78× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,030.0 | 1,140.0 | 1.78× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,500.0 | 16,000.0 | 1.78× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 3,800.0 | 1.78× faster |
| frombuffer.writable | 1,024 elements | 195.5 | 109.5 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 950.0 | 1.79× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 285.0 | 1.79× faster |
| fromiter | 3 elements | 430.5 | 240.5 | 1.79× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.5 | 149.2 | 1.79× faster |
| bincount | 3 elements | 257.5 | 143.5 | 1.79× faster |
| fabs | 3 elements | 236.0 | 131.5 | 1.79× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,840.0 | 3,250.0 | 1.80× faster |
| logical or | 1,024 elements | 745.7 | 414.7 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 4,000.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,400.0 | 3,000.0 | 1.80× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 500.0 | 1.80× faster |
| split | 1,024 elements | 4,914.5 | 2,723.5 | 1.80× faster |
| sin out | 8 elements | 325.0 | 180.0 | 1.81× faster |
| bitwise not | 1,024 elements | 466.6 | 258.2 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 265.0 | 1.81× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,450.0 | 3,000.0 | 1.82× faster |
| integer not equal | 1,024 elements, int64 | 456.2 | 251.0 | 1.82× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 550.0 | 1.82× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,550.0 | 1,400.0 | 1.82× faster |
| logical or | 3 elements | 244.8 | 134.3 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| fmax | 3 elements | 266.5 | 146.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,300.0 | 2,900.0 | 1.83× faster |
| integer operator.multiply | 1,024 elements, int64 | 666.7 | 364.6 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| argmin | 1,024 elements | 1,057.5 | 575.0 | 1.84× faster |
| integer operator.subtract | 1,024 elements, int64 | 501.0 | 272.3 | 1.84× faster |
| integer divmod | 3 elements, int64 | 533.4 | 289.8 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| trunc | 3 elements | 242.5 | 131.5 | 1.84× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,900.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 2,000.0 | 1.85× faster |
| signbit | 1,024 elements | 334.0 | 180.5 | 1.85× faster |
| 2D vector addition | pre-existing rows | 264.5 | 142.9 | 1.85× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| integer operator.not equal | 1,024 elements, int64 | 471.5 | 254.2 | 1.85× faster |
| integer minimum | 1,024 elements, int64 | 435.6 | 234.7 | 1.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,693.5 | 10,607.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| operator.xor | 1,024 elements | 514.3 | 276.7 | 1.86× faster |
| 3D vector addition | pre-existing rows | 265.8 | 143.0 | 1.86× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,850.0 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 6,550.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 220.0 | 1.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,250.0 | 3,350.0 | 1.87× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 450.0 | 1.87× faster |
| 2D vector component-wise multiplication | pre-existing rows | 268.7 | 143.8 | 1.87× faster |
| square | 3 elements | 239.0 | 127.5 | 1.87× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,750.0 | 2,000.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| expm1 | 1,024 elements | 3,874.5 | 2,065.0 | 1.88× faster |
| fmin | 3 elements | 278.0 | 148.0 | 1.88× faster |
| integer maximum | 1,024 elements, int64 | 441.1 | 234.8 | 1.88× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,055.0 | 15,970.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 6,900.0 | 1.88× faster |
| array split | 1,024 elements | 4,650.5 | 2,466.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,650.0 | 6,700.0 | 1.89× faster |
| integer operator.absolute | 1,024 elements, int64 | 479.3 | 253.8 | 1.89× faster |
| Output reuse: take | 8 × 3, float64 | 1,115.0 | 590.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,700.0 | 6,700.0 | 1.90× faster |
| interp.periodic | 1,024 elements | 25,977.0 | 13,697.0 | 1.90× faster |
| frombuffer.writable | 3 elements | 202.0 | 106.5 | 1.90× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,500.0 | 1.90× faster |
| floor divide | 3 elements | 251.0 | 132.0 | 1.90× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,895.0 | 4,140.0 | 1.91× faster |
| log10 | 1,024 elements | 5,285.5 | 2,771.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: greater | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| logical xor | 3 elements | 243.4 | 127.2 | 1.91× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,150.0 | 600.0 | 1.92× faster |
| log | 3 elements | 236.0 | 123.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: less equal | 512 × 3, float64 | 635.0 | 330.0 | 1.92× faster |
| atleast 2d | 3 elements | 411.0 | 213.5 | 1.93× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,600.0 | 5,500.0 | 1.93× faster |
| expm1 | 3 elements | 241.0 | 125.0 | 1.93× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,150.0 | 6,300.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| integer true divide | 1,024 elements, int64 | 1,195.8 | 618.0 | 1.93× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,200.0 | 6,300.0 | 1.94× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| divide | 3 elements | 236.9 | 122.2 | 1.94× faster |
| Output reuse: less | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,200.0 | 618.4 | 1.94× faster |
| 3D vector subtraction | pre-existing rows | 280.2 | 144.2 | 1.94× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D vector subtraction | pre-existing rows | 281.2 | 144.2 | 1.95× faster |
| true divide | 3 elements | 236.8 | 121.3 | 1.95× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 210.0 | 1.95× faster |
| rint | 3 elements | 237.5 | 121.5 | 1.95× faster |
| log2 | 3 elements | 239.5 | 122.5 | 1.96× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 940.0 | 480.0 | 1.96× faster |
| arctan | 3 elements | 239.0 | 122.0 | 1.96× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,000.0 | 1.96× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 260.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 530.0 | 270.0 | 1.96× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 580.0 | 1.97× faster |
| exp | 3 elements | 243.0 | 123.5 | 1.97× faster |
| operator.divmod | 3 elements | 559.9 | 284.0 | 1.97× faster |
| integer power | 1,024 elements, int64 | 1,500.5 | 760.6 | 1.97× faster |
| unique: return counts | 512 elements | 7,900.0 | 4,000.0 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,500.7 | 759.6 | 1.98× faster |
| arcsin | 3 elements | 241.5 | 122.0 | 1.98× faster |
| log10 | 3 elements | 244.5 | 123.0 | 1.99× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,950.0 | 6,000.0 | 1.99× faster |
| diagonal | 1 × 3 | 504.5 | 253.0 | 1.99× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,400.0 | 5,700.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 5,600.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 5,000.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 310.0 | 2.00× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| Array method: astype | 3 elements | 219.3 | 109.4 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,460.0 | 15,180.0 | 2.01× faster |
| ndim | 1,024 elements | 172.5 | 85.5 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,194.8 | 591.5 | 2.02× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,243.0 | 614.6 | 2.02× faster |
| ndim | 3 elements | 172.0 | 85.0 | 2.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,685.0 | 15,150.0 | 2.03× faster |
| signbit | 3 elements | 236.5 | 116.5 | 2.03× faster |
| diagonal | 32 × 32 | 509.0 | 250.5 | 2.03× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 290.0 | 2.03× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| left shift | 3 elements | 241.7 | 118.6 | 2.04× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,550.0 | 1,250.0 | 2.04× faster |
| copy | 1,024 elements | 471.5 | 231.0 | 2.04× faster |
| arange | 3 elements | 273.0 | 133.7 | 2.04× faster |
| Output reuse: sinh | 8 × 3, float64 | 450.0 | 220.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| logical and | 3 elements | 245.0 | 119.2 | 2.06× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,800.0 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 242.0 | 117.6 | 2.06× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 372.0 | 180.5 | 2.06× faster |
| integer pow | 1,024 elements, int64 | 1,570.7 | 758.8 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,600.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: take wrap | 8 × 3, float64 | 870.0 | 420.0 | 2.07× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,080.0 | 520.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| integer floor divide | 3 elements, int64 | 239.2 | 115.1 | 2.08× faster |
| minimum | 3 elements | 243.7 | 117.2 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,105.0 | 2.08× faster |
| fmin.different | 3 elements | 238.5 | 114.5 | 2.08× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,200.0 | 2.08× faster |
| normalize | 1,024 elements | 1,854.1 | 889.8 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,800.0 | 2,300.0 | 2.09× faster |
| sinh | 3 elements | 251.5 | 120.5 | 2.09× faster |
| empty like | 3 elements | 239.0 | 114.5 | 2.09× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,100.0 | 2.09× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,100.0 | 2.09× faster |
| arcsinh | 3 elements | 254.5 | 121.0 | 2.10× faster |
| isnan | 3 elements | 244.0 | 116.0 | 2.10× faster |
| isinf | 3 elements | 242.0 | 115.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| integer not equal | 3 elements, int64 | 253.5 | 120.3 | 2.11× faster |
| integer less equal | 3 elements, int64 | 241.4 | 114.5 | 2.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,940.0 | 920.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,400.0 | 3,500.0 | 2.11× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 6,000.0 | 2.12× faster |
| copy | 3 elements | 297.5 | 140.5 | 2.12× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,230.0 | 580.0 | 2.12× faster |
| isfinite | 3 elements | 246.0 | 116.0 | 2.12× faster |
| integer remainder | 3 elements, int64 | 243.6 | 114.7 | 2.12× faster |
| maximum | 3 elements | 244.5 | 115.1 | 2.12× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,975.0 | 3,750.0 | 2.13× faster |
| not equal | 3 elements | 246.5 | 115.9 | 2.13× faster |
| integer less | 3 elements, int64 | 243.2 | 114.2 | 2.13× faster |
| integer pow | 3 elements, int64 | 245.7 | 115.3 | 2.13× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 220.0 | 2.14× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 6,200.0 | 2,900.0 | 2.14× faster |
| integer power | 3 elements, int64 | 238.9 | 111.7 | 2.14× faster |
| less equal | 3 elements | 247.5 | 115.7 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| integer equal | 3 elements, int64 | 255.7 | 119.3 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,450.0 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,000.0 | 2.15× faster |
| greater equal | 3 elements | 248.2 | 115.3 | 2.15× faster |
| ceil | 3 elements | 217.0 | 100.6 | 2.16× faster |
| sin | 3 elements | 231.4 | 107.2 | 2.16× faster |
| where | 1,024 elements | 1,059.1 | 490.2 | 2.16× faster |
| bitwise xor | 3 elements | 253.2 | 117.1 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,150.0 | 7,000.0 | 2.16× faster |
| bitwise and | 3 elements | 242.2 | 111.9 | 2.16× faster |
| hypot | 3 elements | 243.6 | 112.5 | 2.17× faster |
| floor | 3 elements | 232.9 | 107.5 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| cos | 3 elements | 219.9 | 101.2 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,650.0 | 7,200.0 | 2.17× faster |
| bitwise not | 3 elements | 215.2 | 98.9 | 2.18× faster |
| greater | 3 elements | 248.5 | 114.2 | 2.18× faster |
| size | 1,024 elements | 197.0 | 90.5 | 2.18× faster |
| integer positive | 3 elements, int64 | 214.8 | 98.5 | 2.18× faster |
| integer add | 3 elements, int64 | 243.2 | 111.5 | 2.18× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,800.0 | 2,200.0 | 2.18× faster |
| arctan2 | 3 elements | 266.3 | 122.0 | 2.18× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,150.0 | 1,900.0 | 2.18× faster |
| right shift | 3 elements | 242.2 | 110.8 | 2.19× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 5,900.0 | 2.19× faster |
| column stack | 1,024 elements | 1,732.0 | 792.0 | 2.19× faster |
| isscalar | 1,024 elements | 531.5 | 243.0 | 2.19× faster |
| size | 3 elements | 198.0 | 90.5 | 2.19× faster |
| frombuffer | 1,024 elements | 235.5 | 107.5 | 2.19× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,490.0 | 680.0 | 2.19× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,300.0 | 2.19× faster |
| integer mod | 3 elements, int64 | 240.9 | 109.8 | 2.19× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,650.0 | 2.19× faster |
| integer minimum | 3 elements, int64 | 241.5 | 110.0 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,600.0 | 7,100.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| less | 3 elements | 261.9 | 119.0 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 264.8 | 120.2 | 2.20× faster |
| isscalar | 3 elements | 529.5 | 239.5 | 2.21× faster |
| Array protocol: pickle | 3 int64 elements | 4,004.4 | 1,808.9 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,650.0 | 2,100.0 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,400.0 | 5,600.0 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 274.5 | 123.7 | 2.22× faster |
| equal | 3 elements | 260.7 | 117.1 | 2.23× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,750.0 | 2.23× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,750.0 | 2.23× faster |
| Output reuse: vecdot | 8 × 3, float64 | 670.0 | 300.0 | 2.23× faster |
| integer greater | 3 elements, int64 | 253.3 | 113.3 | 2.24× faster |
| arccos | 3 elements | 224.1 | 100.2 | 2.24× faster |
| bitwise or | 3 elements | 251.4 | 112.3 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,350.0 | 600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise and | 3 elements | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| tan | 3 elements | 230.0 | 102.0 | 2.25× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,150.0 | 2.26× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,150.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer abs | 3 elements, int64 | 220.0 | 97.2 | 2.26× faster |
| sign | 3 elements | 231.4 | 102.2 | 2.26× faster |
| logical not | 3 elements | 218.6 | 96.4 | 2.27× faster |
| split | 3 elements | 4,388.0 | 1,935.0 | 2.27× faster |
| Output reuse: stack | 512 × 3, float64 | 4,730.0 | 2,085.0 | 2.27× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 550.0 | 2.27× faster |
| integer maximum | 3 elements, int64 | 239.9 | 105.5 | 2.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 268.6 | 118.1 | 2.27× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 5,100.0 | 2.27× faster |
| copysign | 1,024 elements | 703.0 | 309.0 | 2.28× faster |
| invert | 3 elements | 213.8 | 93.9 | 2.28× faster |
| 3D vector component-wise division | pre-existing rows | 271.9 | 119.1 | 2.28× faster |
| operator.xor | 3 elements | 264.4 | 115.8 | 2.28× faster |
| integer negative | 3 elements, int64 | 215.3 | 94.2 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,100.0 | 2.29× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| Output reuse: take | 512 × 3, float64 | 2,150.0 | 940.0 | 2.29× faster |
| integer multiply | 3 elements, int64 | 249.6 | 108.8 | 2.29× faster |
| sqrt | 3 elements | 211.1 | 91.9 | 2.30× faster |
| operator.floordiv | 3 elements | 268.1 | 116.7 | 2.30× faster |
| integer operator.multiply | 3 elements, int64 | 263.0 | 114.2 | 2.30× faster |
| integer positive | 1,024 elements, int64 | 454.4 | 196.8 | 2.31× faster |
| integer operator.less | 3 elements, int64 | 265.3 | 114.8 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,920.0 | 830.0 | 2.31× faster |
| frombuffer | 3 elements | 246.5 | 106.5 | 2.31× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer operator.greater | 3 elements, int64 | 265.8 | 114.5 | 2.32× faster |
| integer operator.power | 3 elements, int64 | 262.1 | 112.9 | 2.32× faster |
| integer operator.greater equal | 3 elements, int64 | 265.8 | 114.3 | 2.33× faster |
| integer operator.not equal | 3 elements, int64 | 266.3 | 114.5 | 2.33× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 5,200.0 | 2.33× faster |
| bitwise invert | 3 elements | 218.6 | 93.8 | 2.33× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| Output reuse: copysign | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.2 | 114.3 | 2.34× faster |
| integer operator.less equal | 3 elements, int64 | 267.6 | 114.3 | 2.34× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,640.0 | 700.0 | 2.34× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,125.0 | 480.0 | 2.34× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,150.0 | 2.35× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| positive | 3 elements | 231.1 | 97.9 | 2.36× faster |
| Output reuse: hypot | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| empty like | 1,024 elements | 264.0 | 111.5 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| squeeze | 1 × 16 × 64 | 253.5 | 107.0 | 2.37× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 185.0 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| Output reuse: multiply | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| integer absolute | 3 elements, int64 | 228.8 | 95.3 | 2.40× faster |
| result type | 3 elements | 173.2 | 71.9 | 2.41× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 830.0 | 2.41× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 195.0 | 2.41× faster |
| integer subtract | 3 elements, int64 | 256.8 | 106.5 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 4,100.0 | 1,700.0 | 2.41× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 170.0 | 2.41× faster |
| integer operator.remainder | 3 elements, int64 | 260.0 | 107.7 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| log1p | 3 elements | 298.5 | 123.5 | 2.42× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 391.6 | 161.7 | 2.42× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 330.0 | 2.42× faster |
| operator.left shift | 3 elements | 269.0 | 110.9 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 4,200.0 | 2.43× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,260.0 | 930.0 | 2.43× faster |
| 3D vector absolute value | pre-existing rows | 215.8 | 88.7 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,150.0 | 2.43× faster |
| operator.right shift | 3 elements | 266.7 | 109.4 | 2.44× faster |
| integer operator.positive | 3 elements, int64 | 231.7 | 95.0 | 2.44× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,405.0 | 980.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| array split | 3 elements | 4,807.0 | 1,952.0 | 2.46× faster |
| negative | 3 elements | 218.4 | 88.6 | 2.47× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 300.0 | 2.47× faster |
| 2D vector absolute value | pre-existing rows | 217.9 | 88.3 | 2.47× faster |
| arcsinh | 1,024 elements | 7,236.0 | 2,930.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,730.0 | 700.0 | 2.47× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 5,000.0 | 2.48× faster |
| 2D vector unary plus | pre-existing rows | 240.0 | 96.2 | 2.49× faster |
| result type | 1,024 elements | 170.7 | 68.4 | 2.50× faster |
| integer operator.add | 3 elements, int64 | 265.8 | 106.4 | 2.50× faster |
| abs | 3 elements | 219.9 | 88.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,500.0 | 600.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,100.0 | 2.51× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 175.0 | 2.51× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 420.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,850.0 | 3,900.0 | 2.53× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,930.0 | 1,160.0 | 2.53× faster |
| integer operator.subtract | 3 elements, int64 | 282.2 | 111.6 | 2.53× faster |
| searchsorted | 1,024 elements | 9,444.0 | 3,731.0 | 2.53× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 750.0 | 2.53× faster |
| vstack | 1,024 elements | 1,696.5 | 668.0 | 2.54× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 5,000.0 | 2.54× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,560.0 | 1,400.0 | 2.54× faster |
| absolute | 3 elements | 225.2 | 88.5 | 2.54× faster |
| Array method: prod | 3 elements | 453.0 | 178.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| integer operator.invert | 3 elements, int64 | 231.2 | 90.7 | 2.55× faster |
| Array method: min | 3 elements | 379.8 | 148.7 | 2.55× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| integer operator.negative | 3 elements, int64 | 232.0 | 90.7 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,100.0 | 1,600.0 | 2.56× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 5,500.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 3,900.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| repeat | 1,024 elements | 1,910.5 | 745.0 | 2.56× faster |
| unravel index | 3 elements | 536.0 | 208.5 | 2.57× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,800.0 | 700.0 | 2.57× faster |
| integer operator.positive | 1,024 elements, int64 | 477.2 | 185.5 | 2.57× faster |
| column stack | 3 elements | 1,144.0 | 444.5 | 2.57× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 5,550.0 | 2.58× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,100.0 | 2.59× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,300.0 | 500.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 500.0 | 2.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 480.0 | 2.60× faster |
| 2D vector negation | pre-existing rows | 237.8 | 91.3 | 2.60× faster |
| round.decimals | 3 elements | 1,729.5 | 664.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,946.0 | 747.0 | 2.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 4,100.0 | 2.61× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,350.0 | 900.0 | 2.61× faster |
| where(condition): 2d | 512 × 2 | 4,100.0 | 1,570.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,250.0 | 2.61× faster |
| integer operator.absolute | 3 elements, int64 | 236.7 | 90.4 | 2.62× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,750.0 | 665.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,850.0 | 700.0 | 2.64× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,850.0 | 700.0 | 2.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 700.0 | 2.64× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,850.0 | 700.0 | 2.64× faster |
| Output reuse: equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| ones | 1,024 elements | 770.9 | 290.2 | 2.66× faster |
| around.decimals | 3 elements | 1,656.0 | 623.0 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,360.0 | 2.67× faster |
| full | 1,024 elements | 707.5 | 264.5 | 2.67× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,100.0 | 2.68× faster |
| Array method: max | 3 elements | 379.0 | 141.3 | 2.68× faster |
| sin | 1,024 elements | 3,941.0 | 1,469.2 | 2.68× faster |
| Arguments: unique equal nan | 512 elements | 7,350.0 | 2,740.0 | 2.68× faster |
| bool | scalar 3 | 192.5 | 71.5 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 720.0 | 2.69× faster |
| bool | scalar 1,024 | 193.0 | 71.5 | 2.70× faster |
| Arguments: index range | 512 × 3, float64 | 17,060.0 | 6,320.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| array equiv | 1,024 elements | 1,286.5 | 475.5 | 2.71× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 850.0 | 2.71× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 4,600.0 | 2.72× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,105.0 | 405.0 | 2.73× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 750.0 | 2.73× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,800.0 | 3,950.0 | 2.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 950.0 | 2.74× faster |
| array equal | 1,024 elements | 1,086.0 | 396.5 | 2.74× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 3,900.0 | 2.74× faster |
| shape | 3 elements | 191.0 | 69.5 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| diag | 32 elements | 969.5 | 352.5 | 2.75× faster |
| reshape | 1,024 elements | 507.5 | 184.5 | 2.75× faster |
| atleast 2d | 1,024 elements | 564.0 | 205.0 | 2.75× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,115.0 | 405.0 | 2.75× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,050.0 | 2,920.0 | 2.76× faster |
| shape | 1,024 elements | 192.0 | 69.5 | 2.76× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 3,800.0 | 2.76× faster |
| squared distance | 1,024 elements | 1,262.2 | 456.5 | 2.76× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,605.0 | 580.0 | 2.77× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 650.0 | 2.77× faster |
| sinh | 1,024 elements | 6,625.0 | 2,392.0 | 2.77× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 660.0 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,900.0 | 4,650.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 550.0 | 2.78× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 820.0 | 2.79× faster |
| 3D vector unary plus | pre-existing rows | 254.3 | 91.0 | 2.79× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,300.0 | 4,400.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| vstack | 3 elements | 1,251.5 | 446.5 | 2.80× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,840.0 | 655.0 | 2.81× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,165.0 | 770.0 | 2.81× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,660.0 | 590.0 | 2.81× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 5,200.0 | 2.83× faster |
| clip | 1,024 elements | 1,632.7 | 577.2 | 2.83× faster |
| outer | 1,024 elements | 6,429.0 | 2,271.0 | 2.83× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| nonzero | 1,024 elements | 2,289.5 | 805.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 420.0 | 2.86× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 300.0 | 2.87× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,410.0 | 840.0 | 2.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,650.0 | 4,400.0 | 2.88× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,180.0 | 410.0 | 2.88× faster |
| isneginf | 1,024 elements | 1,114.5 | 387.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,350.0 | 2,200.0 | 2.89× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 297.0 | 102.5 | 2.90× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| full like | 1,024 elements | 853.0 | 294.0 | 2.90× faster |
| Array method: any | 3 elements | 767.5 | 264.5 | 2.90× faster |
| Output reuse: sum | 512 × 3, float64 | 4,950.0 | 1,705.0 | 2.90× faster |
| count nonzero | 3 elements | 221.0 | 76.0 | 2.91× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,760.0 | 3,350.0 | 2.91× faster |
| 3D vector negation | pre-existing rows | 253.1 | 86.8 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,850.0 | 4,400.0 | 2.92× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 3,800.0 | 2.92× faster |
| all | 1,024 elements | 1,303.5 | 446.2 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 5,200.0 | 2.92× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 4,000.0 | 2.92× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,160.0 | 1,420.0 | 2.93× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,600.0 | 2.94× faster |
| diag | 3 elements | 751.0 | 255.5 | 2.94× faster |
| Arguments: interp period | 512 elements | 9,525.0 | 3,240.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 2,100.0 | 2.95× faster |
| nanmax | 1,024 elements, finite/NaN | 1,816.5 | 614.0 | 2.96× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 270.0 | 2.96× faster |
| transpose | 16 × 64 | 321.5 | 108.5 | 2.96× faster |
| eye | 32 × 32 | 989.5 | 332.5 | 2.98× faster |
| nanmin | 1,024 elements, finite/NaN | 1,827.5 | 610.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| tan | 1,024 elements | 4,379.6 | 1,459.1 | 3.00× faster |
| intp | scalar 1,024 | 213.5 | 71.0 | 3.01× faster |
| Arguments: std correction | 512 × 3, float64 | 14,790.0 | 4,905.0 | 3.02× faster |
| fliplr | 3 elements | 289.5 | 96.0 | 3.02× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 550.0 | 3.02× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,930.0 | 4,945.0 | 3.02× faster |
| int64 | scalar 1,024 | 215.0 | 71.0 | 3.03× faster |
| transpose | 1 × 3 | 326.0 | 107.5 | 3.03× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,100.0 | 690.0 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| random.rand | 3 elements | 389.0 | 127.5 | 3.05× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 900.0 | 3.06× faster |
| array equiv | 3 elements | 1,065.5 | 347.5 | 3.07× faster |
| random.randint | 1,024 elements | 8,980.5 | 2,922.5 | 3.07× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 270.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 5,200.0 | 3.08× faster |
| Array protocol: iter | 1,024 int64 elements | 22,598.0 | 7,343.5 | 3.08× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 730.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| Array method: sum | 1,024 elements | 517.4 | 167.8 | 3.08× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| intp | scalar 3 | 219.5 | 71.0 | 3.09× faster |
| stack | 1,024 elements | 1,775.7 | 573.9 | 3.09× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,000.0 | 4,200.0 | 3.10× faster |
| flatnonzero | 1,024 elements | 2,696.5 | 871.0 | 3.10× faster |
| round | 1,024 elements | 825.2 | 265.6 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,500.0 | 3.12× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,050.0 | 3.12× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 4,100.0 | 3.12× faster |
| eye | 2 × 2 | 749.5 | 240.0 | 3.12× faster |
| sort | 3 elements, non-monotonic | 595.0 | 190.5 | 3.12× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,470.0 | 470.0 | 3.13× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| linspace: dtype=float64 | 512 samples | 3,285.0 | 1,045.0 | 3.14× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,150.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| divmod | 3 elements | 578.3 | 182.4 | 3.17× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,350.0 | 2,000.0 | 3.17× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,628.0 | 7,126.4 | 3.18× faster |
| int64 | scalar 3 | 225.5 | 71.0 | 3.18× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| diff | 1,024 elements | 1,637.0 | 513.5 | 3.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,300.0 | 5,100.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,700.0 | 2,400.0 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,150.0 | 3.21× faster |
| Output reuse: std | 512 × 3, float64 | 15,540.0 | 4,840.0 | 3.21× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,930.0 | 600.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,135.0 | 4,700.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,150.0 | 4,700.0 | 3.22× faster |
| around | 1,024 elements | 961.0 | 298.0 | 3.22× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,850.0 | 4,900.0 | 3.23× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 1,050.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.0 | 580.0 | 3.24× faster |
| reshape | 3 elements | 549.5 | 169.5 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 17,708.0 | 5,454.9 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| trace | 32 × 32 | 758.5 | 232.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,550.0 | 2,000.0 | 3.27× faster |
| array equal | 3 elements | 847.0 | 258.5 | 3.28× faster |
| Output reuse: clip | 8 × 3, float64 | 1,480.0 | 450.0 | 3.29× faster |
| positive | 1,024 elements | 643.6 | 195.4 | 3.29× faster |
| Array protocol: iter | 3 int64 elements | 459.4 | 139.3 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 595.0 | 180.0 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| matmul | 1,024 elements | 883.8 | 266.7 | 3.31× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,299.5 | 2,200.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| linspace: dtype=int64 | 512 samples | 3,950.0 | 1,180.0 | 3.35× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,000.0 | 3.35× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,150.0 | 3.37× faster |
| trace | 1 × 3 | 745.0 | 220.5 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| cumprod | 1,024 elements | 4,644.6 | 1,370.8 | 3.39× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 720.0 | 3.39× faster |
| matmul | 3 elements | 446.8 | 131.8 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,100.0 | 3.43× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,230.0 | 650.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 630.0 | 3.44× faster |
| Array method: sum | 3 elements | 377.9 | 109.7 | 3.44× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 514.5 | 149.1 | 3.45× faster |
| cos | 1,024 elements | 4,445.0 | 1,286.1 | 3.46× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,950.0 | 2,000.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,100.0 | 3.50× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,300.0 | 1,800.0 | 3.50× faster |
| fliplr | 1,024 elements | 288.5 | 82.0 | 3.52× faster |
| flatnonzero | 3 elements | 761.0 | 216.0 | 3.52× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 508.4 | 144.1 | 3.53× faster |
| Array method: any | 1,024 elements | 916.0 | 259.5 | 3.53× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 498.7 | 141.0 | 3.54× faster |
| 2D vector addition | indexed row, tuple as left operand | 509.3 | 143.8 | 3.54× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,055.0 | 580.0 | 3.54× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| nonzero | 3 elements | 546.0 | 154.0 | 3.55× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 290.0 | 3.55× faster |
| operator.matmul | 1,024 elements | 863.5 | 243.0 | 3.55× faster |
| 3D vector addition | indexed row, tuple as left operand | 521.1 | 146.6 | 3.55× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,275.0 | 640.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,800.0 | 3.56× faster |
| arccos | 1,024 elements | 4,371.9 | 1,229.1 | 3.56× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,400.0 | 950.0 | 3.58× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| Arguments: index range | 8 × 3, float64 | 1,505.0 | 420.0 | 3.58× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.0 | 139.5 | 3.58× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 506.3 | 141.1 | 3.59× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,950.0 | 1,100.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 500.0 | 3.60× faster |
| frombuffer.offset | 3 elements | 432.0 | 120.0 | 3.60× faster |
| frombuffer.offset | 1,024 elements | 433.0 | 119.5 | 3.62× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 800.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| Output reuse: mean | 512 × 3, float64 | 6,220.0 | 1,710.0 | 3.64× faster |
| 2D vector addition | indexed row, tuple as right operand | 529.7 | 145.6 | 3.64× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,820.0 | 500.0 | 3.64× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,550.0 | 700.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 501.2 | 137.5 | 3.65× faster |
| moveaxis | 16 × 64 | 2,036.0 | 557.5 | 3.65× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 520.0 | 141.9 | 3.66× faster |
| broadcast arrays | 3 elements | 918.0 | 250.5 | 3.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,850.0 | 1,050.0 | 3.67× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,200.0 | 600.0 | 3.67× faster |
| moveaxis | 1 × 3 | 2,047.0 | 557.5 | 3.67× faster |
| stack | 3 elements | 1,321.7 | 359.0 | 3.68× faster |
| broadcast arrays | 1,024 elements | 928.5 | 252.0 | 3.68× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,065.0 | 560.0 | 3.69× faster |
| ones like | 1,024 elements | 1,022.0 | 277.0 | 3.69× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 4,980.0 | 1,345.0 | 3.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| distance | 1,024 elements | 1,826.9 | 491.7 | 3.72× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 505.7 | 136.1 | 3.72× faster |
| vecdot | 3 elements | 418.0 | 112.0 | 3.73× faster |
| ix  | 1,024 elements | 1,640.8 | 437.1 | 3.75× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 290.0 | 3.76× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 210.0 | 3.76× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,830.0 | 750.0 | 3.77× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 3,030.0 | 800.0 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 522.0 | 137.7 | 3.79× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,080.0 | 1,340.0 | 3.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 553.6 | 146.0 | 3.79× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,885.0 | 760.0 | 3.80× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 530.5 | 139.7 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| linspace: dtype=bool | 512 samples | 3,580.0 | 940.0 | 3.81× faster |
| ravel multi index | 3 elements | 648.5 | 170.0 | 3.81× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 840.0 | 220.0 | 3.82× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 426.2 | 111.5 | 3.82× faster |
| isposinf | 1,024 elements | 1,399.0 | 365.5 | 3.83× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,800.0 | 470.0 | 3.83× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 440.0 | 3.84× faster |
| broadcast shapes | 3 elements | 875.0 | 226.5 | 3.86× faster |
| meshgrid | two 32-element vectors | 7,925.0 | 2,049.0 | 3.87× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 890.0 | 230.0 | 3.87× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.4 | 136.9 | 3.87× faster |
| dot | 1,024 elements | 791.7 | 204.0 | 3.88× faster |
| linspace: retstep=True | 512 samples | 3,075.0 | 790.0 | 3.89× faster |
| inner | 1,024 elements | 943.5 | 242.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,950.0 | 500.0 | 3.90× faster |
| identity | 32 × 32 | 1,392.5 | 357.0 | 3.90× faster |
| broadcast shapes | 1,024 elements | 888.5 | 227.5 | 3.91× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 230.0 | 3.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 540.0 | 3.94× faster |
| Output reuse: amax | 512 × 3, float64 | 8,920.0 | 2,265.0 | 3.94× faster |
| ix  | 3 elements | 1,658.2 | 420.9 | 3.94× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 540.0 | 136.8 | 3.95× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 230.0 | 3.96× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,935.0 | 1,490.0 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 450.3 | 112.9 | 3.99× faster |
| radians | 1,024 elements | 1,248.0 | 312.6 | 3.99× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,800.0 | 1,200.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| squared length | 1,024 elements | 863.8 | 214.6 | 4.03× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,960.0 | 1,230.0 | 4.03× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,980.0 | 1,230.0 | 4.05× faster |
| 2D vector addition | existing row, tuple as left operand | 428.9 | 105.9 | 4.05× faster |
| deg2rad | 1,024 elements | 1,192.3 | 293.8 | 4.06× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,500.0 | 1,600.0 | 4.06× faster |
| hstack | 1,024 elements | 1,392.3 | 342.5 | 4.07× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 452.9 | 111.2 | 4.07× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 433.3 | 106.2 | 4.08× faster |
| integer operator.matmul | 3 elements, int64 | 478.8 | 117.3 | 4.08× faster |
| rollaxis | 1 × 3 | 508.5 | 124.5 | 4.08× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,820.0 | 690.0 | 4.09× faster |
| 2D vector addition | existing row, tuple as right operand | 426.4 | 104.3 | 4.09× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 440.9 | 107.6 | 4.10× faster |
| diff | 3 elements | 1,464.0 | 357.0 | 4.10× faster |
| where | 3 elements | 510.0 | 124.3 | 4.10× faster |
| rollaxis | 16 × 64 | 507.5 | 123.5 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,510.0 | 2,300.0 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,850.0 | 6,970.0 | 4.14× faster |
| 2D vector subtraction | existing row, tuple as left operand | 447.0 | 107.3 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 441.1 | 105.8 | 4.17× faster |
| 2D vector subtraction | existing row, tuple as right operand | 439.3 | 104.7 | 4.20× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,210.0 | 6,950.0 | 4.20× faster |
| take | 3 elements | 671.0 | 159.5 | 4.21× faster |
| Arguments: searchsorted right | 8 elements | 800.0 | 190.0 | 4.21× faster |
| Array method: all | 3 elements | 606.1 | 143.8 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 3D vector addition | existing row, tuple as right operand | 445.4 | 105.1 | 4.24× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,080.0 | 4,030.0 | 4.24× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,915.0 | 450.0 | 4.26× faster |
| 3D vector addition | existing row, tuple as left operand | 455.0 | 106.7 | 4.26× faster |
| 3D vector subtraction | existing row, tuple as left operand | 461.6 | 108.2 | 4.27× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 452.5 | 105.8 | 4.28× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 320.0 | 4.28× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 6,990.0 | 1,630.0 | 4.29× faster |
| integer true divide | 3 elements, int64 | 523.3 | 121.7 | 4.30× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,325.0 | 3,330.0 | 4.30× faster |
| Output reuse: var | 512 × 3, float64 | 14,944.9 | 3,465.0 | 4.31× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 4,700.0 | 4.32× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,450.0 | 3,800.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| identity | 2 × 2 | 1,138.5 | 262.5 | 4.34× faster |
| unique: return index | 512 elements | 9,110.0 | 2,095.0 | 4.35× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,990.0 | 915.0 | 4.36× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 4,600.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 467.3 | 106.5 | 4.39× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 180.0 | 4.39× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,405.0 | 320.0 | 4.39× faster |
| cumsum | 1,024 elements | 4,430.0 | 1,006.0 | 4.40× faster |
| Arguments: var correction | 512 × 3, float64 | 14,735.0 | 3,340.0 | 4.41× faster |
| expand dims | 3 elements | 1,186.0 | 268.5 | 4.42× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| integer divide | 3 elements, int64 | 543.5 | 122.2 | 4.45× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,680.0 | 1,050.0 | 4.46× faster |
| integer operator.true divide | 3 elements, int64 | 536.7 | 120.2 | 4.47× faster |
| expand dims | 1,024 elements | 1,201.0 | 268.5 | 4.47× faster |
| std | 1,024 elements | 5,914.5 | 1,321.5 | 4.48× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,755.0 | 5,970.0 | 4.48× faster |
| 3D vector subtraction | existing row, tuple as right operand | 475.4 | 106.0 | 4.48× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,110.0 | 3,360.0 | 4.50× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 3,800.0 | 4.50× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 520.0 | 4.50× faster |
| operator.matmul | 3 elements | 432.0 | 96.0 | 4.50× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 730.0 | 4.52× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,360.0 | 300.0 | 4.53× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,305.0 | 505.0 | 4.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| full like | 3 elements | 617.0 | 134.5 | 4.59× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,845.0 | 620.0 | 4.59× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 950.0 | 4.59× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,300.0 | 500.0 | 4.60× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,200.0 | 910.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| linspace: endpoint=False | 512 samples | 2,865.0 | 615.0 | 4.66× faster |
| broadcast to | 1,024 elements | 1,610.0 | 343.0 | 4.69× faster |
| zeros like: dtype=float | 8 elements | 800.0 | 170.0 | 4.71× faster |
| 2D vector cross product | pre-existing rows | 338.9 | 71.8 | 4.72× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 180.0 | 4.72× faster |
| Output reuse: prod | 512 × 3, float64 | 4,520.0 | 955.0 | 4.73× faster |
| broadcast to | 3 elements | 1,638.5 | 345.5 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| Output reuse: logical and | 8 × 3, float64 | 950.0 | 200.0 | 4.75× faster |
| argwhere | 1,024 elements | 3,626.3 | 761.1 | 4.76× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,300.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,300.0 | 4.78× faster |
| 2D vector dot product | pre-existing rows | 367.0 | 76.3 | 4.81× faster |
| full | 3 elements | 494.0 | 102.5 | 4.82× faster |
| 3D vector dot product | pre-existing rows | 357.9 | 73.9 | 4.84× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,860.0 | 5,940.0 | 4.86× faster |
| repeat | 3 elements | 637.0 | 131.0 | 4.86× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,760.0 | 360.0 | 4.89× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 200.0 | 4.90× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,430.0 | 5,560.0 | 4.93× faster |
| Output reuse: isneginf | 8 × 3, float64 | 840.0 | 170.0 | 4.94× faster |
| dot | 3 elements | 362.4 | 73.1 | 4.96× faster |
| array | 1,024 elements | 19,542.5 | 3,936.3 | 4.96× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,455.0 | 5,530.0 | 4.96× faster |
| determinant | 32 × 32 | 6,503.7 | 1,308.1 | 4.97× faster |
| interp.unordered | 3 elements | 570.5 | 114.5 | 4.98× faster |
| rad2deg | 1,024 elements | 1,252.3 | 250.9 | 4.99× faster |
| zeros like: dtype=float | 512 elements | 950.0 | 190.0 | 5.00× faster |
| interp | 3 elements | 571.5 | 113.5 | 5.04× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 310.0 | 5.06× faster |
| degrees | 1,024 elements | 1,276.4 | 251.5 | 5.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 26,935.0 | 5,300.0 | 5.08× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,980.0 | 5,500.0 | 5.09× faster |
| Array method: mean | 1,024 elements | 1,637.5 | 320.5 | 5.11× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,805.0 | 5,035.0 | 5.13× faster |
| mean function: out | 512 × 4 × 3, float64 | 28,285.0 | 5,510.0 | 5.13× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,940.0 | 960.0 | 5.15× faster |
| zeros like: dtype=int | 512 elements | 980.0 | 190.0 | 5.16× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 4,300.0 | 5.16× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 600.0 | 5.17× faster |
| meshgrid | two 3-element vectors | 7,370.0 | 1,425.0 | 5.17× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,800.0 | 925.0 | 5.19× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 4,200.0 | 5.19× faster |
| cross | 1,024 × 3 | 16,145.0 | 3,110.4 | 5.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| linalg.det | 32 × 32 | 6,394.0 | 1,200.6 | 5.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 600.0 | 5.33× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,620.0 | 4,990.0 | 5.33× faster |
| inner | 3 elements | 528.0 | 97.5 | 5.42× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 230.0 | 5.43× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,720.0 | 500.0 | 5.44× faster |
| Array method: mean | 3 elements | 1,451.0 | 263.5 | 5.51× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,270.0 | 590.0 | 5.54× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,765.0 | 5,000.0 | 5.55× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 360.0 | 5.56× faster |
| squared length | 3 elements | 388.9 | 69.7 | 5.58× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 480.0 | 5.58× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,540.0 | 1,700.0 | 5.61× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| Output reuse: amin | 512 × 3, float64 | 8,925.0 | 1,550.0 | 5.76× faster |
| Array protocol: contains | 1,024 int64 elements | 1,238.6 | 214.6 | 5.77× faster |
| 2D vector squared length | pre-existing rows | 403.2 | 69.5 | 5.80× faster |
| Arguments: unique options | 512 elements | 16,545.0 | 2,845.0 | 5.82× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,270.0 | 1,250.0 | 5.82× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,865.0 | 320.0 | 5.83× faster |
| 3D vector squared length | pre-existing rows | 408.4 | 70.0 | 5.83× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,155.0 | 540.0 | 5.84× faster |
| Output reuse: vecdot | 512 × 3, float64 | 10,020.0 | 1,710.0 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,944.5 | 664.5 | 5.94× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,845.0 | 310.0 | 5.95× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,080.0 | 1,690.0 | 5.96× faster |
| isclose | 1,024 elements | 10,409.0 | 1,745.0 | 5.97× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,075.0 | 180.0 | 5.97× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 230.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.0 | 1,680.0 | 6.00× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,350.0 | 1,720.0 | 6.02× faster |
| Output reuse: amin | 8 × 3, float64 | 1,385.0 | 230.0 | 6.02× faster |
| diagflat | 32 elements | 2,729.5 | 453.0 | 6.03× faster |
| nansum | 1,024 elements, finite/NaN | 4,327.5 | 709.5 | 6.10× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,685.0 | 440.0 | 6.10× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 220.0 | 6.14× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,450.0 | 2,190.0 | 6.14× faster |
| hstack | 3 elements | 918.1 | 148.8 | 6.17× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 210.0 | 6.19× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,730.0 | 2,860.0 | 6.20× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,805.0 | 290.0 | 6.22× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,910.0 | 300.0 | 6.37× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 205.0 | 6.39× faster |
| random.uniform | 3 elements | 1,093.5 | 169.0 | 6.47× faster |
| zeros like | 1,024 elements | 920.6 | 141.2 | 6.52× faster |
| argmax | 3 elements | 780.0 | 118.5 | 6.58× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 195.0 | 6.62× faster |
| argmin | 3 elements | 774.5 | 117.0 | 6.62× faster |
| sum | 1,024 elements | 1,126.3 | 169.5 | 6.64× faster |
| searchsorted | 3 elements | 661.0 | 99.0 | 6.68× faster |
| around | 3 elements | 815.0 | 121.5 | 6.71× faster |
| ones | 3 elements | 576.8 | 85.6 | 6.74× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,290.0 | 190.0 | 6.79× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,500.0 | 810.0 | 6.79× faster |
| linspace | 1,024 elements | 3,140.3 | 460.4 | 6.82× faster |
| linspace: dtype=int64 | 8 samples | 3,285.0 | 480.0 | 6.84× faster |
| unique: return index | 8 elements | 2,925.0 | 420.0 | 6.96× faster |
| argsort | 3 elements, non-monotonic | 908.0 | 129.0 | 7.04× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,150.0 | 1,000.0 | 7.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,150.0 | 1,000.0 | 7.15× faster |
| ones like | 3 elements | 820.0 | 114.0 | 7.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| tile | 1,024 elements | 2,283.0 | 317.0 | 7.20× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,300.0 | 180.0 | 7.22× faster |
| fabs | 1,024 elements | 2,129.5 | 294.5 | 7.23× faster |
| allclose | 1,024 elements | 11,932.0 | 1,644.5 | 7.26× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,260.0 | 1,680.0 | 7.30× faster |
| linspace: dtype=float64 | 8 samples | 2,865.0 | 390.0 | 7.35× faster |
| diagflat | 3 elements | 2,255.5 | 306.5 | 7.36× faster |
| round | 3 elements | 705.3 | 95.3 | 7.40× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,115.0 | 150.0 | 7.43× faster |
| isneginf | 3 elements | 846.0 | 113.5 | 7.45× faster |
| linspace: dtype=bool | 8 samples | 3,065.0 | 410.0 | 7.48× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,650.0 | 1,000.0 | 7.65× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,075.0 | 400.0 | 7.69× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,465.0 | 190.0 | 7.71× faster |
| cumsum | 3 elements | 998.0 | 128.5 | 7.77× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,000.0 | 7.80× faster |
| prod | 3 elements | 948.5 | 121.5 | 7.81× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,800.0 | 230.0 | 7.83× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 340.0 | 7.85× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,810.0 | 230.0 | 7.87× faster |
| linspace: endpoint=False | 8 samples | 2,455.0 | 310.0 | 7.92× faster |
| interp.unordered | 1,024 elements | 42,801.5 | 5,403.5 | 7.92× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 900.0 | 7.94× faster |
| zeros like | 3 elements | 709.2 | 89.2 | 7.95× faster |
| outer | 3 elements | 1,261.0 | 158.0 | 7.98× faster |
| 3D vector squared distance | pre-existing rows | 613.1 | 76.6 | 8.00× faster |
| any | 3 elements | 1,229.0 | 152.0 | 8.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| cumprod | 3 elements | 943.5 | 115.9 | 8.14× faster |
| ptp | 3 elements | 1,383.0 | 166.0 | 8.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,700.0 | 800.0 | 8.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 850.0 | 8.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| amax | 3 elements | 909.5 | 106.9 | 8.51× faster |
| squared distance | 3 elements | 615.4 | 72.0 | 8.55× faster |
| Arguments: interp period | 8 elements | 6,105.0 | 710.0 | 8.60× faster |
| any | 1,024 elements | 1,722.5 | 199.5 | 8.63× faster |
| mean | 1,024 elements | 1,838.0 | 212.0 | 8.67× faster |
| amin | 3 elements | 908.8 | 104.5 | 8.70× faster |
| 2D vector squared distance | pre-existing rows | 637.9 | 73.1 | 8.73× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,930.0 | 220.0 | 8.77× faster |
| sum | 3 elements | 940.2 | 106.4 | 8.84× faster |
| 2D vector length (norm) | pre-existing rows | 751.2 | 83.5 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 700.0 | 9.07× faster |
| roll | 1,024 elements | 4,643.0 | 501.5 | 9.26× faster |
| indices | 2 × 2 | 1,718.0 | 185.0 | 9.29× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,340.0 | 250.0 | 9.36× faster |
| 3D vector length (norm) | pre-existing rows | 755.8 | 80.7 | 9.37× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,345.0 | 250.0 | 9.38× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| linalg.norm | 3 elements | 750.0 | 78.3 | 9.58× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,940.0 | 200.0 | 9.70× faster |
| distance | 3 elements | 1,044.7 | 107.2 | 9.75× faster |
| clip | 3 elements | 1,326.3 | 136.0 | 9.75× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,700.0 | 170.0 | 10.00× faster |
| interp.periodic | 3 elements | 5,860.5 | 583.5 | 10.04× faster |
| Output reuse: any | 512 × 3, float64 | 5,160.0 | 510.0 | 10.12× faster |
| Output reuse: mean | 8 × 3, float64 | 2,340.0 | 230.0 | 10.17× faster |
| isposinf | 3 elements | 1,167.5 | 113.5 | 10.29× faster |
| 2D vector distance | pre-existing rows | 1,046.5 | 101.6 | 10.30× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,200.0 | 600.0 | 10.33× faster |
| all | 3 elements | 1,122.7 | 108.6 | 10.34× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,300.0 | 600.0 | 10.50× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,460.0 | 790.0 | 10.71× faster |
| 3D vector distance | pre-existing rows | 1,089.0 | 101.3 | 10.75× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 180.0 | 11.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| mean | 3 elements | 1,718.0 | 148.0 | 11.61× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,750.0 | 230.0 | 11.96× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,300.0 | 600.0 | 12.17× faster |
| Output reuse: all | 512 × 3, float64 | 5,730.0 | 470.0 | 12.19× faster |
| determinant | 3 × 3 | 1,485.5 | 120.7 | 12.31× faster |
| unique: axis=0, return counts | 512 × 2 | 143,859.9 | 11,540.0 | 12.47× faster |
| nansum | 3 elements, finite/NaN | 2,584.5 | 205.0 | 12.61× faster |
| random.randint | 3 elements | 2,697.0 | 212.5 | 12.69× faster |
| Output reuse: std | 8 × 3, float64 | 5,500.0 | 430.0 | 12.79× faster |
| linalg.det | 3 × 3 | 1,484.0 | 114.8 | 12.93× faster |
| Output reuse: var | 8 × 3, float64 | 5,230.0 | 400.0 | 13.07× faster |
| normalize | 3 elements | 1,160.6 | 86.7 | 13.39× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,645.0 | 11,230.0 | 13.41× faster |
| 2D vector normalization | pre-existing rows | 1,175.0 | 86.9 | 13.52× faster |
| linspace | 3 elements | 2,472.8 | 181.6 | 13.62× faster |
| unique: return counts | 8 elements | 5,390.0 | 390.0 | 13.82× faster |
| unique: axis=0, return index | 512 × 2 | 153,684.9 | 11,100.0 | 13.85× faster |
| 3D vector normalization | pre-existing rows | 1,255.7 | 87.8 | 14.30× faster |
| argwhere | 3 elements | 1,540.0 | 107.3 | 14.35× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,875.0 | 540.0 | 14.58× faster |
| roll | 3 elements | 4,207.5 | 284.5 | 14.79× faster |
| tile | 3 elements | 1,968.5 | 131.5 | 14.97× faster |
| Arguments: unique equal nan | 8 elements | 5,275.0 | 350.0 | 15.07× faster |
| Array protocol: contains | 3 int64 elements | 1,011.1 | 66.8 | 15.14× faster |
| nanmax | 3 elements, finite/NaN | 1,722.5 | 109.0 | 15.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,580.0 | 590.0 | 16.24× faster |
| nanmin | 3 elements, finite/NaN | 1,743.0 | 107.0 | 16.29× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,745.0 | 350.0 | 16.41× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,985.0 | 355.0 | 16.86× faster |
| Arguments: unique options | 8 elements | 9,310.0 | 550.0 | 16.93× faster |
| Arguments: var correction | 8 × 3, float64 | 5,675.0 | 325.0 | 17.46× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,640.0 | 320.0 | 17.62× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,709.9 | 11,370.0 | 17.83× faster |
| Arguments: std correction | 8 × 3, float64 | 5,920.0 | 330.0 | 17.94× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,640.0 | 310.0 | 18.19× faster |
| std | 3 elements | 5,156.5 | 206.0 | 25.03× faster |
| unique | 3 elements | 5,600.0 | 194.4 | 28.81× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,610.0 | 605.0 | 34.07× faster |
| unique: axis=0, return index | 8 × 2 | 16,970.0 | 470.0 | 36.11× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,075.0 | 620.0 | 37.22× faster |
| isclose | 3 elements | 8,962.0 | 238.0 | 37.66× faster |
| unique: axis=0, return counts | 8 × 2 | 19,440.0 | 500.0 | 38.88× faster |
| allclose | 3 elements | 9,696.5 | 142.0 | 68.29× faster |
| 3D vector cross product | pre-existing rows | 10,973.0 | 91.0 | 120.58× faster |
| cross | 3 elements | 10,987.0 | 90.3 | 121.67× faster |
| Array protocol: repr | 3 int64 elements | 13,550.0 | 108.5 | 124.88× faster |
| coplanar | 4 points | 13,565.0 | 50.5 | 268.61× faster |
| coplanar | 1,024 points | 683,882.8 | 978.5 | 698.91× faster |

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
