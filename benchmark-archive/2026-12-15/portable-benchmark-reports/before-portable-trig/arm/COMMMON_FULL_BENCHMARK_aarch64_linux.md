# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 12:45 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1973/1997**
Median nvarray vs NumPy: **2.16× faster** · Average nvarray vs NumPy: **3.60× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: min **NumPy wins** | 1,024 elements | 467.1 | 894.0 | 1.91× slower |
| Array method: max **NumPy wins** | 1,024 elements | 459.2 | 853.9 | 1.86× slower |
| fmin.different **NumPy wins** | 1,024 elements | 433.0 | 792.0 | 1.83× slower |
| fmax **NumPy wins** | 1,024 elements | 463.0 | 828.0 | 1.79× slower |
| fmin **NumPy wins** | 1,024 elements | 474.0 | 827.0 | 1.74× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,272.2 | 2,015.0 | 1.58× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,388.7 | 2,086.1 | 1.50× slower |
| maximum **NumPy wins** | 1,024 elements | 452.2 | 651.6 | 1.44× slower |
| minimum **NumPy wins** | 1,024 elements | 448.0 | 645.0 | 1.44× slower |
| ptp **NumPy wins** | 1,024 elements | 1,567.0 | 2,233.5 | 1.43× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 800.0 | 1,140.0 | 1.43× slower |
| true divide **NumPy wins** | 1,024 elements | 468.6 | 649.3 | 1.39× slower |
| divide **NumPy wins** | 1,024 elements | 475.9 | 650.6 | 1.37× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 850.0 | 1,080.0 | 1.27× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 850.0 | 1,080.0 | 1.27× slower |
| sqrt **NumPy wins** | 1,024 elements | 578.3 | 705.7 | 1.22× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 850.0 | 1,020.0 | 1.20× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 860.0 | 1,025.0 | 1.19× slower |
| 2D floor divide with broadcast output **NumPy wins** | 512 × 3, int64/float64, contiguous | 9,400.0 | 10,200.0 | 1.09× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.6 | 56.2 | 1.05× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 70.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 69.5 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 68.0 | 69.0 | 1.01× slower |
| asarray **NumPy wins** | 1,024 elements | 68.0 | 69.0 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.6 | 53.5 | 1.00× faster |
| Array method: tolist | 3 elements | 127.8 | 127.5 | 1.00× faster |
| Output reuse: sign | 512 × 3, float64 | 960.0 | 950.0 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,500.0 | 9,300.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,300.0 | 1.02× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,900.0 | 1.02× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,100.0 | 8,900.0 | 1.02× faster |
| sqrt out | 512 elements | 480.0 | 465.0 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,362.5 | 82,609.5 | 1.03× faster |
| Array method: tobytes | 1,024 elements | 210.5 | 202.8 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 9,700.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 15,952.0 | 15,115.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,819.0 | 68,358.0 | 1.07× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 9,100.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,500.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,400.0 | 1.08× faster |
| logical and | 1,024 elements | 750.7 | 681.8 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,797.0 | 65,132.0 | 1.10× faster |
| sign | 1,024 elements | 699.2 | 633.7 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.0 | 86.6 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,600.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,600.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 2,600.0 | 1.12× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,029.9 | 11,680.0 | 1.12× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 4,200.0 | 1.12× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 8,300.0 | 1.12× faster |
| zeros | 1,024 elements | 201.1 | 179.3 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 278.4 | 247.7 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| bincount | 1,024 elements | 1,243.5 | 1,101.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,448.5 | 50,786.5 | 1.13× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 8,300.0 | 1.13× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 1,860.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 217.5 | 191.5 | 1.14× faster |
| Array method: transpose | 3 elements | 184.5 | 162.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 385.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,300.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,300.0 | 1.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 2,700.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,600.0 | 1.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,070.0 | 11,300.0 | 1.16× faster |
| Arguments: bincount weights | 512 elements | 950.0 | 820.0 | 1.16× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 730.0 | 1.16× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,310.0 | 11,420.0 | 1.17× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 385.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 186.5 | 159.0 | 1.17× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 2,800.0 | 1.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 10,500.0 | 1.18× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 725.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,200.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 2,600.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 500.0 | 1.20× faster |
| Output reuse: negative | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 143.0 | 119.0 | 1.20× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 9,130.0 | 1.21× faster |
| Array method: ravel | 1,024 elements | 113.5 | 94.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,765.0 | 21,300.0 | 1.21× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,150.0 | 2,600.0 | 1.21× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 10,400.0 | 1.21× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,710.0 | 6,354.9 | 1.21× faster |
| interp | 1,024 elements | 3,354.0 | 2,756.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,300.0 | 1.22× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 10,400.0 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,940.0 | 5,680.0 | 1.22× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,700.0 | 10,350.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,638.5 | 1,333.0 | 1.23× faster |
| power | 1,024 elements | 6,807.5 | 5,531.1 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 176.5 | 142.5 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| pow | 1,024 elements | 7,198.3 | 5,804.3 | 1.24× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 980.0 | 790.0 | 1.24× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,850.0 | 7,900.0 | 1.25× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 4,650.0 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 8,000.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 790.0 | 1.25× faster |
| operator.right shift | 1,024 elements | 564.4 | 450.2 | 1.25× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,440.0 | 21,050.0 | 1.26× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,300.0 | 1.26× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,505.0 | 21,810.0 | 1.26× faster |
| Array method: ravel | 3 elements | 113.6 | 89.3 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,750.0 | 20,210.0 | 1.27× faster |
| amax | 1,024 elements | 1,036.6 | 813.4 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 4,000.0 | 1.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.2 | 171.9 | 1.28× faster |
| right shift | 1,024 elements | 552.3 | 430.4 | 1.28× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,400.0 | 4,200.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| amin | 1,024 elements | 1,047.9 | 805.4 | 1.30× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,150.0 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,379.9 | 20,190.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 2,100.0 | 1.31× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 800.0 | 1.31× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 800.0 | 1.31× faster |
| unique | 1,024 elements | 8,191.0 | 6,218.0 | 1.32× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| add | 1,024 elements | 432.6 | 327.4 | 1.32× faster |
| nvarray | 3 elements | 129.4 | 97.8 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 710.0 | 1.32× faster |
| exp | 1,024 elements | 3,208.5 | 2,422.5 | 1.32× faster |
| ceil | 1,024 elements | 386.7 | 291.1 | 1.33× faster |
| isfinite | 1,024 elements | 347.0 | 260.5 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 750.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 450.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 450.0 | 1.33× faster |
| log2 | 1,024 elements | 3,658.5 | 2,736.0 | 1.34× faster |
| random.rand | 1,024 elements | 3,862.5 | 2,864.5 | 1.35× faster |
| hypot | 1,024 elements | 4,432.7 | 3,286.6 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,150.0 | 1.35× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,700.0 | 2,000.0 | 1.35× faster |
| trunc | 1,024 elements | 395.5 | 292.5 | 1.35× faster |
| arange | 1,024 elements | 657.0 | 484.3 | 1.36× faster |
| nvarray | 1,024 elements | 203.3 | 149.8 | 1.36× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 700.0 | 1.36× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,365.0 | 1,005.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| arctan | 1,024 elements | 3,455.0 | 2,539.5 | 1.36× faster |
| logical xor | 1,024 elements | 854.5 | 627.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| multiply | 1,024 elements | 438.9 | 321.4 | 1.37× faster |
| empty | 1,024 elements | 151.3 | 110.7 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,715.0 | 20,195.0 | 1.37× faster |
| floor | 1,024 elements | 385.4 | 280.3 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| Arguments: fromiter count | 8 Python integers | 550.0 | 400.0 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 9,000.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 8,900.0 | 1.38× faster |
| negative | 1,024 elements | 388.9 | 281.1 | 1.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,980.0 | 20,220.0 | 1.38× faster |
| square | 1,024 elements | 398.0 | 287.5 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| Output reuse: degrees | 8 × 3, float64 | 305.0 | 220.0 | 1.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 750.0 | 1.39× faster |
| rint | 1,024 elements | 390.5 | 281.0 | 1.39× faster |
| subtract | 1,024 elements | 459.8 | 330.7 | 1.39× faster |
| Output reuse: clip | 512 × 3, float64 | 1,820.0 | 1,305.0 | 1.39× faster |
| Output reuse: cos | 512 × 3, float64 | 5,520.0 | 3,950.0 | 1.40× faster |
| random.seed | seed value | 1,332.0 | 951.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 500.0 | 1.40× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 3,460.0 | 1.40× faster |
| count nonzero | 1,024 elements | 509.5 | 362.5 | 1.41× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,280.0 | 910.0 | 1.41× faster |
| isnan | 1,024 elements | 364.5 | 259.0 | 1.41× faster |
| log | 1,024 elements | 3,610.0 | 2,562.5 | 1.41× faster |
| Output reuse: radians | 8 × 3, float64 | 310.0 | 220.0 | 1.41× faster |
| Output reuse: concatenate | 8 × 3, float64 | 565.0 | 400.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,460.0 | 5,280.0 | 1.41× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 410.0 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 7,700.0 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 850.0 | 600.0 | 1.42× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,685.0 | 20,240.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 7,900.0 | 1.42× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 395.0 | 1.42× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,300.0 | 915.0 | 1.42× faster |
| empty | 3 elements | 124.4 | 87.5 | 1.42× faster |
| isinf | 1,024 elements | 366.0 | 257.0 | 1.42× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 400.0 | 1.43× faster |
| abs | 1,024 elements | 377.3 | 264.5 | 1.43× faster |
| absolute | 1,024 elements | 394.2 | 276.1 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| where(condition): 1d | 8 elements | 300.0 | 210.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.0 | 1,570.0 | 1.43× faster |
| integer negative | 1,024 elements, int64 | 380.6 | 265.4 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 7,600.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| fromiter | 1,024 elements | 13,459.5 | 9,376.0 | 1.44× faster |
| Array method: reshape | 3 elements | 167.6 | 116.3 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 900.0 | 1.44× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 270.0 | 1.44× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 4,050.0 | 1.44× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 560.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 800.0 | 550.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,500.0 | 7,900.0 | 1.46× faster |
| flip | 3 elements | 341.5 | 234.5 | 1.46× faster |
| Array method: astype | 1,024 elements | 447.9 | 307.0 | 1.46× faster |
| argmax | 1,024 elements | 1,056.5 | 724.0 | 1.46× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 3,800.0 | 1.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 730.0 | 1.47× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,100.0 | 750.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 895.0 | 610.0 | 1.47× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,488.1 | 1,013.9 | 1.47× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 3,780.0 | 1.47× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,879.3 | 1,957.4 | 1.47× faster |
| concatenate | 3 elements | 387.0 | 263.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,000.0 | 1.48× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,400.0 | 2,300.0 | 1.48× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| atleast 1d | 3 elements | 208.0 | 140.5 | 1.48× faster |
| mod | 3 elements | 252.4 | 170.4 | 1.48× faster |
| arctan2 | 1,024 elements | 8,726.7 | 5,886.3 | 1.48× faster |
| zeros | 3 elements | 135.7 | 91.4 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,224.4 | 823.3 | 1.49× faster |
| divmod | 1,024 elements | 5,548.9 | 3,730.9 | 1.49× faster |
| integer floor divide | 1,024 elements, int64 | 1,228.9 | 825.8 | 1.49× faster |
| Output reuse: add | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,330.0 | 1.49× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 530.0 | 1.49× faster |
| operator.divmod | 1,024 elements | 1,934.6 | 1,294.0 | 1.50× faster |
| squeeze | 1 × 3 | 231.0 | 154.5 | 1.50× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,950.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 7,800.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 800.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,330.0 | 1.50× faster |
| flip | 1,024 elements | 346.5 | 230.0 | 1.51× faster |
| deg2rad | 3 elements | 214.6 | 142.3 | 1.51× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 7,950.0 | 1.51× faster |
| radians | 3 elements | 222.8 | 147.1 | 1.51× faster |
| logical not | 1,024 elements | 675.2 | 445.4 | 1.52× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,850.0 | 3,850.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,835.0 | 3,840.0 | 1.52× faster |
| integer operator.negative | 1,024 elements, int64 | 399.4 | 262.8 | 1.52× faster |
| integer less | 1,024 elements, int64 | 398.1 | 261.9 | 1.52× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,300.0 | 1.52× faster |
| integer greater | 1,024 elements, int64 | 403.4 | 264.9 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| less equal | 1,024 elements | 403.7 | 264.7 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 2,028.9 | 1,330.0 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,619.1 | 1,061.2 | 1.53× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,900.0 | 1.53× faster |
| array | 3 elements | 227.6 | 149.1 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.0 | 4,670.0 | 1.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,840.0 | 4,480.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,750.0 | 1,800.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| float64 | scalar 1,024 | 123.0 | 80.5 | 1.53× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,650.0 | 1.53× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 8,300.0 | 1.53× faster |
| integer equal | 1,024 elements, int64 | 403.4 | 263.6 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,350.0 | 1.53× faster |
| greater | 1,024 elements | 421.9 | 275.4 | 1.53× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,770.0 | 2,460.0 | 1.53× faster |
| atleast 1d | 1,024 elements | 207.0 | 135.0 | 1.53× faster |
| Output reuse: subtract | 512 × 3, float64 | 660.0 | 430.0 | 1.53× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 430.0 | 1.53× faster |
| concatenate | 1,024 elements | 701.0 | 456.5 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,600.0 | 1.54× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| less | 1,024 elements | 424.4 | 274.5 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| tan | 1,024 elements | 4,410.0 | 2,835.1 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| Array method: copy | 3 elements | 179.2 | 115.2 | 1.56× faster |
| greater equal | 1,024 elements | 407.4 | 261.6 | 1.56× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 7,700.0 | 1.56× faster |
| log1p | 1,024 elements | 4,932.5 | 3,164.5 | 1.56× faster |
| remainder | 3 elements | 253.7 | 162.7 | 1.56× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 840.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,500.0 | 1.56× faster |
| indices | 32 × 32 | 2,334.0 | 1,496.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,050.0 | 1.56× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,100.0 | 9,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| pow | 3 elements | 276.1 | 176.1 | 1.57× faster |
| integer less equal | 1,024 elements, int64 | 410.7 | 261.9 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 2,200.0 | 1.57× faster |
| degrees | 3 elements | 216.1 | 137.7 | 1.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 2,800.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| float64 | scalar 3 | 128.5 | 81.5 | 1.58× faster |
| around.decimals | 1,024 elements | 2,146.0 | 1,361.0 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| equal | 1,024 elements | 420.2 | 266.0 | 1.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 500.0 | 1.58× faster |
| iterable | 3 elements | 113.0 | 71.5 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,200.0 | 1.58× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,677.7 | 1,061.2 | 1.58× faster |
| add | 3 elements | 244.2 | 154.3 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 6,000.0 | 1.58× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| integer greater equal | 1,024 elements, int64 | 419.8 | 265.0 | 1.58× faster |
| multiply | 3 elements | 244.2 | 153.8 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 6,600.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 6,900.0 | 1.59× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,350.0 | 2,100.0 | 1.60× faster |
| Array method: flatten | 3 elements | 174.3 | 109.2 | 1.60× faster |
| Array method: copy | 1,024 elements | 328.4 | 205.7 | 1.60× faster |
| power | 3 elements | 268.2 | 167.8 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,800.0 | 3,000.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 225.0 | 1.60× faster |
| integer operator.equal | 1,024 elements, int64 | 419.6 | 262.1 | 1.60× faster |
| iterable | 1,024 elements | 113.0 | 70.5 | 1.60× faster |
| var | 1,024 elements | 5,496.5 | 3,428.5 | 1.60× faster |
| integer remainder | 1,024 elements, int64 | 1,704.9 | 1,062.6 | 1.60× faster |
| Array method: flatten | 1,024 elements | 320.3 | 199.5 | 1.61× faster |
| round.decimals | 1,024 elements | 2,191.0 | 1,363.5 | 1.61× faster |
| Array method: all | 1,024 elements | 779.3 | 484.8 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 4,054.9 | 1.61× faster |
| take | 1,024 elements | 1,364.5 | 847.0 | 1.61× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 900.0 | 1.61× faster |
| Output reuse: trunc | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,550.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,653.2 | 1,642.6 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| subtract | 3 elements | 261.4 | 161.6 | 1.62× faster |
| Arguments: take clip | 512 × 3, float64 | 1,990.0 | 1,230.0 | 1.62× faster |
| floor divide | 1,024 elements | 4,836.3 | 2,985.3 | 1.62× faster |
| random.uniform | 1,024 elements | 4,768.0 | 2,937.5 | 1.62× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,500.0 | 7,700.0 | 1.62× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 14,300.0 | 8,800.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| integer abs | 1,024 elements, int64 | 434.5 | 267.0 | 1.63× faster |
| remainder | 1,024 elements | 4,893.8 | 3,004.2 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 6,500.0 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 6,500.0 | 1.63× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 490.0 | 1.63× faster |
| sin out | 512 elements | 2,240.0 | 1,370.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,800.0 | 7,200.0 | 1.64× faster |
| bitwise and | 1,024 elements | 506.5 | 308.9 | 1.64× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,230.0 | 750.0 | 1.64× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,450.0 | 3,930.0 | 1.64× faster |
| rad2deg | 3 elements | 238.8 | 145.4 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 2,100.0 | 1.64× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 7,300.0 | 1.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 489.2 | 297.4 | 1.64× faster |
| integer absolute | 1,024 elements, int64 | 434.1 | 263.8 | 1.65× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,550.0 | 1.65× faster |
| Output reuse: sqrt | 8 × 3, float64 | 280.0 | 170.0 | 1.65× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 430.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| var | 3 elements | 4,830.5 | 2,920.5 | 1.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,700.0 | 4,050.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,900.0 | 1.66× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 290.0 | 1.66× faster |
| not equal | 1,024 elements | 454.3 | 274.4 | 1.66× faster |
| integer add | 1,024 elements, int64 | 491.9 | 297.1 | 1.66× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,600.0 | 1.66× faster |
| operator.left shift | 1,024 elements | 528.2 | 318.8 | 1.66× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,150.0 | 1,900.0 | 1.66× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,200.0 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,725.0 | 4,650.0 | 1.66× faster |
| arcsin | 1,024 elements | 4,097.5 | 2,460.0 | 1.67× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 6,000.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 210.0 | 1.67× faster |
| bitwise not | 1,024 elements | 447.6 | 268.4 | 1.67× faster |
| integer operator.subtract | 1,024 elements, int64 | 492.2 | 294.8 | 1.67× faster |
| integer operator.less equal | 1,024 elements, int64 | 463.2 | 276.8 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,430.0 | 9,210.0 | 1.68× faster |
| sin | 1,024 elements | 3,960.3 | 2,360.8 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,350.0 | 1,400.0 | 1.68× faster |
| left shift | 1,024 elements | 529.9 | 315.6 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,920.0 | 4,120.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,698.5 | 11,113.5 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| integer subtract | 1,024 elements, int64 | 474.9 | 281.9 | 1.68× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,550.0 | 920.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 444.6 | 263.5 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 640.0 | 1.69× faster |
| mod | 1,024 elements | 5,000.4 | 2,959.5 | 1.69× faster |
| integer operator.absolute | 1,024 elements, int64 | 453.3 | 268.1 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| floor divide | 3 elements | 254.2 | 149.8 | 1.70× faster |
| integer multiply | 1,024 elements, int64 | 603.9 | 355.6 | 1.70× faster |
| invert | 1,024 elements | 455.3 | 267.9 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 6,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| integer operator.less | 1,024 elements, int64 | 475.8 | 279.4 | 1.70× faster |
| bincount | 3 elements | 242.0 | 142.0 | 1.70× faster |
| prod | 1,024 elements | 2,212.5 | 1,298.0 | 1.70× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,100.0 | 5,900.0 | 1.71× faster |
| operator.xor | 1,024 elements | 493.5 | 288.2 | 1.71× faster |
| 3D vector addition | pre-existing rows | 265.7 | 155.1 | 1.71× faster |
| bitwise or | 1,024 elements | 518.3 | 302.5 | 1.71× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 395.0 | 230.0 | 1.72× faster |
| integer operator.invert | 1,024 elements, int64 | 453.8 | 263.5 | 1.72× faster |
| 3D vector subtraction | pre-existing rows | 279.9 | 162.3 | 1.72× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| bitwise xor | 1,024 elements | 500.9 | 289.4 | 1.73× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 335.0 | 1.73× faster |
| bitwise invert | 1,024 elements | 467.1 | 269.6 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,050.0 | 1,180.0 | 1.74× faster |
| copysign | 3 elements | 257.0 | 147.5 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 485.0 | 278.0 | 1.74× faster |
| integer maximum | 1,024 elements, int64 | 428.0 | 245.1 | 1.75× faster |
| 2D vector component-wise multiplication | pre-existing rows | 279.8 | 160.1 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,220.1 | 2,414.2 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,600.0 | 3,200.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| in-place bitwise and | 1,024 elements | 1,050.0 | 600.0 | 1.75× faster |
| Output reuse: sin | 8 × 3, float64 | 385.0 | 220.0 | 1.75× faster |
| Output reuse: signbit | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| vecdot | 1,024 elements | 854.5 | 487.0 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 512.2 | 291.6 | 1.76× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,900.0 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| integer operator.not equal | 1,024 elements, int64 | 482.0 | 273.8 | 1.76× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 465.0 | 1.76× faster |
| integer operator.add | 1,024 elements, int64 | 495.6 | 281.0 | 1.76× faster |
| fabs | 3 elements | 235.5 | 133.5 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,150.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 885.0 | 500.0 | 1.77× faster |
| integer minimum | 1,024 elements, int64 | 434.4 | 245.4 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,750.0 | 1.77× faster |
| integer operator.greater | 1,024 elements, int64 | 464.5 | 262.2 | 1.77× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 505.0 | 285.0 | 1.77× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,900.0 | 2,200.0 | 1.77× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 550.0 | 310.0 | 1.77× faster |
| signbit | 1,024 elements | 331.0 | 186.5 | 1.77× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 450.0 | 1.78× faster |
| Output reuse: sign | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| fmax | 3 elements | 265.5 | 148.5 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| logical or | 1,024 elements | 785.2 | 438.6 | 1.79× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,950.0 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 676.5 | 376.7 | 1.80× faster |
| 2D vector subtraction | pre-existing rows | 276.9 | 154.0 | 1.80× faster |
| trunc | 3 elements | 237.5 | 132.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| cos | 1,024 elements | 4,412.5 | 2,450.2 | 1.80× faster |
| divide | 3 elements | 235.6 | 130.4 | 1.81× faster |
| 3D vector component-wise multiplication | pre-existing rows | 279.2 | 154.4 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Arguments: tobytes order | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,800.0 | 1.82× faster |
| fromiter | 3 elements | 431.5 | 237.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 6,700.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 6,700.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,800.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,550.0 | 1,400.0 | 1.82× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| frombuffer.writable | 3 elements | 189.5 | 104.0 | 1.82× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| 2D vector addition | pre-existing rows | 277.2 | 152.0 | 1.82× faster |
| frombuffer.writable | 1,024 elements | 191.5 | 105.0 | 1.82× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,400.0 | 5,700.0 | 1.82× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,650.0 | 2,000.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| logical or | 3 elements | 256.8 | 140.3 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 6,500.0 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 6,500.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: less equal | 512 × 3, float64 | 605.0 | 330.0 | 1.83× faster |
| ndim | 1,024 elements | 160.5 | 87.5 | 1.83× faster |
| fmin | 3 elements | 268.0 | 146.0 | 1.84× faster |
| Output reuse: abs | 8 × 3, float64 | 295.0 | 160.0 | 1.84× faster |
| true divide | 3 elements | 239.6 | 129.9 | 1.84× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,150.0 | 5,500.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,675.0 | 16,060.0 | 1.85× faster |
| atleast 2d | 1,024 elements | 377.0 | 204.0 | 1.85× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| arange | 3 elements | 271.1 | 146.6 | 1.85× faster |
| square | 3 elements | 239.0 | 129.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,700.0 | 1.85× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,150.0 | 1.86× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,500.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,450.0 | 1.86× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,726.5 | 10,577.5 | 1.86× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,400.0 | 1.87× faster |
| array split | 1,024 elements | 4,417.0 | 2,357.5 | 1.87× faster |
| integer divmod | 3 elements, int64 | 571.4 | 304.9 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 2,000.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| unique: return counts | 512 elements | 7,205.0 | 3,840.0 | 1.88× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 3,270.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 1,524.0 | 810.6 | 1.88× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,950.0 | 2,100.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 6,000.0 | 1.88× faster |
| integer divide | 1,024 elements, int64 | 1,200.9 | 635.9 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| logical xor | 3 elements | 255.9 | 135.4 | 1.89× faster |
| empty like | 3 elements | 208.0 | 110.0 | 1.89× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 6,500.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,900.0 | 1.89× faster |
| Array method: astype | 3 elements | 220.5 | 116.2 | 1.90× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,000.0 | 6,300.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 3,200.0 | 1.91× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,050.0 | 1,600.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,800.0 | 6,700.0 | 1.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 1,260.0 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,960.0 | 4,160.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| ndim | 3 elements | 165.0 | 86.0 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,483.7 | 771.6 | 1.92× faster |
| bitwise or | 3 elements | 244.6 | 127.2 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| less equal | 3 elements | 249.3 | 129.6 | 1.92× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| logical and | 3 elements | 257.7 | 133.5 | 1.93× faster |
| exp | 3 elements | 238.5 | 123.5 | 1.93× faster |
| integer floor divide | 3 elements, int64 | 240.1 | 124.3 | 1.93× faster |
| expm1 | 3 elements | 243.5 | 126.0 | 1.93× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,005.0 | 520.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 620.0 | 320.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| atleast 2d | 3 elements | 385.0 | 198.5 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| minimum | 3 elements | 244.1 | 125.4 | 1.95× faster |
| argmin | 1,024 elements | 1,187.0 | 609.5 | 1.95× faster |
| log10 | 1,024 elements | 5,278.5 | 2,709.5 | 1.95× faster |
| floor | 3 elements | 223.5 | 114.7 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,140.0 | 585.0 | 1.95× faster |
| interp.periodic | 1,024 elements | 24,751.0 | 12,681.5 | 1.95× faster |
| 3D vector component-wise division | pre-existing rows | 258.3 | 132.2 | 1.95× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,300.0 | 6,800.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,250.0 | 1,150.0 | 1.96× faster |
| bitwise and | 3 elements | 243.5 | 124.4 | 1.96× faster |
| log2 | 3 elements | 242.0 | 123.5 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 255.0 | 1.96× faster |
| rint | 3 elements | 234.5 | 119.5 | 1.96× faster |
| arctan2 | 3 elements | 257.3 | 131.1 | 1.96× faster |
| hypot | 3 elements | 256.6 | 130.5 | 1.97× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,400.0 | 6,300.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,316.1 | 667.5 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,815.0 | 920.0 | 1.97× faster |
| operator.divmod | 3 elements | 601.8 | 304.8 | 1.97× faster |
| integer operator.power | 1,024 elements, int64 | 1,609.3 | 814.1 | 1.98× faster |
| maximum | 3 elements | 257.4 | 130.1 | 1.98× faster |
| integer less equal | 3 elements, int64 | 242.4 | 122.4 | 1.98× faster |
| integer equal | 3 elements, int64 | 253.3 | 127.9 | 1.98× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 32,690.0 | 16,490.0 | 1.98× faster |
| integer less | 3 elements, int64 | 242.2 | 122.1 | 1.98× faster |
| integer power | 3 elements, int64 | 240.0 | 120.8 | 1.99× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,950.0 | 5,500.0 | 1.99× faster |
| arctan | 3 elements | 242.0 | 121.5 | 1.99× faster |
| expm1 | 1,024 elements | 3,822.5 | 1,915.5 | 2.00× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,570.0 | 15,820.0 | 2.00× faster |
| sin | 3 elements | 220.2 | 110.2 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,400.0 | 5,700.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| split | 1,024 elements | 4,925.5 | 2,454.5 | 2.01× faster |
| integer true divide | 1,024 elements, int64 | 1,272.7 | 634.2 | 2.01× faster |
| ceil | 3 elements | 219.0 | 109.0 | 2.01× faster |
| log | 3 elements | 245.5 | 122.0 | 2.01× faster |
| left shift | 3 elements | 253.8 | 126.1 | 2.01× faster |
| integer greater equal | 3 elements, int64 | 244.8 | 121.4 | 2.02× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,100.0 | 6,000.0 | 2.02× faster |
| integer greater | 3 elements, int64 | 243.1 | 120.5 | 2.02× faster |
| integer not equal | 3 elements, int64 | 244.6 | 121.2 | 2.02× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 5,500.0 | 2.02× faster |
| linalg.norm | 1,024 elements | 1,245.4 | 616.4 | 2.02× faster |
| log1p | 3 elements | 246.5 | 122.0 | 2.02× faster |
| equal | 3 elements | 258.7 | 127.9 | 2.02× faster |
| normalize | 1,024 elements | 1,958.9 | 967.6 | 2.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,870.0 | 15,200.0 | 2.03× faster |
| right shift | 3 elements | 242.8 | 119.5 | 2.03× faster |
| log10 | 3 elements | 249.0 | 122.5 | 2.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 3,920.0 | 2.04× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 368.5 | 181.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| integer mod | 3 elements, int64 | 239.8 | 117.4 | 2.04× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| integer pow | 3 elements, int64 | 247.5 | 120.8 | 2.05× faster |
| greater | 3 elements | 247.1 | 120.6 | 2.05× faster |
| less | 3 elements | 248.4 | 121.2 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| not equal | 3 elements | 249.6 | 121.2 | 2.06× faster |
| integer remainder | 3 elements, int64 | 241.4 | 117.1 | 2.06× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,299.9 | 630.0 | 2.06× faster |
| fmin.different | 3 elements | 237.5 | 115.0 | 2.07× faster |
| integer multiply | 3 elements, int64 | 251.2 | 121.4 | 2.07× faster |
| arcsin | 3 elements | 250.5 | 121.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,900.0 | 1,400.0 | 2.07× faster |
| Output reuse: take | 512 × 3, float64 | 2,065.0 | 995.0 | 2.08× faster |
| bitwise xor | 3 elements | 251.1 | 120.9 | 2.08× faster |
| tan | 3 elements | 219.0 | 105.4 | 2.08× faster |
| sinh | 3 elements | 251.5 | 121.0 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,360.0 | 1,135.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,250.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 740.0 | 2.08× faster |
| integer add | 3 elements, int64 | 241.9 | 116.2 | 2.08× faster |
| cos | 3 elements | 223.6 | 107.4 | 2.08× faster |
| copy | 1,024 elements | 474.5 | 227.5 | 2.09× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,800.0 | 2.09× faster |
| Array protocol: pickle | 3 int64 elements | 4,118.6 | 1,971.5 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| diagonal | 1 × 3 | 529.0 | 253.0 | 2.09× faster |
| integer subtract | 3 elements, int64 | 240.8 | 114.8 | 2.10× faster |
| integer minimum | 3 elements, int64 | 252.2 | 120.2 | 2.10× faster |
| diagonal | 32 × 32 | 530.0 | 252.5 | 2.10× faster |
| signbit | 3 elements | 243.5 | 116.0 | 2.10× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 190.0 | 2.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.4 | 129.2 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 950.0 | 450.0 | 2.11× faster |
| isfinite | 3 elements | 245.0 | 116.0 | 2.11× faster |
| greater equal | 3 elements | 257.1 | 121.3 | 2.12× faster |
| frombuffer | 1,024 elements | 221.5 | 104.5 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,000.0 | 3,300.0 | 2.12× faster |
| arcsinh | 3 elements | 256.0 | 120.5 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,300.0 | 7,200.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| frombuffer | 3 elements | 222.5 | 104.5 | 2.13× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| integer positive | 1,024 elements, int64 | 438.4 | 205.2 | 2.14× faster |
| integer maximum | 3 elements, int64 | 241.6 | 112.9 | 2.14× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,050.0 | 7,500.0 | 2.14× faster |
| where | 1,024 elements | 1,118.1 | 522.4 | 2.14× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,850.0 | 6,000.0 | 2.14× faster |
| bitwise invert | 3 elements | 224.3 | 104.7 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 840.0 | 2.14× faster |
| arccos | 3 elements | 229.1 | 106.6 | 2.15× faster |
| invert | 3 elements | 213.5 | 99.3 | 2.15× faster |
| integer positive | 3 elements, int64 | 214.4 | 99.6 | 2.15× faster |
| integer operator.not equal | 3 elements, int64 | 265.2 | 122.9 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 374.5 | 173.4 | 2.16× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,900.0 | 5,500.0 | 2.16× faster |
| size | 1,024 elements | 197.0 | 91.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,750.0 | 6,800.0 | 2.17× faster |
| column stack | 1,024 elements | 1,714.0 | 790.0 | 2.17× faster |
| squeeze | 1 × 16 × 64 | 234.5 | 108.0 | 2.17× faster |
| isinf | 3 elements | 249.0 | 114.5 | 2.17× faster |
| bitwise not | 3 elements | 216.1 | 99.3 | 2.18× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 510.0 | 2.18× faster |
| isscalar | 1,024 elements | 530.0 | 243.5 | 2.18× faster |
| operator.floordiv | 3 elements | 263.0 | 120.6 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,850.0 | 6,800.0 | 2.18× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 5,400.0 | 2.19× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.3 | 123.0 | 2.19× faster |
| isscalar | 3 elements | 530.5 | 242.0 | 2.19× faster |
| empty like | 1,024 elements | 233.5 | 106.5 | 2.19× faster |
| positive | 3 elements | 229.4 | 104.5 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| size | 3 elements | 200.5 | 91.0 | 2.20× faster |
| sign | 3 elements | 229.5 | 104.1 | 2.20× faster |
| copy | 3 elements | 317.5 | 144.0 | 2.20× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,450.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,200.0 | 1,900.0 | 2.21× faster |
| integer operator.equal | 3 elements, int64 | 279.1 | 126.2 | 2.21× faster |
| operator.right shift | 3 elements | 265.3 | 119.7 | 2.22× faster |
| isnan | 3 elements | 259.5 | 117.0 | 2.22× faster |
| integer absolute | 3 elements, int64 | 214.9 | 96.8 | 2.22× faster |
| operator.xor | 3 elements | 267.0 | 120.2 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D vector component-wise division | pre-existing rows | 278.7 | 125.4 | 2.22× faster |
| integer operator.add | 3 elements, int64 | 270.8 | 121.8 | 2.22× faster |
| Output reuse: vecdot | 8 × 3, float64 | 690.0 | 310.0 | 2.23× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,300.0 | 2.23× faster |
| integer abs | 3 elements, int64 | 216.6 | 96.8 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,700.0 | 2,100.0 | 2.24× faster |
| operator.left shift | 3 elements | 271.0 | 121.0 | 2.24× faster |
| logical not | 3 elements | 226.0 | 100.9 | 2.24× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 1,000.0 | 2.25× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 2,110.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 520.0 | 230.0 | 2.26× faster |
| Output reuse: divide | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer operator.multiply | 3 elements, int64 | 279.9 | 123.6 | 2.26× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| 3D vector unary plus | pre-existing rows | 234.2 | 103.3 | 2.27× faster |
| sqrt | 3 elements | 212.4 | 93.6 | 2.27× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,250.0 | 550.0 | 2.27× faster |
| integer negative | 3 elements, int64 | 225.6 | 98.9 | 2.28× faster |
| split | 3 elements | 4,381.5 | 1,919.5 | 2.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| copysign | 1,024 elements | 713.5 | 311.5 | 2.29× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,700.0 | 2.29× faster |
| negative | 3 elements | 218.4 | 95.1 | 2.30× faster |
| array split | 3 elements | 4,306.0 | 1,874.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,150.0 | 500.0 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,590.0 | 690.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,150.0 | 930.0 | 2.31× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmax | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| integer operator.subtract | 3 elements, int64 | 266.6 | 115.1 | 2.32× faster |
| integer operator.less | 3 elements, int64 | 300.3 | 129.5 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| integer operator.power | 3 elements, int64 | 294.5 | 126.1 | 2.34× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,000.0 | 2.35× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,610.0 | 3,225.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| absolute | 3 elements | 220.0 | 93.0 | 2.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.positive | 1,024 elements, int64 | 458.2 | 193.4 | 2.37× faster |
| abs | 3 elements | 229.2 | 96.7 | 2.37× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| integer operator.positive | 3 elements, int64 | 233.3 | 98.2 | 2.38× faster |
| 3D vector absolute value | pre-existing rows | 233.8 | 98.4 | 2.38× faster |
| 2D vector unary plus | pre-existing rows | 234.4 | 98.4 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| searchsorted | 1,024 elements | 9,558.0 | 4,003.0 | 2.39× faster |
| arccos | 1,024 elements | 4,762.1 | 1,992.2 | 2.39× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,480.0 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 790.0 | 330.0 | 2.39× faster |
| vector norm: ord=0, axis=0 | 512 elements | 1,990.0 | 830.0 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 234.8 | 97.9 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,250.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| result type | 3 elements | 174.2 | 72.4 | 2.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 710.0 | 2.41× faster |
| integer operator.negative | 3 elements, int64 | 234.6 | 97.4 | 2.41× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,100.0 | 2.41× faster |
| arcsinh | 1,024 elements | 6,859.0 | 2,845.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| result type | 1,024 elements | 174.1 | 72.0 | 2.42× faster |
| Output reuse: round | 8 × 3, float64 | 750.0 | 310.0 | 2.42× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,920.0 | 1,200.0 | 2.43× faster |
| integer operator.less equal | 3 elements, int64 | 312.2 | 128.1 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,500.0 | 4,300.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,450.0 | 1,000.0 | 2.45× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| array equiv | 1,024 elements | 1,289.0 | 525.0 | 2.46× faster |
| Array method: min | 3 elements | 378.9 | 154.2 | 2.46× faster |
| vstack | 1,024 elements | 1,627.5 | 662.0 | 2.46× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,410.0 | 980.0 | 2.46× faster |
| integer operator.greater equal | 3 elements, int64 | 302.8 | 123.0 | 2.46× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| repeat | 1,024 elements | 1,855.0 | 750.5 | 2.47× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| integer operator.absolute | 3 elements, int64 | 236.8 | 95.5 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,250.0 | 4,100.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 750.0 | 300.0 | 2.50× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,575.0 | 630.0 | 2.50× faster |
| 3D vector negation | pre-existing rows | 235.7 | 94.0 | 2.51× faster |
| integer operator.greater | 3 elements, int64 | 304.5 | 121.1 | 2.51× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,620.0 | 640.0 | 2.53× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D vector absolute value | pre-existing rows | 235.0 | 92.3 | 2.55× faster |
| integer operator.remainder | 3 elements, int64 | 311.4 | 122.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,770.0 | 690.0 | 2.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,080.0 | 810.0 | 2.57× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,050.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,290.0 | 890.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 4,120.0 | 1,600.0 | 2.58× faster |
| bool | scalar 3 | 185.5 | 72.0 | 2.58× faster |
| Array method: prod | 3 elements | 451.0 | 175.0 | 2.58× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 480.0 | 2.58× faster |
| bool | scalar 1,024 | 186.0 | 72.0 | 2.58× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| unravel index | 3 elements | 506.0 | 195.5 | 2.59× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,100.0 | 2.59× faster |
| round.decimals | 3 elements | 1,552.5 | 598.5 | 2.59× faster |
| Array method: max | 3 elements | 388.7 | 149.6 | 2.60× faster |
| column stack | 3 elements | 1,155.0 | 444.5 | 2.60× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| shape | 1,024 elements | 182.0 | 70.0 | 2.60× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 830.0 | 2.60× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,150.0 | 2.61× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,150.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,385.0 | 2.62× faster |
| full | 1,024 elements | 702.0 | 267.5 | 2.62× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,500.0 | 4,000.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| diag | 32 elements | 967.0 | 368.0 | 2.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,815.0 | 690.0 | 2.63× faster |
| array equal | 1,024 elements | 1,078.5 | 410.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 950.0 | 2.63× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 900.0 | 2.63× faster |
| 2D vector negation | pre-existing rows | 242.8 | 92.1 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 700.0 | 2.64× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: not equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| unravel index | 1,024 elements | 1,816.0 | 685.5 | 2.65× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,599.5 | 4,000.0 | 2.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.0 | 460.0 | 2.65× faster |
| squared distance | 1,024 elements | 1,269.1 | 477.5 | 2.66× faster |
| around.decimals | 3 elements | 1,574.0 | 591.5 | 2.66× faster |
| Arguments: unique equal nan | 512 elements | 7,359.9 | 2,760.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,400.0 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 300.0 | 2.67× faster |
| nonzero | 3 elements | 412.5 | 154.5 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,100.0 | 2.68× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,100.0 | 2.68× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,130.0 | 420.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,084.9 | 6,350.0 | 2.69× faster |
| divmod | 3 elements | 571.5 | 212.4 | 2.69× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| shape | 3 elements | 188.5 | 69.5 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,945.0 | 1,445.0 | 2.73× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,650.0 | 1,700.0 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,550.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 3,825.0 | 2.75× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 4,100.0 | 2.76× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,400.0 | 4,850.0 | 2.76× faster |
| ones | 1,024 elements | 785.1 | 283.9 | 2.77× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 3,900.0 | 2.77× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 650.0 | 2.77× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: sum | 512 × 3, float64 | 4,765.0 | 1,710.0 | 2.79× faster |
| reshape | 1,024 elements | 512.0 | 183.5 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,300.0 | 2.79× faster |
| sinh | 1,024 elements | 6,421.0 | 2,298.0 | 2.79× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,540.0 | 550.0 | 2.80× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,300.0 | 2.80× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,450.0 | 5,500.0 | 2.81× faster |
| Output reuse: stack | 8 × 3, float64 | 1,660.0 | 590.0 | 2.81× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 4,000.0 | 2.83× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 290.0 | 2.83× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,800.0 | 2,400.0 | 2.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,050.0 | 4,250.0 | 2.84× faster |
| transpose | 16 × 64 | 308.5 | 108.5 | 2.84× faster |
| count nonzero | 3 elements | 219.0 | 77.0 | 2.84× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| outer | 1,024 elements | 6,457.5 | 2,261.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: interp period | 512 elements | 9,515.0 | 3,330.0 | 2.86× faster |
| Array method: any | 3 elements | 709.0 | 248.0 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.5 | 102.5 | 2.86× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 780.0 | 2.87× faster |
| nanmax | 1,024 elements, finite/NaN | 1,763.5 | 613.5 | 2.87× faster |
| clip | 1,024 elements | 1,721.3 | 598.2 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| stack | 1,024 elements | 1,784.9 | 619.5 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| nanmin | 1,024 elements, finite/NaN | 1,782.0 | 616.0 | 2.89× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,750.0 | 950.0 | 2.89× faster |
| Output reuse: clip | 8 × 3, float64 | 1,420.0 | 490.0 | 2.90× faster |
| transpose | 1 × 3 | 314.5 | 108.5 | 2.90× faster |
| full like | 1,024 elements | 859.5 | 296.5 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 5,500.0 | 2.91× faster |
| Array protocol: iter | 3 int64 elements | 436.6 | 149.8 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,350.0 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| nonzero | 1,024 elements | 2,285.5 | 782.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,280.0 | 780.0 | 2.92× faster |
| diag | 3 elements | 749.0 | 256.0 | 2.93× faster |
| random.randint | 1,024 elements | 8,738.0 | 2,985.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,200.0 | 2.93× faster |
| int64 | scalar 1,024 | 212.0 | 72.0 | 2.94× faster |
| vstack | 3 elements | 1,296.5 | 440.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 640.0 | 2.95× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,500.0 | 2,200.0 | 2.95× faster |
| all | 1,024 elements | 1,336.0 | 450.2 | 2.97× faster |
| array equiv | 3 elements | 1,044.0 | 351.5 | 2.97× faster |
| eye | 32 × 32 | 1,024.5 | 343.5 | 2.98× faster |
| isneginf | 1,024 elements | 1,109.0 | 371.0 | 2.99× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,699.5 | 900.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.0 | 5,000.0 | 3.01× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 2,150.0 | 3.02× faster |
| Output reuse: std | 512 × 3, float64 | 14,760.0 | 4,875.0 | 3.03× faster |
| intp | scalar 1,024 | 216.5 | 71.5 | 3.03× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,940.0 | 640.0 | 3.03× faster |
| linspace: dtype=float64 | 512 samples | 3,280.0 | 1,080.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,400.0 | 3.04× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,100.0 | 690.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,700.0 | 2,200.0 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,951.5 | 7,192.6 | 3.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,745.0 | 3,190.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,110.0 | 690.0 | 3.06× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,350.0 | 3.06× faster |
| eye | 2 × 2 | 751.5 | 245.0 | 3.07× faster |
| intp | scalar 3 | 218.0 | 71.0 | 3.07× faster |
| random.rand | 3 elements | 391.5 | 127.5 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| Array protocol: iter | 1,024 int64 elements | 22,790.0 | 7,400.4 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| Array protocol: repr | 1,024 int64 elements | 17,651.0 | 5,722.3 | 3.08× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,400.0 | 6,600.0 | 3.09× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 6,500.0 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,450.0 | 2,400.0 | 3.10× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 488.9 | 157.1 | 3.11× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,200.0 | 5,200.0 | 3.12× faster |
| sort | 3 elements, non-monotonic | 563.0 | 180.5 | 3.12× faster |
| Array method: sum | 1,024 elements | 523.3 | 167.6 | 3.12× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 595.0 | 190.0 | 3.13× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,755.0 | 4,710.0 | 3.13× faster |
| int64 | scalar 3 | 222.5 | 71.0 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| flatnonzero | 1,024 elements | 2,650.0 | 844.0 | 3.14× faster |
| Arguments: index range | 8 × 3, float64 | 1,445.0 | 460.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| positive | 1,024 elements | 639.1 | 203.3 | 3.14× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 690.0 | 3.14× faster |
| reshape | 3 elements | 533.5 | 169.5 | 3.15× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,040.0 | 330.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| frombuffer.offset | 3 elements | 414.0 | 131.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,450.0 | 5,200.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,905.0 | 4,695.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,200.0 | 3.18× faster |
| diff | 1,024 elements | 1,651.5 | 518.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 470.0 | 3.19× faster |
| round | 1,024 elements | 885.0 | 277.3 | 3.19× faster |
| stack | 3 elements | 1,319.2 | 412.3 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 240.0 | 3.21× faster |
| trace | 32 × 32 | 745.5 | 232.0 | 3.21× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,930.0 | 600.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,260.0 | 700.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.0 | 750.0 | 3.24× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 800.0 | 3.25× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 514.1 | 158.1 | 3.25× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 500.4 | 153.5 | 3.26× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 320.0 | 3.28× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 3D vector addition | indexed row, tuple as left operand | 521.8 | 158.7 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 850.0 | 3.29× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,045.0 | 620.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| array equal | 3 elements | 882.0 | 267.0 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 800.0 | 3.31× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 540.0 | 3.31× faster |
| matmul | 3 elements | 491.0 | 147.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 540.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| fliplr | 3 elements | 273.5 | 82.0 | 3.34× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,780.0 | 4,710.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,700.0 | 1,400.0 | 3.36× faster |
| around | 1,024 elements | 920.5 | 274.0 | 3.36× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,250.0 | 3.36× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,100.0 | 3.36× faster |
| linspace: dtype=int64 | 512 samples | 3,905.0 | 1,160.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,434.2 | 1,314.7 | 3.37× faster |
| fliplr | 1,024 elements | 275.0 | 81.5 | 3.37× faster |
| matmul | 1,024 elements | 932.3 | 275.9 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 512.9 | 151.2 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| Arguments: full like shape | 8 × 3, float64 | 850.0 | 250.0 | 3.40× faster |
| trace | 1 × 3 | 750.5 | 220.5 | 3.40× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| distance | 1,024 elements | 1,726.2 | 504.8 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 504.3 | 147.3 | 3.42× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 6,350.0 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| Output reuse: mean | 512 × 3, float64 | 5,910.0 | 1,710.0 | 3.46× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,500.0 | 1,300.0 | 3.46× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 6,400.0 | 3.47× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 534.9 | 153.9 | 3.48× faster |
| flatnonzero | 3 elements | 745.5 | 214.0 | 3.48× faster |
| ix  | 1,024 elements | 1,668.9 | 479.0 | 3.48× faster |
| Array method: sum | 3 elements | 368.1 | 105.5 | 3.49× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 553.9 | 158.6 | 3.49× faster |
| 2D vector addition | indexed row, tuple as right operand | 530.1 | 151.7 | 3.49× faster |
| 2D vector addition | indexed row, tuple as left operand | 533.6 | 152.5 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| Output reuse: argmin | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 515.7 | 147.3 | 3.50× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 527.0 | 150.4 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 523.6 | 148.3 | 3.53× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,120.0 | 590.0 | 3.59× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| ones like | 1,024 elements | 1,003.0 | 278.5 | 3.60× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 740.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 537.3 | 148.7 | 3.61× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,150.0 | 1,700.0 | 3.62× faster |
| where | 3 elements | 485.3 | 134.1 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,050.0 | 3.62× faster |
| frombuffer.offset | 1,024 elements | 409.5 | 113.0 | 3.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 800.0 | 3.62× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| ix  | 3 elements | 1,670.3 | 460.6 | 3.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 546.3 | 149.5 | 3.65× faster |
| Array method: any | 1,024 elements | 848.0 | 232.0 | 3.66× faster |
| 2D vector addition | existing row, tuple as left operand | 424.2 | 116.0 | 3.66× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 424.6 | 116.1 | 3.66× faster |
| 3D vector addition | indexed row, tuple as right operand | 547.0 | 149.4 | 3.66× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,200.0 | 600.0 | 3.67× faster |
| isposinf | 1,024 elements | 1,365.0 | 371.5 | 3.67× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 427.8 | 116.3 | 3.68× faster |
| linspace: dtype=bool | 512 samples | 3,570.0 | 970.0 | 3.68× faster |
| hstack | 1,024 elements | 1,390.3 | 377.6 | 3.68× faster |
| moveaxis | 1 × 3 | 2,049.0 | 555.0 | 3.69× faster |
| broadcast arrays | 1,024 elements | 934.5 | 253.0 | 3.69× faster |
| moveaxis | 16 × 64 | 2,053.5 | 555.5 | 3.70× faster |
| linspace: retstep=True | 512 samples | 3,070.0 | 830.0 | 3.70× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,035.0 | 1,360.0 | 3.70× faster |
| 2D vector subtraction | existing row, tuple as left operand | 456.2 | 123.1 | 3.71× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,030.0 | 1,355.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| operator.matmul | 1,024 elements | 921.5 | 248.0 | 3.72× faster |
| broadcast arrays | 3 elements | 944.5 | 254.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: radians | 512 × 3, float64 | 1,680.0 | 450.0 | 3.73× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,780.0 | 475.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| integer divide | 3 elements, int64 | 517.0 | 137.8 | 3.75× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,735.0 | 1,260.0 | 3.76× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 454.1 | 120.8 | 3.76× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,740.0 | 1,260.0 | 3.76× faster |
| integer true divide | 3 elements, int64 | 520.9 | 138.2 | 3.77× faster |
| vecdot | 3 elements | 424.5 | 112.5 | 3.77× faster |
| meshgrid | two 32-element vectors | 7,838.5 | 2,069.5 | 3.79× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 950.0 | 3.79× faster |
| diff | 3 elements | 1,360.0 | 358.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,890.0 | 1,550.0 | 3.80× faster |
| 2D vector addition | existing row, tuple as right operand | 427.5 | 112.4 | 3.80× faster |
| ravel multi index | 3 elements | 615.0 | 160.5 | 3.83× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 1,000.0 | 3.85× faster |
| 3D vector addition | existing row, tuple as left operand | 445.7 | 115.6 | 3.86× faster |
| inner | 1,024 elements | 887.0 | 230.0 | 3.86× faster |
| radians | 1,024 elements | 1,250.1 | 323.9 | 3.86× faster |
| dot | 1,024 elements | 833.8 | 216.0 | 3.86× faster |
| deg2rad | 1,024 elements | 1,244.3 | 322.1 | 3.86× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,855.0 | 480.0 | 3.86× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 1,600.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| identity | 32 × 32 | 1,417.0 | 365.5 | 3.88× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,280.0 | 330.0 | 3.88× faster |
| 2D vector subtraction | existing row, tuple as right operand | 433.2 | 111.6 | 3.88× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,360.0 | 350.0 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,980.0 | 2,310.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| broadcast shapes | 1,024 elements | 887.5 | 228.0 | 3.89× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Output reuse: amax | 512 × 3, float64 | 8,475.0 | 2,160.0 | 3.92× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,375.0 | 350.0 | 3.93× faster |
| 3D vector addition | existing row, tuple as right operand | 443.3 | 112.2 | 3.95× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 467.1 | 118.2 | 3.95× faster |
| broadcast shapes | 3 elements | 900.5 | 227.5 | 3.96× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 453.8 | 114.6 | 3.96× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,160.0 | 4,080.0 | 3.96× faster |
| Arguments: searchsorted right | 8 elements | 755.0 | 190.0 | 3.97× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,835.0 | 710.0 | 3.99× faster |
| integer operator.true divide | 3 elements, int64 | 568.6 | 142.2 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| rollaxis | 16 × 64 | 503.5 | 125.0 | 4.03× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 475.3 | 117.8 | 4.03× faster |
| squared length | 1,024 elements | 825.8 | 204.4 | 4.04× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,000.0 | 990.0 | 4.04× faster |
| Array method: all | 3 elements | 611.7 | 151.1 | 4.05× faster |
| zeros like: dtype=bool | 8 elements | 770.0 | 190.0 | 4.05× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,650.0 | 900.0 | 4.06× faster |
| integer operator.matmul | 3 elements, int64 | 532.2 | 131.0 | 4.06× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 445.8 | 109.5 | 4.07× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,989.9 | 980.0 | 4.07× faster |
| Output reuse: var | 512 × 3, float64 | 14,205.0 | 3,480.0 | 4.08× faster |
| take | 3 elements | 658.5 | 160.5 | 4.10× faster |
| 3D vector subtraction | existing row, tuple as right operand | 485.0 | 118.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| rollaxis | 1 × 3 | 512.5 | 124.5 | 4.12× faster |
| 3D vector subtraction | existing row, tuple as left operand | 474.8 | 114.3 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 463.4 | 109.8 | 4.22× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,985.0 | 7,340.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| unique: return index | 512 elements | 8,580.0 | 2,030.0 | 4.23× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 3,900.0 | 4.23× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| identity | 2 × 2 | 1,125.5 | 265.0 | 4.25× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,030.0 | 1,650.0 | 4.26× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 3,030.0 | 710.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 540.0 | 4.28× faster |
| Arguments: var correction | 512 × 3, float64 | 14,350.0 | 3,350.0 | 4.28× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,300.0 | 770.0 | 4.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,360.0 | 3,330.0 | 4.31× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 340.0 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 180.0 | 4.33× faster |
| operator.matmul | 3 elements | 466.0 | 107.0 | 4.36× faster |
| cumsum | 1,024 elements | 4,423.5 | 1,013.0 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| std | 1,024 elements | 5,877.0 | 1,341.5 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,385.0 | 6,000.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,805.0 | 6,980.0 | 4.41× faster |
| 2D vector cross product | pre-existing rows | 333.7 | 75.3 | 4.43× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 900.0 | 4.44× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 3,800.0 | 4.45× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 640.0 | 4.45× faster |
| Output reuse: prod | 512 × 3, float64 | 4,295.0 | 960.0 | 4.47× faster |
| expand dims | 1,024 elements | 1,191.5 | 266.0 | 4.48× faster |
| argwhere | 1,024 elements | 3,476.0 | 773.5 | 4.49× faster |
| zeros like: dtype=bool | 512 elements | 855.0 | 190.0 | 4.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,210.0 | 3,370.0 | 4.51× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,680.0 | 370.0 | 4.54× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 800.0 | 4.56× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,700.0 | 1,030.0 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,105.0 | 5,940.0 | 4.56× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,470.0 | 540.0 | 4.57× faster |
| broadcast to | 1,024 elements | 1,615.0 | 351.0 | 4.60× faster |
| 3D vector dot product | pre-existing rows | 356.8 | 77.5 | 4.60× faster |
| 2D vector dot product | pre-existing rows | 354.6 | 77.0 | 4.61× faster |
| full like | 3 elements | 626.5 | 136.0 | 4.61× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 360.0 | 4.64× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| broadcast to | 3 elements | 1,616.5 | 347.5 | 4.65× faster |
| full | 3 elements | 482.0 | 103.0 | 4.68× faster |
| degrees | 1,024 elements | 1,186.0 | 251.7 | 4.71× faster |
| rad2deg | 1,024 elements | 1,248.1 | 263.8 | 4.73× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,150.0 | 2,350.0 | 4.74× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,580.0 | 965.0 | 4.75× faster |
| inner | 3 elements | 434.0 | 91.0 | 4.77× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 200.0 | 4.80× faster |
| interp.unordered | 3 elements | 552.5 | 115.0 | 4.80× faster |
| repeat | 3 elements | 642.5 | 133.5 | 4.81× faster |
| dot | 3 elements | 355.2 | 73.7 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| array | 1,024 elements | 19,427.0 | 4,022.1 | 4.83× faster |
| linalg.det | 32 × 32 | 6,268.5 | 1,297.7 | 4.83× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,875.0 | 5,320.0 | 4.86× faster |
| Output reuse: logical xor | 8 × 3, float64 | 985.0 | 200.0 | 4.92× faster |
| interp | 3 elements | 559.5 | 112.5 | 4.97× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,690.0 | 940.0 | 4.99× faster |
| zeros like: dtype=float | 512 elements | 1,000.0 | 200.0 | 5.00× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,950.0 | 590.0 | 5.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| Array method: mean | 1,024 elements | 1,601.0 | 318.0 | 5.03× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,765.0 | 5,510.0 | 5.04× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,765.0 | 350.0 | 5.04× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,800.0 | 5,505.0 | 5.05× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,955.0 | 980.0 | 5.06× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 170.0 | 5.06× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 205.0 | 5.07× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,455.0 | 680.0 | 5.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,705.0 | 5,030.0 | 5.11× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 370.0 | 5.14× faster |
| meshgrid | two 3-element vectors | 7,313.0 | 1,424.0 | 5.14× faster |
| determinant | 32 × 32 | 6,560.1 | 1,276.1 | 5.14× faster |
| cross | 1,024 × 3 | 16,297.0 | 3,145.8 | 5.18× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,770.0 | 340.0 | 5.21× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,970.0 | 5,550.0 | 5.22× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,980.0 | 5,540.0 | 5.23× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,265.0 | 5,000.0 | 5.25× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,990.0 | 1,710.0 | 5.26× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,560.0 | 485.0 | 5.28× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,550.0 | 5,010.0 | 5.30× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,280.0 | 240.0 | 5.33× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,735.0 | 510.0 | 5.36× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,710.0 | 500.0 | 5.42× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,550.0 | 5.47× faster |
| Array method: mean | 3 elements | 1,372.5 | 250.0 | 5.49× faster |
| Array protocol: contains | 1,024 int64 elements | 1,182.6 | 214.9 | 5.50× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,520.0 | 1,725.0 | 5.52× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,960.0 | 1,260.0 | 5.52× faster |
| squared length | 3 elements | 387.7 | 70.0 | 5.54× faster |
| expand dims | 3 elements | 1,499.0 | 268.0 | 5.59× faster |
| hstack | 3 elements | 945.0 | 167.2 | 5.65× faster |
| 3D vector squared length | pre-existing rows | 410.0 | 72.5 | 5.66× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,800.0 | 2,960.0 | 5.68× faster |
| Output reuse: prod | 8 × 3, float64 | 1,260.0 | 220.0 | 5.73× faster |
| 2D vector squared length | pre-existing rows | 404.9 | 70.6 | 5.74× faster |
| Arguments: unique options | 512 elements | 16,595.0 | 2,890.0 | 5.74× faster |
| Output reuse: amax | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| ones | 3 elements | 541.1 | 93.4 | 5.79× faster |
| diagflat | 32 elements | 2,499.0 | 431.0 | 5.80× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,090.0 | 1,740.0 | 5.80× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,370.0 | 1,780.0 | 5.83× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,110.0 | 1,730.0 | 5.84× faster |
| isclose | 1,024 elements | 10,211.0 | 1,745.5 | 5.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,390.0 | 2,270.0 | 5.90× faster |
| unique: return index | 8 elements | 2,775.0 | 470.0 | 5.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,920.0 | 325.0 | 5.91× faster |
| ravel multi index | 1,024 elements | 3,740.5 | 630.5 | 5.93× faster |
| Output reuse: all | 8 × 3, float64 | 1,280.0 | 215.0 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| Output reuse: amin | 8 × 3, float64 | 1,395.0 | 230.0 | 6.07× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 280.0 | 6.07× faster |
| nansum | 1,024 elements, finite/NaN | 4,369.0 | 712.0 | 6.14× faster |
| linspace: dtype=int64 | 8 samples | 3,260.0 | 530.0 | 6.15× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,050.0 | 170.0 | 6.18× faster |
| zeros like | 1,024 elements | 929.2 | 150.3 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 500.0 | 6.20× faster |
| around | 3 elements | 734.0 | 115.5 | 6.35× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,220.0 | 810.0 | 6.44× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,290.0 | 200.0 | 6.45× faster |
| argmax | 3 elements | 764.5 | 118.5 | 6.45× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 440.0 | 6.48× faster |
| random.uniform | 3 elements | 1,076.5 | 166.0 | 6.48× faster |
| sum | 1,024 elements | 1,175.3 | 180.8 | 6.50× faster |
| argmin | 3 elements | 764.0 | 117.5 | 6.50× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 1,100.0 | 6.55× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,250.0 | 1,100.0 | 6.59× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| ones like | 3 elements | 772.0 | 113.5 | 6.80× faster |
| outer | 3 elements | 1,075.5 | 158.0 | 6.81× faster |
| round | 3 elements | 688.5 | 100.4 | 6.86× faster |
| linspace: retstep=True | 8 samples | 2,610.0 | 380.0 | 6.87× faster |
| linspace | 1,024 elements | 3,283.7 | 477.2 | 6.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 1,000.0 | 6.90× faster |
| linspace: dtype=bool | 8 samples | 3,050.0 | 440.0 | 6.93× faster |
| allclose | 1,024 elements | 11,460.5 | 1,641.0 | 6.98× faster |
| Arguments: interp period | 8 elements | 5,685.0 | 810.0 | 7.02× faster |
| searchsorted | 3 elements | 651.5 | 92.5 | 7.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,750.0 | 1,100.0 | 7.05× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,270.0 | 180.0 | 7.06× faster |
| argsort | 3 elements, non-monotonic | 925.0 | 129.5 | 7.14× faster |
| tile | 1,024 elements | 2,244.0 | 314.0 | 7.15× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,295.0 | 1,720.0 | 7.15× faster |
| fabs | 1,024 elements | 2,132.0 | 298.0 | 7.15× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,290.0 | 180.0 | 7.17× faster |
| linspace: endpoint=False | 8 samples | 2,440.0 | 340.0 | 7.18× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| diagflat | 3 elements | 2,238.5 | 309.5 | 7.23× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,250.0 | 1,000.0 | 7.25× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,780.0 | 245.0 | 7.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,395.0 | 190.0 | 7.34× faster |
| interp.unordered | 1,024 elements | 41,499.0 | 5,568.0 | 7.45× faster |
| zeros like | 3 elements | 719.6 | 96.1 | 7.49× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,780.0 | 230.0 | 7.74× faster |
| any | 3 elements | 1,198.5 | 153.0 | 7.83× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 390.0 | 7.87× faster |
| isneginf | 3 elements | 906.5 | 114.0 | 7.95× faster |
| cumsum | 3 elements | 1,025.0 | 128.0 | 8.01× faster |
| cumprod | 3 elements | 1,005.1 | 124.1 | 8.10× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| prod | 3 elements | 987.5 | 121.5 | 8.13× faster |
| 2D vector squared distance | pre-existing rows | 611.1 | 75.1 | 8.14× faster |
| 3D vector squared distance | pre-existing rows | 613.2 | 75.0 | 8.18× faster |
| amax | 3 elements | 915.3 | 109.9 | 8.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,835.0 | 220.0 | 8.34× faster |
| ptp | 3 elements | 1,381.5 | 165.5 | 8.35× faster |
| squared distance | 3 elements | 621.4 | 73.8 | 8.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,820.0 | 210.0 | 8.67× faster |
| sum | 3 elements | 955.6 | 109.5 | 8.73× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| any | 1,024 elements | 1,365.5 | 154.5 | 8.84× faster |
| mean | 1,024 elements | 1,907.0 | 214.0 | 8.91× faster |
| isposinf | 3 elements | 1,034.0 | 115.0 | 8.99× faster |
| amin | 3 elements | 966.6 | 107.5 | 8.99× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,350.0 | 700.0 | 9.07× faster |
| linalg.norm | 3 elements | 742.9 | 81.6 | 9.10× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,280.0 | 250.0 | 9.12× faster |
| clip | 3 elements | 1,387.0 | 151.6 | 9.15× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,305.0 | 250.0 | 9.22× faster |
| indices | 2 × 2 | 1,720.5 | 186.0 | 9.25× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 700.0 | 9.29× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 520.0 | 9.40× faster |
| 3D vector length (norm) | pre-existing rows | 782.4 | 83.1 | 9.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 170.0 | 9.65× faster |
| interp.periodic | 3 elements | 5,687.0 | 586.5 | 9.70× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 240.0 | 9.79× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 700.0 | 9.86× faster |
| 2D vector length (norm) | pre-existing rows | 783.5 | 79.3 | 9.88× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,490.0 | 855.0 | 9.93× faster |
| roll | 1,024 elements | 4,597.5 | 458.5 | 10.03× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,050.0 | 600.0 | 10.08× faster |
| all | 3 elements | 1,131.0 | 112.1 | 10.09× faster |
| distance | 3 elements | 1,043.3 | 103.2 | 10.11× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| Output reuse: all | 512 × 3, float64 | 5,025.0 | 480.0 | 10.47× faster |
| 2D vector distance | pre-existing rows | 1,076.3 | 102.7 | 10.48× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| 3D vector distance | pre-existing rows | 1,093.3 | 103.5 | 10.56× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 650.0 | 10.62× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,970.0 | 180.0 | 10.94× faster |
| linalg.det | 3 × 3 | 1,461.5 | 128.7 | 11.36× faster |
| determinant | 3 × 3 | 1,561.5 | 135.8 | 11.50× faster |
| mean | 3 elements | 1,718.0 | 148.5 | 11.57× faster |
| Output reuse: std | 8 × 3, float64 | 5,480.0 | 460.0 | 11.91× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,745.0 | 230.0 | 11.93× faster |
| nansum | 3 elements, finite/NaN | 2,442.5 | 204.5 | 11.94× faster |
| linspace | 3 elements | 2,456.0 | 203.1 | 12.09× faster |
| Output reuse: var | 8 × 3, float64 | 5,200.0 | 430.0 | 12.09× faster |
| normalize | 3 elements | 1,154.9 | 94.2 | 12.26× faster |
| unique: axis=0, return counts | 512 × 2 | 135,325.0 | 11,025.0 | 12.27× faster |
| 3D vector normalization | pre-existing rows | 1,171.9 | 92.2 | 12.71× faster |
| unique: return counts | 8 elements | 5,095.0 | 400.0 | 12.74× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,735.0 | 11,325.0 | 13.13× faster |
| Arguments: unique equal nan | 8 elements | 5,005.0 | 380.0 | 13.17× faster |
| unique: axis=0, return index | 512 × 2 | 140,339.9 | 10,580.0 | 13.26× faster |
| 2D vector normalization | pre-existing rows | 1,223.5 | 91.0 | 13.45× faster |
| random.randint | 3 elements | 2,717.0 | 202.0 | 13.45× faster |
| argwhere | 3 elements | 1,582.7 | 117.2 | 13.50× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,870.0 | 575.0 | 13.69× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,775.0 | 620.0 | 14.15× faster |
| roll | 3 elements | 4,228.0 | 294.0 | 14.38× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,330.0 | 370.0 | 14.41× faster |
| tile | 3 elements | 1,980.5 | 133.0 | 14.89× faster |
| Arguments: unique options | 8 elements | 8,725.0 | 580.0 | 15.04× faster |
| nanmax | 3 elements, finite/NaN | 1,667.0 | 110.0 | 15.15× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,650.0 | 370.0 | 15.27× faster |
| Arguments: var correction | 8 × 3, float64 | 5,360.0 | 350.0 | 15.31× faster |
| Array protocol: contains | 3 int64 elements | 1,049.1 | 65.7 | 15.97× faster |
| nanmin | 3 elements, finite/NaN | 1,726.0 | 107.5 | 16.06× faster |
| Arguments: std correction | 8 × 3, float64 | 5,620.0 | 350.0 | 16.06× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,600.0 | 340.0 | 16.47× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,344.9 | 11,460.0 | 16.78× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,320.0 | 310.0 | 17.16× faster |
| unique | 3 elements | 4,900.0 | 220.5 | 22.22× faster |
| std | 3 elements | 5,153.5 | 197.0 | 26.16× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,535.0 | 680.0 | 28.73× faster |
| unique: axis=0, return index | 8 × 2 | 15,820.0 | 510.0 | 31.02× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,835.0 | 700.0 | 31.19× faster |
| isclose | 3 elements | 8,424.0 | 250.0 | 33.70× faster |
| unique: axis=0, return counts | 8 × 2 | 18,040.0 | 530.0 | 34.04× faster |
| allclose | 3 elements | 9,555.5 | 144.0 | 66.36× faster |
| 3D vector cross product | pre-existing rows | 11,137.0 | 94.8 | 117.48× faster |
| cross | 3 elements | 11,189.5 | 94.3 | 118.66× faster |
| Array protocol: repr | 3 int64 elements | 13,545.0 | 106.7 | 126.94× faster |
| coplanar | 4 points | 13,509.5 | 52.5 | 257.32× faster |
| coplanar | 1,024 points | 693,277.9 | 1,020.0 | 679.68× faster |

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
