# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 12:06 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1971/1997**
Median nvarray vs NumPy: **2.13× faster** · Average nvarray vs NumPy: **3.59× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 421.0 | 802.0 | 1.90× slower |
| fmin **NumPy wins** | 1,024 elements | 460.0 | 833.5 | 1.81× slower |
| Array method: max **NumPy wins** | 1,024 elements | 476.4 | 852.4 | 1.79× slower |
| fmax **NumPy wins** | 1,024 elements | 469.0 | 834.5 | 1.78× slower |
| Array method: min **NumPy wins** | 1,024 elements | 477.6 | 839.3 | 1.76× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,214.7 | 2,043.3 | 1.68× slower |
| maximum **NumPy wins** | 1,024 elements | 443.6 | 678.2 | 1.53× slower |
| divide **NumPy wins** | 1,024 elements | 453.4 | 684.7 | 1.51× slower |
| minimum **NumPy wins** | 1,024 elements | 441.6 | 644.1 | 1.46× slower |
| true divide **NumPy wins** | 1,024 elements | 460.2 | 648.4 | 1.41× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,448.4 | 2,032.4 | 1.40× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 830.0 | 1,080.0 | 1.30× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 840.0 | 1,090.0 | 1.30× slower |
| ptp **NumPy wins** | 1,024 elements | 1,588.5 | 2,058.5 | 1.30× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 840.0 | 1,080.0 | 1.29× slower |
| sqrt **NumPy wins** | 1,024 elements | 577.1 | 704.6 | 1.22× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 840.0 | 1,020.0 | 1.21× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 850.0 | 1,025.0 | 1.21× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 56.7 | 1.06× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 56.4 | 1.06× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 69.5 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 67.0 | 68.5 | 1.02× slower |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 9,000.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist | 3 elements | 128.4 | 127.7 | 1.01× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 960.0 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 8,900.0 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,350.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 9,200.0 | 1.02× faster |
| sqrt out | 512 elements | 470.0 | 460.0 | 1.02× faster |
| Output reuse: power | 512 × 3, float64 | 10,130.0 | 9,710.0 | 1.04× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,114.0 | 83,386.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 15,965.0 | 15,157.0 | 1.05× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 8,500.0 | 1.06× faster |
| Array method: tobytes | 1,024 elements | 214.8 | 202.6 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 73,825.5 | 69,458.0 | 1.06× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,150.0 | 8,600.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,600.0 | 1.07× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,500.0 | 1.08× faster |
| Array method: tolist.rows | 3 × 3 float64 | 221.0 | 203.0 | 1.09× faster |
| Array method: transpose | 3 elements | 183.0 | 168.0 | 1.09× faster |
| sign | 1,024 elements | 701.8 | 637.8 | 1.10× faster |
| Array method: transpose | 1,024 elements | 183.0 | 166.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.2 | 87.0 | 1.11× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,700.0 | 1.11× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,700.0 | 1.11× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,275.0 | 6,530.0 | 1.11× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 420.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,350.0 | 8,350.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,776.0 | 52,248.5 | 1.12× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,100.0 | 1,860.0 | 1.13× faster |
| bincount | 1,024 elements | 1,259.0 | 1,115.0 | 1.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 2,650.0 | 1.13× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 8,300.0 | 1.13× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 415.0 | 1.13× faster |
| Array protocol: reversed | 3 int64 elements | 279.7 | 245.3 | 1.14× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,010.0 | 11,395.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 8,300.0 | 1.14× faster |
| Output reuse: isfinite | 512 × 3, float64 | 435.0 | 380.0 | 1.14× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 810.0 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 8,700.0 | 1.15× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,210.0 | 11,490.0 | 1.15× faster |
| Output reuse: rint | 512 × 3, float64 | 460.0 | 400.0 | 1.15× faster |
| Output reuse: maximum | 512 × 3, float64 | 840.0 | 730.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 2,450.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 76,440.0 | 65,406.0 | 1.17× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,250.0 | 11,310.0 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,300.0 | 1.17× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 730.0 | 1.18× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| Output reuse: isinf | 512 × 3, float64 | 450.0 | 380.0 | 1.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,400.0 | 10,449.5 | 1.19× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,400.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,200.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 2,600.0 | 1.19× faster |
| right shift | 1,024 elements | 539.1 | 451.1 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 750.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 500.0 | 1.20× faster |
| interp | 1,024 elements | 3,502.0 | 2,905.5 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 9,110.0 | 1.21× faster |
| fromiter | 1,024 elements | 13,490.5 | 11,110.5 | 1.21× faster |
| zeros | 1,024 elements | 212.1 | 174.3 | 1.22× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 147.5 | 121.0 | 1.22× faster |
| logical and | 1,024 elements | 792.6 | 648.7 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 2,600.0 | 1.23× faster |
| Arguments: asarray copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Arguments: fromiter count | 512 Python integers | 6,970.0 | 5,660.0 | 1.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 9,800.0 | 1.23× faster |
| Array method: reshape | 1,024 elements | 176.4 | 142.3 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 395.0 | 1.24× faster |
| Array method: prod | 1,024 elements | 1,670.0 | 1,342.0 | 1.24× faster |
| power | 1,024 elements | 6,815.8 | 5,453.8 | 1.25× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 800.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,600.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 400.0 | 1.25× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 790.0 | 1.25× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,400.0 | 7,500.0 | 1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,045.0 | 830.0 | 1.26× faster |
| pow | 1,024 elements | 7,176.2 | 5,686.4 | 1.26× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,635.0 | 20,220.0 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,600.0 | 1.27× faster |
| Array method: ravel | 3 elements | 119.6 | 94.0 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,730.0 | 20,220.0 | 1.27× faster |
| empty | 1,024 elements | 140.9 | 110.6 | 1.27× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,100.0 | 4,000.0 | 1.27× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 400.0 | 1.27× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 10,000.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 114.6 | 89.2 | 1.28× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 9,800.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| subtract | 1,024 elements | 431.4 | 334.9 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,350.0 | 2,600.0 | 1.29× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 2,600.0 | 1.29× faster |
| amin | 1,024 elements | 1,077.3 | 834.8 | 1.29× faster |
| add | 1,024 elements | 437.3 | 338.8 | 1.29× faster |
| trunc | 1,024 elements | 394.0 | 305.0 | 1.29× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,550.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 223.5 | 171.7 | 1.30× faster |
| amax | 1,024 elements | 1,061.7 | 814.1 | 1.30× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,300.0 | 1.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,785.0 | 21,265.0 | 1.31× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| operator.right shift | 1,024 elements | 593.0 | 452.8 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,850.0 | 21,250.0 | 1.31× faster |
| nvarray | 1,024 elements | 203.1 | 154.6 | 1.31× faster |
| rint | 1,024 elements | 376.5 | 286.5 | 1.31× faster |
| arange | 1,024 elements | 614.5 | 467.4 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 4,100.0 | 1.32× faster |
| ceil | 1,024 elements | 381.4 | 289.0 | 1.32× faster |
| exp | 1,024 elements | 3,201.5 | 2,424.0 | 1.32× faster |
| squeeze | 1 × 3 | 230.0 | 174.0 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 940.0 | 710.0 | 1.32× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 965.0 | 1.33× faster |
| unique | 1,024 elements | 8,260.3 | 6,210.1 | 1.33× faster |
| concatenate | 3 elements | 393.0 | 295.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 450.0 | 1.33× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,650.0 | 1.33× faster |
| integer negative | 1,024 elements, int64 | 356.2 | 267.1 | 1.33× faster |
| isfinite | 1,024 elements | 353.5 | 265.0 | 1.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,060.0 | 20,245.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,180.0 | 20,230.0 | 1.34× faster |
| arctan | 1,024 elements | 3,440.5 | 2,554.0 | 1.35× faster |
| square | 1,024 elements | 402.5 | 298.0 | 1.35× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,300.0 | 9,100.0 | 1.35× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,387.2 | 1,024.2 | 1.35× faster |
| floor | 1,024 elements | 374.8 | 276.3 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 700.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,460.0 | 20,220.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,500.0 | 1.36× faster |
| Output reuse: divmod | 8 × 3, float64 | 830.0 | 610.0 | 1.36× faster |
| integer floor divide | 1,024 elements, int64 | 1,181.9 | 867.1 | 1.36× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| Output reuse: radians | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| multiply | 1,024 elements | 463.8 | 339.6 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| random.rand | 1,024 elements | 3,896.0 | 2,849.5 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,655.0 | 20,225.0 | 1.37× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 370.0 | 270.0 | 1.37× faster |
| hypot | 1,024 elements | 4,258.4 | 3,100.0 | 1.37× faster |
| Output reuse: clip | 512 × 3, float64 | 1,800.0 | 1,310.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| nvarray | 3 elements | 135.6 | 98.6 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 8,500.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| Output reuse: tan | 512 × 3, float64 | 6,110.0 | 4,405.0 | 1.39× faster |
| flip | 1,024 elements | 344.5 | 248.0 | 1.39× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 560.0 | 1.39× faster |
| isnan | 1,024 elements | 365.0 | 262.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,600.0 | 4,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| abs | 1,024 elements | 371.1 | 264.7 | 1.40× faster |
| isinf | 1,024 elements | 367.5 | 262.0 | 1.40× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,045.0 | 745.0 | 1.40× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,210.0 | 1,575.0 | 1.40× faster |
| flip | 3 elements | 347.5 | 247.5 | 1.40× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,415.0 | 5,280.0 | 1.40× faster |
| zeros | 3 elements | 135.1 | 96.0 | 1.41× faster |
| count nonzero | 1,024 elements | 514.5 | 363.5 | 1.42× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 850.0 | 600.0 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 8,400.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 520.0 | 1.42× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 920.0 | 1.42× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 400.0 | 1.43× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,000.0 | 7,700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| where(condition): 1d | 8 elements | 300.0 | 210.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Output reuse: right shift | 512 × 3, int64 | 780.0 | 545.0 | 1.43× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.0 | 8,100.0 | 1.43× faster |
| empty | 3 elements | 124.9 | 87.2 | 1.43× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,900.0 | 8,300.0 | 1.43× faster |
| random.seed | seed value | 1,385.5 | 966.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| Array method: reshape | 3 elements | 172.9 | 120.2 | 1.44× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,698.3 | 1,875.7 | 1.44× faster |
| atleast 1d | 1,024 elements | 208.0 | 144.5 | 1.44× faster |
| argmax | 1,024 elements | 1,048.0 | 728.0 | 1.44× faster |
| logical not | 1,024 elements | 671.2 | 466.1 | 1.44× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,820.0 | 4,040.0 | 1.44× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 900.0 | 1.44× faster |
| absolute | 1,024 elements | 386.7 | 266.8 | 1.45× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| Output reuse: degrees | 8 × 3, float64 | 320.0 | 220.0 | 1.45× faster |
| var | 3 elements | 4,738.5 | 3,257.5 | 1.45× faster |
| logical xor | 1,024 elements | 904.7 | 621.8 | 1.45× faster |
| concatenate | 1,024 elements | 704.5 | 483.0 | 1.46× faster |
| isscalar | 1,024 elements | 524.5 | 358.0 | 1.47× faster |
| deg2rad | 3 elements | 213.9 | 145.9 | 1.47× faster |
| atleast 1d | 3 elements | 209.0 | 142.5 | 1.47× faster |
| divmod | 1,024 elements | 5,455.4 | 3,715.2 | 1.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 830.0 | 1.47× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 780.0 | 530.0 | 1.47× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 720.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| log2 | 1,024 elements | 3,655.5 | 2,479.5 | 1.47× faster |
| operator.floordiv | 1,024 elements | 1,281.0 | 866.9 | 1.48× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,650.0 | 2,470.0 | 1.48× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 1,935.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 680.0 | 460.0 | 1.48× faster |
| Output reuse: arcsin | 8 × 3, float64 | 370.0 | 250.0 | 1.48× faster |
| negative | 1,024 elements | 395.6 | 267.1 | 1.48× faster |
| integer operator.negative | 1,024 elements, int64 | 393.5 | 265.4 | 1.48× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 3,275.0 | 1.48× faster |
| Arguments: astype dtype | 512 × 3, float64 | 565.0 | 380.0 | 1.49× faster |
| rad2deg | 3 elements | 215.9 | 145.2 | 1.49× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 215.0 | 1.49× faster |
| Output reuse: subtract | 512 × 3, float64 | 640.0 | 430.0 | 1.49× faster |
| var | 1,024 elements | 5,514.0 | 3,704.5 | 1.49× faster |
| integer remainder | 1,024 elements, int64 | 1,618.6 | 1,086.0 | 1.49× faster |
| log | 1,024 elements | 3,652.5 | 2,450.5 | 1.49× faster |
| integer mod | 1,024 elements, int64 | 1,622.4 | 1,086.5 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 4,990.0 | 3,340.0 | 1.49× faster |
| Output reuse: left shift | 512 × 3, int64 | 785.0 | 525.0 | 1.50× faster |
| integer less | 1,024 elements, int64 | 395.6 | 264.4 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 7,000.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,000.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 435.0 | 290.0 | 1.50× faster |
| arctan2 | 1,024 elements | 8,385.0 | 5,587.4 | 1.50× faster |
| integer divmod | 1,024 elements, int64 | 1,999.2 | 1,329.2 | 1.50× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,810.0 | 3,860.0 | 1.51× faster |
| array | 3 elements | 219.4 | 145.2 | 1.51× faster |
| less | 1,024 elements | 418.2 | 276.7 | 1.51× faster |
| integer less equal | 1,024 elements, int64 | 397.5 | 263.0 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 635.0 | 420.0 | 1.51× faster |
| integer equal | 1,024 elements, int64 | 396.6 | 261.7 | 1.52× faster |
| degrees | 3 elements | 219.4 | 144.7 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,130.0 | 4,695.0 | 1.52× faster |
| greater | 1,024 elements | 417.9 | 275.1 | 1.52× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 7,700.0 | 1.52× faster |
| Output reuse: log | 8 × 3, float64 | 365.0 | 240.0 | 1.52× faster |
| Array method: astype | 1,024 elements | 457.0 | 300.1 | 1.52× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 8,400.0 | 1.52× faster |
| round.decimals | 1,024 elements | 2,141.5 | 1,405.0 | 1.52× faster |
| integer greater equal | 1,024 elements, int64 | 398.8 | 261.5 | 1.53× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 7,400.0 | 1.53× faster |
| Arguments: take clip | 512 × 3, float64 | 1,880.0 | 1,230.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| Array method: copy | 3 elements | 177.0 | 115.6 | 1.53× faster |
| Output reuse: remainder | 512 × 3, float64 | 6,845.0 | 4,470.0 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 403.8 | 263.6 | 1.53× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 935.0 | 610.0 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 460.0 | 300.0 | 1.53× faster |
| equal | 1,024 elements | 403.6 | 263.0 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 430.0 | 1.53× faster |
| around.decimals | 1,024 elements | 2,174.5 | 1,415.0 | 1.54× faster |
| float64 | scalar 1,024 | 123.0 | 80.0 | 1.54× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 650.0 | 1.54× faster |
| Arguments: bincount weights | 8 elements | 400.0 | 260.0 | 1.54× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,600.0 | 1.54× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 6,950.0 | 1.54× faster |
| less equal | 1,024 elements | 405.1 | 262.7 | 1.54× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,800.0 | 8,300.0 | 1.54× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,750.0 | 1.54× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,350.0 | 8,000.0 | 1.54× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 1,100.0 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,200.0 | 1.55× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,727.9 | 1,117.8 | 1.55× faster |
| bincount | 3 elements | 242.0 | 156.5 | 1.55× faster |
| float64 | scalar 3 | 123.0 | 79.5 | 1.55× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 3,750.0 | 1.55× faster |
| indices | 32 × 32 | 2,339.5 | 1,509.5 | 1.55× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,450.0 | 1.55× faster |
| remainder | 1,024 elements | 4,837.5 | 3,117.7 | 1.55× faster |
| mod | 3 elements | 251.8 | 162.2 | 1.55× faster |
| operator.divmod | 1,024 elements | 2,002.4 | 1,288.7 | 1.55× faster |
| greater equal | 1,024 elements | 405.4 | 260.7 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,225.0 | 3,355.0 | 1.56× faster |
| integer operator.less equal | 1,024 elements, int64 | 422.3 | 270.1 | 1.56× faster |
| Arguments: fromiter count | 8 Python integers | 610.0 | 390.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| pow | 3 elements | 260.3 | 166.3 | 1.57× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,900.0 | 7,600.0 | 1.57× faster |
| power | 3 elements | 261.2 | 166.8 | 1.57× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 3,550.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| add | 3 elements | 246.1 | 156.5 | 1.57× faster |
| Array method: flatten | 3 elements | 183.0 | 116.2 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,100.0 | 6,400.0 | 1.58× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 7,000.0 | 1.59× faster |
| radians | 3 elements | 222.9 | 140.5 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,900.0 | 3,700.0 | 1.59× faster |
| iterable | 1,024 elements | 112.5 | 70.5 | 1.60× faster |
| subtract | 3 elements | 256.2 | 160.4 | 1.60× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 3,480.0 | 1.60× faster |
| multiply | 3 elements | 243.5 | 152.4 | 1.60× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,600.0 | 6,000.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 6,500.0 | 1.60× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| iterable | 3 elements | 113.0 | 70.5 | 1.60× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 4,080.0 | 1.60× faster |
| tan | 1,024 elements | 4,532.4 | 2,824.9 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 419.5 | 261.3 | 1.61× faster |
| Output reuse: sin | 512 × 3, float64 | 6,165.0 | 3,840.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,600.0 | 6,600.0 | 1.61× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,300.0 | 7,650.0 | 1.61× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 230.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,450.0 | 900.0 | 1.61× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,290.0 | 799.9 | 1.61× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 310.0 | 1.61× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 5,000.0 | 3,100.0 | 1.61× faster |
| vecdot | 1,024 elements | 840.5 | 520.5 | 1.61× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 650.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| fromiter | 3 elements | 430.5 | 266.5 | 1.62× faster |
| frombuffer.writable | 1,024 elements | 198.0 | 122.5 | 1.62× faster |
| integer operator.greater | 1,024 elements, int64 | 425.3 | 263.1 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| sin | 1,024 elements | 4,022.6 | 2,482.2 | 1.62× faster |
| Array method: all | 1,024 elements | 822.9 | 507.3 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,900.0 | 1.62× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,500.0 | 7,700.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| remainder | 3 elements | 264.4 | 162.7 | 1.63× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,220.0 | 750.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,150.0 | 1.63× faster |
| Output reuse: divide | 512 × 3, float64 | 700.0 | 430.0 | 1.63× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,000.0 | 1.63× faster |
| frombuffer.writable | 3 elements | 193.0 | 118.0 | 1.64× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 481.6 | 294.4 | 1.64× faster |
| take | 1,024 elements | 1,353.0 | 827.0 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 550.0 | 1.64× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 7,150.0 | 1.64× faster |
| left shift | 1,024 elements | 519.8 | 317.5 | 1.64× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,900.0 | 3,600.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,100.0 | 2,500.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,600.0 | 2,800.0 | 1.64× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| integer add | 1,024 elements, int64 | 468.4 | 285.0 | 1.64× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.7 | 160.4 | 1.64× faster |
| mod | 1,024 elements | 4,833.3 | 2,939.7 | 1.64× faster |
| integer operator.equal | 1,024 elements, int64 | 436.6 | 265.2 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| sin out | 512 elements | 2,240.0 | 1,360.0 | 1.65× faster |
| Arguments: take clip | 8 × 3, float64 | 840.0 | 510.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,700.0 | 7,100.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,300.0 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| invert | 1,024 elements | 444.8 | 269.2 | 1.65× faster |
| integer abs | 1,024 elements, int64 | 441.6 | 267.2 | 1.65× faster |
| arcsin | 1,024 elements | 4,061.0 | 2,454.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| 3D vector subtraction | pre-existing rows | 270.7 | 163.5 | 1.66× faster |
| 2D vector subtraction | pre-existing rows | 266.4 | 160.9 | 1.66× faster |
| trunc | 3 elements | 236.0 | 142.5 | 1.66× faster |
| Array method: copy | 1,024 elements | 327.4 | 197.3 | 1.66× faster |
| Array method: flatten | 1,024 elements | 333.5 | 200.8 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 6,500.0 | 1.66× faster |
| operator.left shift | 1,024 elements | 554.8 | 333.1 | 1.67× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.8 | 289.2 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 6,000.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 150.0 | 1.67× faster |
| Output reuse: log1p | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| random.uniform | 1,024 elements | 4,839.0 | 2,899.0 | 1.67× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,555.0 | 930.0 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,900.0 | 4,120.0 | 1.67× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 8,100.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| integer operator.greater equal | 1,024 elements, int64 | 443.7 | 263.6 | 1.68× faster |
| copysign | 3 elements | 261.0 | 155.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,900.0 | 1.68× faster |
| integer subtract | 1,024 elements, int64 | 476.2 | 282.4 | 1.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 9,000.0 | 1.69× faster |
| bitwise not | 1,024 elements | 450.3 | 266.6 | 1.69× faster |
| Array protocol: unpickle | 3 int64 elements | 2,548.2 | 1,508.5 | 1.69× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 355.0 | 1.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,100.0 | 4,200.0 | 1.69× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,731.5 | 11,066.0 | 1.69× faster |
| bitwise xor | 1,024 elements | 494.0 | 291.7 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 1,800.0 | 1.69× faster |
| Output reuse: sign | 8 × 3, float64 | 305.0 | 180.0 | 1.69× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 2,800.0 | 1.70× faster |
| integer absolute | 1,024 elements, int64 | 444.7 | 262.1 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,350.0 | 1.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,300.0 | 7,200.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,200.0 | 1.71× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| fmax | 3 elements | 266.5 | 156.0 | 1.71× faster |
| integer multiply | 1,024 elements, int64 | 618.8 | 362.0 | 1.71× faster |
| not equal | 1,024 elements | 443.9 | 259.5 | 1.71× faster |
| fabs | 3 elements | 234.5 | 137.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,020.0 | 1,180.0 | 1.71× faster |
| integer operator.add | 1,024 elements, int64 | 486.8 | 284.1 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 2,800.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| fmin | 3 elements | 264.0 | 154.0 | 1.71× faster |
| prod | 1,024 elements | 2,228.5 | 1,297.5 | 1.72× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 7,800.0 | 1.72× faster |
| array split | 1,024 elements | 4,358.0 | 2,533.0 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 459.0 | 266.7 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| integer operator.invert | 1,024 elements, int64 | 455.8 | 264.5 | 1.72× faster |
| 3D vector addition | pre-existing rows | 278.1 | 161.3 | 1.72× faster |
| bitwise invert | 1,024 elements | 468.6 | 271.6 | 1.73× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,200.0 | 1.73× faster |
| logical xor | 3 elements | 249.3 | 144.3 | 1.73× faster |
| bitwise and | 1,024 elements | 497.0 | 287.6 | 1.73× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,200.0 | 5,900.0 | 1.73× faster |
| bitwise or | 1,024 elements | 501.3 | 289.8 | 1.73× faster |
| integer minimum | 1,024 elements, int64 | 425.3 | 245.6 | 1.73× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,265.7 | 2,462.6 | 1.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| Output reuse: less | 512 × 3, float64 | 590.0 | 340.0 | 1.74× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,900.0 | 1.74× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.6 | 155.1 | 1.74× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,950.0 | 1.74× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,400.0 | 3,100.0 | 1.74× faster |
| Output reuse: power | 8 × 3, float64 | 610.0 | 350.0 | 1.74× faster |
| floor divide | 1,024 elements | 5,349.4 | 3,062.0 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 650.0 | 371.8 | 1.75× faster |
| integer operator.absolute | 1,024 elements, int64 | 461.1 | 263.6 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,200.0 | 2,400.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 458.9 | 262.2 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,050.0 | 1.76× faster |
| square | 3 elements | 242.5 | 138.0 | 1.76× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,050.0 | 2,300.0 | 1.76× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| logical or | 1,024 elements | 794.9 | 450.2 | 1.77× faster |
| integer operator.subtract | 1,024 elements, int64 | 512.7 | 290.3 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,320.0 | 9,200.0 | 1.77× faster |
| floor divide | 3 elements | 266.3 | 150.1 | 1.77× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 535.0 | 300.0 | 1.78× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| operator.xor | 1,024 elements | 513.4 | 287.3 | 1.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,350.0 | 1.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: take | 8 × 3, float64 | 1,145.0 | 640.0 | 1.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 480.0 | 1.79× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,739.9 | 16,040.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,200.0 | 2,900.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 520.0 | 290.0 | 1.79× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 3,400.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| logical or | 3 elements | 260.8 | 144.8 | 1.80× faster |
| integer maximum | 1,024 elements, int64 | 448.9 | 249.2 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| atleast 2d | 3 elements | 383.0 | 211.5 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,600.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: floor | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| atleast 2d | 1,024 elements | 388.0 | 214.0 | 1.81× faster |
| diagonal | 1 × 3 | 509.5 | 281.0 | 1.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,900.0 | 7,100.0 | 1.82× faster |
| argmin | 1,024 elements | 1,057.5 | 582.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,100.0 | 1.82× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 550.0 | 1.82× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| diagonal | 32 × 32 | 511.5 | 280.5 | 1.82× faster |
| log | 3 elements | 238.0 | 130.5 | 1.82× faster |
| expm1 | 3 elements | 240.0 | 131.5 | 1.83× faster |
| log2 | 3 elements | 241.0 | 132.0 | 1.83× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 420.0 | 230.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D vector addition | pre-existing rows | 278.7 | 152.4 | 1.83× faster |
| divide | 3 elements | 237.6 | 129.9 | 1.83× faster |
| exp | 3 elements | 242.5 | 132.5 | 1.83× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,575.0 | 10,691.5 | 1.83× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 3,700.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| arctan | 3 elements | 237.5 | 129.5 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,850.0 | 1.84× faster |
| ndim | 1,024 elements | 161.0 | 87.5 | 1.84× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,700.0 | 6,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 590.0 | 320.0 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,100.0 | 7,100.0 | 1.85× faster |
| ndim | 3 elements | 161.5 | 87.5 | 1.85× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,200.0 | 3,900.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 1,950.0 | 1.85× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| signbit | 1,024 elements | 345.5 | 187.0 | 1.85× faster |
| true divide | 3 elements | 249.5 | 135.0 | 1.85× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,100.0 | 5,999.5 | 1.85× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,350.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 540.7 | 291.9 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,750.0 | 5,800.0 | 1.85× faster |
| cos | 1,024 elements | 4,335.7 | 2,339.2 | 1.85× faster |
| integer power | 1,024 elements, int64 | 1,493.6 | 805.3 | 1.85× faster |
| frombuffer | 1,024 elements | 223.5 | 120.5 | 1.85× faster |
| operator.divmod | 3 elements | 592.2 | 318.9 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 700.0 | 1.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 6,500.0 | 1.86× faster |
| Output reuse: cos | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 5,950.0 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,500.0 | 1.87× faster |
| Array protocol: pickle | 3 int64 elements | 4,041.7 | 2,161.6 | 1.87× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,200.0 | 5,450.0 | 1.87× faster |
| integer pow | 1,024 elements, int64 | 1,506.2 | 804.3 | 1.87× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| log10 | 3 elements | 244.0 | 130.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 6,400.0 | 1.88× faster |
| rint | 3 elements | 234.5 | 124.5 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| integer power | 3 elements, int64 | 240.7 | 127.4 | 1.89× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 6,400.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 530.0 | 280.0 | 1.89× faster |
| split | 1,024 elements | 4,956.0 | 2,613.0 | 1.90× faster |
| copy | 1,024 elements | 454.5 | 239.5 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| Array method: astype | 3 elements | 222.7 | 117.2 | 1.90× faster |
| unique: return counts | 512 elements | 7,620.0 | 4,000.0 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,200.0 | 6,400.0 | 1.91× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 610.0 | 320.0 | 1.91× faster |
| log1p | 3 elements | 247.0 | 129.5 | 1.91× faster |
| arcsin | 3 elements | 247.0 | 129.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: sin | 8 × 3, float64 | 420.0 | 220.0 | 1.91× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,120.0 | 15,250.0 | 1.91× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,950.0 | 4,160.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,150.0 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| logical and | 3 elements | 254.7 | 133.0 | 1.92× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 4,030.0 | 1.92× faster |
| integer true divide | 1,024 elements, int64 | 1,213.6 | 633.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| arange | 3 elements | 274.9 | 143.4 | 1.92× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,285.0 | 670.0 | 1.92× faster |
| frombuffer | 3 elements | 223.5 | 116.5 | 1.92× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 1,260.0 | 1.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,150.0 | 3,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| integer divide | 1,024 elements, int64 | 1,289.3 | 668.0 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,260.0 | 1,170.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,400.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| arcsinh | 3 elements | 250.5 | 129.0 | 1.94× faster |
| empty like | 3 elements | 221.5 | 114.0 | 1.94× faster |
| bitwise xor | 3 elements | 242.3 | 124.7 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| where(condition): 1d | 512 elements | 1,130.0 | 580.0 | 1.95× faster |
| array split | 3 elements | 3,862.0 | 1,980.0 | 1.95× faster |
| signbit | 3 elements | 237.0 | 121.5 | 1.95× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,100.0 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| 2D vector component-wise division | pre-existing rows | 260.3 | 133.1 | 1.96× faster |
| log1p | 1,024 elements | 5,550.0 | 2,837.0 | 1.96× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,350.0 | 1,200.0 | 1.96× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 3,140.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,950.0 | 6,100.0 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,515.0 | 772.5 | 1.96× faster |
| Output reuse: take | 512 × 3, float64 | 2,040.0 | 1,040.0 | 1.96× faster |
| isinf | 3 elements | 236.5 | 120.5 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,500.0 | 1.97× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,240.9 | 630.9 | 1.97× faster |
| Output reuse: negative | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| maximum | 3 elements | 245.5 | 124.4 | 1.97× faster |
| integer floor divide | 3 elements, int64 | 242.7 | 122.8 | 1.98× faster |
| sinh | 3 elements | 253.0 | 128.0 | 1.98× faster |
| hypot | 3 elements | 246.2 | 124.5 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 236.5 | 119.5 | 1.98× faster |
| integer greater | 3 elements, int64 | 251.2 | 126.8 | 1.98× faster |
| Output reuse: floor divide | 8 × 3, float64 | 555.0 | 280.0 | 1.98× faster |
| 3D vector component-wise division | pre-existing rows | 264.9 | 133.6 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,850.0 | 1.98× faster |
| log10 | 1,024 elements | 5,265.0 | 2,649.0 | 1.99× faster |
| fmin.different | 3 elements | 241.5 | 121.5 | 1.99× faster |
| isnan | 3 elements | 242.5 | 122.0 | 1.99× faster |
| normalize | 1,024 elements | 1,868.0 | 939.7 | 1.99× faster |
| isfinite | 3 elements | 241.0 | 121.0 | 1.99× faster |
| interp.periodic | 1,024 elements | 25,020.5 | 12,549.5 | 1.99× faster |
| integer equal | 3 elements, int64 | 243.3 | 122.0 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,200.0 | 2.00× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 6,000.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 165.0 | 2.00× faster |
| Output reuse: invert | 8 × 3, int64 | 320.0 | 160.0 | 2.00× faster |
| integer not equal | 3 elements, int64 | 246.1 | 123.0 | 2.00× faster |
| floor | 3 elements | 219.7 | 109.5 | 2.01× faster |
| not equal | 3 elements | 248.2 | 123.6 | 2.01× faster |
| left shift | 3 elements | 241.8 | 120.4 | 2.01× faster |
| linalg.norm | 1,024 elements | 1,192.0 | 593.3 | 2.01× faster |
| column stack | 1,024 elements | 1,699.0 | 844.0 | 2.01× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,100.0 | 5,500.0 | 2.02× faster |
| Output reuse: right shift | 8 × 3, int64 | 525.0 | 260.0 | 2.02× faster |
| ceil | 3 elements | 218.3 | 108.1 | 2.02× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 378.5 | 187.0 | 2.02× faster |
| integer less equal | 3 elements, int64 | 249.7 | 123.2 | 2.03× faster |
| copy | 3 elements | 302.0 | 148.5 | 2.03× faster |
| integer greater equal | 3 elements, int64 | 246.5 | 121.2 | 2.03× faster |
| integer less | 3 elements, int64 | 247.7 | 121.6 | 2.04× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 260.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,400.0 | 2.04× faster |
| greater equal | 3 elements | 264.2 | 129.3 | 2.04× faster |
| integer remainder | 3 elements, int64 | 240.4 | 117.6 | 2.04× faster |
| arctan2 | 3 elements | 269.0 | 131.5 | 2.05× faster |
| expm1 | 1,024 elements | 4,006.5 | 1,957.5 | 2.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,185.0 | 15,230.0 | 2.05× faster |
| bitwise or | 3 elements | 245.7 | 119.8 | 2.05× faster |
| bitwise and | 3 elements | 248.4 | 120.8 | 2.06× faster |
| right shift | 3 elements | 254.1 | 123.2 | 2.06× faster |
| minimum | 3 elements | 258.1 | 125.1 | 2.06× faster |
| logical not | 3 elements | 217.9 | 105.6 | 2.06× faster |
| integer operator.equal | 3 elements, int64 | 264.1 | 127.8 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| integer pow | 3 elements, int64 | 251.8 | 121.5 | 2.07× faster |
| Output reuse: remainder | 8 × 3, float64 | 550.0 | 265.0 | 2.08× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 7,800.0 | 2.08× faster |
| integer add | 3 elements, int64 | 242.6 | 116.6 | 2.08× faster |
| sin | 3 elements | 230.8 | 110.9 | 2.08× faster |
| integer maximum | 3 elements, int64 | 246.4 | 118.3 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| tan | 3 elements | 220.0 | 105.4 | 2.09× faster |
| isscalar | 3 elements | 532.0 | 254.5 | 2.09× faster |
| equal | 3 elements | 259.9 | 124.3 | 2.09× faster |
| less equal | 3 elements | 261.3 | 124.9 | 2.09× faster |
| split | 3 elements | 4,383.5 | 2,087.5 | 2.10× faster |
| integer multiply | 3 elements, int64 | 245.4 | 116.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| less | 3 elements | 256.9 | 121.9 | 2.11× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,940.0 | 920.0 | 2.11× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,065.0 | 505.0 | 2.11× faster |
| cos | 3 elements | 228.3 | 108.2 | 2.11× faster |
| integer subtract | 3 elements, int64 | 245.2 | 116.1 | 2.11× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,700.0 | 7,900.0 | 2.11× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,300.0 | 2.12× faster |
| greater | 3 elements | 264.0 | 124.8 | 2.12× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 6,050.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 7,600.0 | 2.12× faster |
| integer operator.power | 3 elements, int64 | 261.2 | 122.9 | 2.13× faster |
| where | 1,024 elements | 1,114.3 | 523.7 | 2.13× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,340.0 | 15,190.0 | 2.13× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,470.0 | 690.0 | 2.13× faster |
| sign | 3 elements | 229.9 | 107.8 | 2.13× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 2,220.0 | 2.14× faster |
| operator.floordiv | 3 elements | 266.2 | 124.4 | 2.14× faster |
| integer minimum | 3 elements, int64 | 244.4 | 114.2 | 2.14× faster |
| bitwise invert | 3 elements | 223.7 | 104.4 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,500.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| integer mod | 3 elements, int64 | 254.6 | 118.8 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,650.0 | 5,900.0 | 2.14× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,800.0 | 5,500.0 | 2.15× faster |
| integer operator.greater equal | 3 elements, int64 | 274.0 | 127.5 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,900.0 | 6,000.0 | 2.15× faster |
| invert | 3 elements | 214.1 | 99.4 | 2.15× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,900.0 | 2.16× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 6,900.0 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,100.0 | 7,450.0 | 2.16× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,600.0 | 740.0 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 830.0 | 2.17× faster |
| integer operator.greater | 3 elements, int64 | 268.5 | 123.7 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,850.0 | 7,300.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,750.0 | 2.17× faster |
| integer operator.less | 3 elements, int64 | 264.7 | 121.9 | 2.17× faster |
| bitwise not | 3 elements | 215.5 | 99.2 | 2.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 281.6 | 129.5 | 2.17× faster |
| arccos | 3 elements | 230.5 | 105.8 | 2.18× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 550.0 | 2.18× faster |
| integer negative | 3 elements, int64 | 215.9 | 98.9 | 2.18× faster |
| integer abs | 3 elements, int64 | 224.2 | 102.3 | 2.19× faster |
| positive | 3 elements | 219.1 | 99.6 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,850.0 | 1,750.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.0 | 3,620.0 | 2.20× faster |
| integer operator.bitwise and | 3 elements, int64 | 269.8 | 122.5 | 2.20× faster |
| integer operator.not equal | 3 elements, int64 | 267.8 | 121.5 | 2.20× faster |
| size | 1,024 elements | 199.5 | 90.5 | 2.20× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 190.0 | 2.21× faster |
| integer absolute | 3 elements, int64 | 225.3 | 101.8 | 2.21× faster |
| empty like | 1,024 elements | 251.5 | 113.5 | 2.22× faster |
| integer operator.less equal | 3 elements, int64 | 270.7 | 122.1 | 2.22× faster |
| integer positive | 3 elements, int64 | 221.6 | 99.8 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,350.0 | 2.22× faster |
| integer operator.remainder | 3 elements, int64 | 270.0 | 121.5 | 2.22× faster |
| size | 3 elements | 200.0 | 90.0 | 2.22× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 5,350.0 | 2,400.0 | 2.23× faster |
| copysign | 1,024 elements | 704.5 | 316.0 | 2.23× faster |
| operator.right shift | 3 elements | 279.5 | 125.3 | 2.23× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,700.0 | 2.24× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,230.0 | 550.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| sqrt | 3 elements | 212.2 | 94.7 | 2.24× faster |
| 2D vector absolute value | pre-existing rows | 218.0 | 97.1 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 800.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 460.7 | 204.6 | 2.25× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 393.6 | 173.5 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.multiply | 3 elements, int64 | 280.7 | 123.3 | 2.28× faster |
| Output reuse: vecdot | 8 × 3, float64 | 710.0 | 310.0 | 2.29× faster |
| operator.left shift | 3 elements | 281.9 | 123.0 | 2.29× faster |
| column stack | 3 elements | 1,139.0 | 496.5 | 2.29× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 510.0 | 2.29× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,350.0 | 2.30× faster |
| 3D vector unary plus | pre-existing rows | 247.0 | 107.5 | 2.30× faster |
| operator.xor | 3 elements | 283.7 | 123.4 | 2.30× faster |
| integer operator.add | 3 elements, int64 | 267.9 | 116.5 | 2.30× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: add | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| integer operator.subtract | 3 elements, int64 | 278.4 | 121.0 | 2.30× faster |
| vstack | 1,024 elements | 1,637.5 | 711.5 | 2.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,785.0 | 1,200.0 | 2.32× faster |
| absolute | 3 elements | 223.1 | 96.1 | 2.32× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| integer operator.negative | 3 elements, int64 | 237.3 | 101.4 | 2.34× faster |
| diag | 32 elements | 937.5 | 400.0 | 2.34× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 850.0 | 2.35× faster |
| integer operator.positive | 1,024 elements, int64 | 454.5 | 193.0 | 2.35× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,650.0 | 700.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: hypot | 8 × 3, float64 | 520.0 | 220.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,200.0 | 2.38× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,600.0 | 2.38× faster |
| negative | 3 elements | 221.9 | 93.4 | 2.38× faster |
| abs | 3 elements | 222.1 | 93.3 | 2.38× faster |
| integer operator.positive | 3 elements, int64 | 234.2 | 98.3 | 2.38× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,490.0 | 2.38× faster |
| unravel index | 3 elements | 506.5 | 212.5 | 2.38× faster |
| integer operator.invert | 3 elements, int64 | 232.9 | 97.5 | 2.39× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,350.0 | 1,400.0 | 2.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,660.0 | 3,200.0 | 2.39× faster |
| result type | 3 elements | 165.1 | 68.9 | 2.40× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,470.0 | 1,030.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| arccos | 1,024 elements | 4,512.6 | 1,880.1 | 2.40× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,235.0 | 930.0 | 2.40× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 4,100.0 | 1,700.0 | 2.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,810.0 | 750.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,040.0 | 430.0 | 2.42× faster |
| result type | 1,024 elements | 175.0 | 72.3 | 2.42× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| nonzero | 3 elements | 408.5 | 168.0 | 2.43× faster |
| 2D vector unary plus | pre-existing rows | 239.8 | 98.4 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 3D vector absolute value | pre-existing rows | 227.7 | 93.4 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,900.0 | 2,000.0 | 2.45× faster |
| searchsorted | 1,024 elements | 9,123.5 | 3,720.5 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,670.0 | 680.0 | 2.46× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 4,300.0 | 2.47× faster |
| repeat | 1,024 elements | 1,871.5 | 758.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 4,200.0 | 1,700.0 | 2.47× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 340.0 | 2.47× faster |
| integer operator.absolute | 3 elements, int64 | 236.2 | 95.5 | 2.47× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,040.0 | 420.0 | 2.48× faster |
| Array method: min | 3 elements | 384.0 | 154.8 | 2.48× faster |
| round.decimals | 3 elements | 1,578.5 | 634.0 | 2.49× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 775.0 | 2.49× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,620.0 | 650.0 | 2.49× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,800.0 | 2.50× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,500.0 | 4,200.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,750.0 | 700.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Array method: max | 3 elements | 372.3 | 148.6 | 2.51× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,050.0 | 4,000.0 | 2.51× faster |
| array equiv | 1,024 elements | 1,268.0 | 504.5 | 2.51× faster |
| Arguments: unique equal nan | 512 elements | 6,950.0 | 2,765.0 | 2.51× faster |
| full | 1,024 elements | 703.5 | 279.0 | 2.52× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,150.0 | 2.52× faster |
| 2D vector negation | pre-existing rows | 237.5 | 94.0 | 2.53× faster |
| arcsinh | 1,024 elements | 6,945.5 | 2,748.0 | 2.53× faster |
| around.decimals | 3 elements | 1,585.0 | 624.5 | 2.54× faster |
| Output reuse: round | 8 × 3, float64 | 800.0 | 315.0 | 2.54× faster |
| squared distance | 1,024 elements | 1,263.3 | 497.2 | 2.54× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,550.0 | 1,000.0 | 2.55× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,700.0 | 3,800.0 | 2.55× faster |
| unravel index | 1,024 elements | 1,821.5 | 713.5 | 2.55× faster |
| Array method: prod | 3 elements | 439.5 | 172.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| bool | scalar 3 | 184.0 | 72.0 | 2.56× faster |
| where(condition): 2d | 512 × 2 | 4,130.0 | 1,615.0 | 2.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,230.0 | 480.0 | 2.56× faster |
| vstack | 3 elements | 1,265.5 | 493.5 | 2.56× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,130.0 | 830.0 | 2.57× faster |
| bool | scalar 1,024 | 185.0 | 72.0 | 2.57× faster |
| diag | 3 elements | 741.5 | 288.5 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,880.0 | 730.0 | 2.58× faster |
| Output reuse: fmax | 8 × 3, float64 | 490.0 | 190.0 | 2.58× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| shape | 1,024 elements | 184.0 | 70.5 | 2.61× faster |
| reshape | 1,024 elements | 506.5 | 194.0 | 2.61× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| array equal | 1,024 elements | 1,095.0 | 418.5 | 2.62× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 830.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 3D vector negation | pre-existing rows | 247.6 | 94.3 | 2.63× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,645.0 | 1,380.0 | 2.64× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,825.0 | 690.0 | 2.64× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 820.0 | 2.65× faster |
| shape | 3 elements | 184.0 | 69.5 | 2.65× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 3,850.0 | 2.65× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,600.0 | 4,000.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 750.0 | 2.67× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| in-place bitwise or | 3 elements | 800.0 | 300.0 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 850.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,835.0 | 685.0 | 2.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,100.0 | 2.68× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,200.0 | 2,300.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| transpose | 1 × 3 | 311.0 | 115.0 | 2.70× faster |
| Output reuse: not equal | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| Output reuse: greater | 8 × 3, float64 | 460.0 | 170.0 | 2.71× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,200.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| outer | 1,024 elements | 6,409.5 | 2,354.5 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,980.0 | 1,460.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 4,800.0 | 2.73× faster |
| transpose | 16 × 64 | 315.5 | 115.5 | 2.73× faster |
| eye | 32 × 32 | 1,012.5 | 370.5 | 2.73× faster |
| Output reuse: equal | 8 × 3, float64 | 465.0 | 170.0 | 2.74× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,950.0 | 4,000.0 | 2.74× faster |
| divmod | 3 elements | 543.9 | 198.1 | 2.75× faster |
| ones | 1,024 elements | 816.0 | 297.2 | 2.75× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 800.0 | 2.75× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 400.0 | 2.75× faster |
| clip | 1,024 elements | 1,616.7 | 587.8 | 2.75× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 290.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,730.0 | 1,710.0 | 2.77× faster |
| stack | 1,024 elements | 1,756.8 | 634.2 | 2.77× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,099.5 | 2,200.0 | 2.77× faster |
| Array method: any | 3 elements | 722.5 | 260.5 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 550.0 | 2.78× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 293.5 | 105.5 | 2.78× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,280.0 | 460.0 | 2.78× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,950.0 | 700.0 | 2.79× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 3,975.0 | 2.79× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,850.0 | 4,600.0 | 2.79× faster |
| eye | 2 × 2 | 747.5 | 267.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| count nonzero | 3 elements | 218.5 | 78.0 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,200.0 | 4,700.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,300.0 | 2.81× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,210.0 | 430.0 | 2.81× faster |
| nonzero | 1,024 elements | 2,295.5 | 814.5 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,970.0 | 6,360.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| sinh | 1,024 elements | 6,470.5 | 2,281.5 | 2.84× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 650.0 | 2.85× faster |
| Arguments: interp period | 512 elements | 9,500.0 | 3,330.0 | 2.85× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,850.0 | 2,400.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| diff | 1,024 elements | 1,606.5 | 559.0 | 2.87× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,450.0 | 1,200.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,900.0 | 1,700.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| full like | 1,024 elements | 868.5 | 300.0 | 2.90× faster |
| array equiv | 3 elements | 1,067.0 | 368.5 | 2.90× faster |
| nanmin | 1,024 elements, finite/NaN | 1,794.5 | 617.0 | 2.91× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,245.0 | 770.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| Output reuse: stack | 8 × 3, float64 | 1,780.0 | 610.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| nanmax | 1,024 elements, finite/NaN | 1,793.5 | 611.5 | 2.93× faster |
| all | 1,024 elements | 1,307.5 | 445.6 | 2.93× faster |
| sort | 3 elements, non-monotonic | 569.5 | 194.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| Arguments: reshape copy | 8 × 3, float64 | 855.0 | 290.0 | 2.95× faster |
| trace | 32 × 32 | 746.5 | 253.0 | 2.95× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 2,200.0 | 2.95× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| Output reuse: positive | 512 × 3, float64 | 860.0 | 290.0 | 2.97× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,522.0 | 7,245.0 | 2.97× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 6,500.0 | 2.98× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,275.0 | 760.0 | 2.99× faster |
| random.randint | 1,024 elements | 8,855.0 | 2,954.5 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,600.0 | 2,200.0 | 3.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,200.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| isneginf | 1,024 elements | 1,124.5 | 373.5 | 3.01× faster |
| reshape | 3 elements | 528.5 | 175.0 | 3.02× faster |
| Output reuse: clip | 8 × 3, float64 | 1,480.0 | 490.0 | 3.02× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,950.0 | 2,300.0 | 3.02× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 2,049.5 | 3.03× faster |
| int64 | scalar 3 | 213.0 | 70.0 | 3.04× faster |
| intp | scalar 1,024 | 213.0 | 70.0 | 3.04× faster |
| linspace: dtype=float64 | 512 samples | 3,320.0 | 1,090.0 | 3.05× faster |
| Array protocol: iter | 3 int64 elements | 456.9 | 150.0 | 3.05× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,240.0 | 735.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,830.0 | 600.0 | 3.05× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,190.0 | 3.06× faster |
| int64 | scalar 1,024 | 212.5 | 69.5 | 3.06× faster |
| array equal | 3 elements | 846.0 | 276.5 | 3.06× faster |
| flatnonzero | 1,024 elements | 2,678.0 | 874.5 | 3.06× faster |
| trace | 1 × 3 | 749.0 | 244.5 | 3.06× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,900.0 | 2,250.0 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 690.0 | 3.07× faster |
| Output reuse: std | 512 × 3, float64 | 14,945.0 | 4,860.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| Array protocol: iter | 1,024 int64 elements | 22,695.0 | 7,348.2 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,200.0 | 3.10× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,200.0 | 3.10× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,750.0 | 2,500.0 | 3.10× faster |
| positive | 1,024 elements | 609.5 | 196.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| intp | scalar 3 | 219.5 | 70.5 | 3.11× faster |
| fliplr | 1,024 elements | 279.0 | 89.5 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,100.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,800.0 | 2,500.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,800.0 | 2,500.0 | 3.12× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,350.0 | 6,200.0 | 3.12× faster |
| stack | 3 elements | 1,397.1 | 446.7 | 3.13× faster |
| Array method: sum | 1,024 elements | 527.4 | 168.5 | 3.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,050.0 | 4,800.0 | 3.14× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,010.0 | 640.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,050.0 | 3.14× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,845.0 | 4,710.0 | 3.15× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 655.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,950.0 | 4,720.0 | 3.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,490.0 | 470.0 | 3.17× faster |
| round | 1,024 elements | 866.0 | 272.9 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 5,000.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,499.5 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| fliplr | 3 elements | 285.0 | 89.5 | 3.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,920.0 | 600.0 | 3.20× faster |
| cumprod | 1,024 elements | 4,432.5 | 1,377.8 | 3.22× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 660.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| matmul | 3 elements | 461.9 | 142.7 | 3.24× faster |
| frombuffer.offset | 3 elements | 416.0 | 128.5 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 17,821.0 | 5,500.8 | 3.24× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,430.0 | 750.0 | 3.24× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 510.3 | 157.3 | 3.24× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,000.0 | 2,150.0 | 3.26× faster |
| matmul | 1,024 elements | 896.1 | 275.2 | 3.26× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 518.4 | 159.0 | 3.26× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,500.0 | 2,300.0 | 3.26× faster |
| frombuffer.offset | 1,024 elements | 416.0 | 127.5 | 3.26× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,600.0 | 1,100.0 | 3.27× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,100.0 | 3.27× faster |
| broadcast arrays | 1,024 elements | 921.5 | 279.5 | 3.30× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| around | 1,024 elements | 927.5 | 281.0 | 3.30× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 330.0 | 3.30× faster |
| Arguments: index range | 8 × 3, float64 | 1,520.0 | 460.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 190.0 | 3.32× faster |
| Arguments: std correction | 512 × 3, float64 | 15,630.0 | 4,700.0 | 3.33× faster |
| flatnonzero | 3 elements | 757.0 | 227.5 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,000.0 | 1,200.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 330.0 | 3.33× faster |
| random.rand | 3 elements | 434.5 | 130.0 | 3.34× faster |
| 2D vector addition | indexed row, tuple as left operand | 506.7 | 151.5 | 3.34× faster |
| Array method: any | 1,024 elements | 871.0 | 260.0 | 3.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 530.0 | 3.36× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,900.0 | 2,050.0 | 3.37× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 6,150.0 | 3.37× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,055.0 | 610.0 | 3.37× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.5 | 158.3 | 3.37× faster |
| 3D vector addition | indexed row, tuple as right operand | 529.2 | 157.0 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| broadcast arrays | 3 elements | 946.0 | 280.0 | 3.38× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 527.6 | 155.8 | 3.39× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.1 | 155.7 | 3.40× faster |
| linspace: dtype=int64 | 512 samples | 4,190.0 | 1,230.0 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| Output reuse: argmax | 8 × 3, float64 | 820.0 | 240.0 | 3.42× faster |
| ix  | 1,024 elements | 1,650.7 | 482.1 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 6,150.0 | 3.43× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 513.7 | 149.4 | 3.44× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 518.9 | 149.9 | 3.46× faster |
| diff | 3 elements | 1,366.0 | 394.0 | 3.47× faster |
| 2D vector addition | indexed row, tuple as right operand | 540.4 | 155.8 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| moveaxis | 16 × 64 | 2,040.0 | 587.0 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,960.0 | 1,710.0 | 3.49× faster |
| 3D vector addition | indexed row, tuple as left operand | 530.9 | 152.2 | 3.49× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 552.2 | 158.3 | 3.49× faster |
| Array method: sum | 3 elements | 367.5 | 105.3 | 3.49× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 532.9 | 152.3 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,850.0 | 1,100.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| identity | 32 × 32 | 1,377.0 | 392.0 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 546.7 | 155.4 | 3.52× faster |
| moveaxis | 1 × 3 | 2,065.5 | 587.0 | 3.52× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| distance | 1,024 elements | 1,851.5 | 520.1 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,300.0 | 1,200.0 | 3.58× faster |
| meshgrid | two 32-element vectors | 7,889.0 | 2,200.0 | 3.59× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.5 | 119.9 | 3.59× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,875.0 | 800.0 | 3.59× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.4 | 151.5 | 3.62× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,590.0 | 1,540.0 | 3.63× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| vecdot | 3 elements | 411.5 | 113.0 | 3.64× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,150.0 | 3.65× faster |
| ones like | 1,024 elements | 1,038.0 | 283.5 | 3.66× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 880.0 | 240.0 | 3.67× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 460.0 | 3.67× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 430.1 | 117.0 | 3.68× faster |
| 2D vector addition | existing row, tuple as left operand | 439.7 | 119.6 | 3.68× faster |
| ravel multi index | 3 elements | 619.5 | 168.5 | 3.68× faster |
| linspace: retstep=True | 512 samples | 3,055.0 | 830.0 | 3.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,440.0 | 3.68× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,690.0 | 730.0 | 3.68× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,025.0 | 1,360.0 | 3.69× faster |
| ix  | 3 elements | 1,703.7 | 460.9 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,610.0 | 975.0 | 3.70× faster |
| isposinf | 1,024 elements | 1,379.5 | 372.5 | 3.70× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,115.0 | 570.0 | 3.71× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,050.0 | 1,360.0 | 3.71× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 700.0 | 3.71× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| operator.matmul | 1,024 elements | 862.5 | 232.0 | 3.72× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,750.0 | 470.0 | 3.72× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.8 | 149.0 | 3.72× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.7 | 114.6 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,750.0 | 1,000.0 | 3.75× faster |
| identity | 2 × 2 | 1,107.0 | 295.0 | 3.75× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,735.0 | 1,260.0 | 3.76× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,810.0 | 480.0 | 3.77× faster |
| Output reuse: argmin | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| where | 3 elements | 509.7 | 135.0 | 3.78× faster |
| broadcast shapes | 1,024 elements | 891.5 | 236.0 | 3.78× faster |
| rollaxis | 1 × 3 | 505.0 | 133.5 | 3.78× faster |
| hstack | 1,024 elements | 1,419.6 | 375.2 | 3.78× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,255.0 | 3.78× faster |
| inner | 1,024 elements | 872.5 | 230.0 | 3.79× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 457.4 | 120.4 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| rollaxis | 16 × 64 | 509.5 | 134.0 | 3.80× faster |
| 2D vector subtraction | existing row, tuple as right operand | 428.8 | 112.6 | 3.81× faster |
| take | 3 elements | 670.0 | 175.5 | 3.82× faster |
| integer divide | 3 elements, int64 | 525.8 | 137.3 | 3.83× faster |
| integer true divide | 3 elements, int64 | 552.7 | 144.2 | 3.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 431.2 | 112.2 | 3.84× faster |
| broadcast shapes | 3 elements | 907.5 | 234.5 | 3.87× faster |
| deg2rad | 1,024 elements | 1,248.0 | 322.4 | 3.87× faster |
| dot | 1,024 elements | 793.5 | 204.9 | 3.87× faster |
| radians | 1,024 elements | 1,185.7 | 306.1 | 3.87× faster |
| 2D vector addition | existing row, tuple as right operand | 435.4 | 111.7 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 3D vector subtraction | existing row, tuple as left operand | 451.0 | 115.2 | 3.91× faster |
| 3D vector subtraction | existing row, tuple as right operand | 462.1 | 118.0 | 3.92× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 447.7 | 114.3 | 3.92× faster |
| Output reuse: amax | 512 × 3, float64 | 8,480.0 | 2,160.0 | 3.93× faster |
| 3D vector addition | existing row, tuple as left operand | 460.8 | 117.2 | 3.93× faster |
| 3D vector addition | existing row, tuple as right operand | 448.8 | 113.9 | 3.94× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,840.0 | 720.0 | 3.94× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,180.0 | 4,100.0 | 3.95× faster |
| integer operator.matmul | 3 elements, int64 | 494.5 | 125.1 | 3.95× faster |
| Array method: all | 3 elements | 634.7 | 159.4 | 3.98× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,400.0 | 600.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 200.0 | 4.00× faster |
| integer operator.true divide | 3 elements, int64 | 549.3 | 136.1 | 4.04× faster |
| squared length | 1,024 elements | 824.9 | 204.0 | 4.04× faster |
| expand dims | 3 elements | 1,242.0 | 307.0 | 4.05× faster |
| expand dims | 1,024 elements | 1,187.0 | 291.5 | 4.07× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,900.0 | 1,200.0 | 4.08× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 440.4 | 107.7 | 4.09× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,225.0 | 1,030.0 | 4.10× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,335.0 | 325.0 | 4.11× faster |
| Output reuse: var | 512 × 3, float64 | 14,295.0 | 3,480.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,440.0 | 350.0 | 4.11× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,600.0 | 1,600.0 | 4.12× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 466.9 | 112.8 | 4.14× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,960.0 | 6,990.0 | 4.14× faster |
| broadcast to | 3 elements | 1,622.5 | 389.5 | 4.17× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,460.0 | 350.0 | 4.17× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 680.0 | 4.19× faster |
| Arguments: searchsorted right | 8 elements | 800.0 | 190.0 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,330.0 | 6,965.0 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 450.0 | 4.22× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 540.0 | 4.24× faster |
| unique: return index | 512 elements | 8,525.0 | 2,010.0 | 4.24× faster |
| full | 3 elements | 479.5 | 113.0 | 4.24× faster |
| full like | 3 elements | 606.0 | 142.5 | 4.25× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,230.0 | 990.0 | 4.27× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 465.3 | 108.4 | 4.29× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,320.0 | 770.0 | 4.31× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,510.0 | 3,365.0 | 4.31× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| zeros like: dtype=int | 8 elements | 780.0 | 180.0 | 4.33× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,420.0 | 3,325.0 | 4.34× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| cumsum | 1,024 elements | 4,429.0 | 1,011.0 | 4.38× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,710.0 | 6,315.0 | 4.39× faster |
| zeros like: dtype=float | 8 elements | 790.0 | 180.0 | 4.39× faster |
| std | 1,024 elements | 5,900.5 | 1,342.5 | 4.40× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,335.0 | 530.0 | 4.41× faster |
| linspace: endpoint=False | 512 samples | 2,865.0 | 650.0 | 4.41× faster |
| operator.matmul | 3 elements | 434.0 | 98.0 | 4.43× faster |
| zeros like: dtype=int | 512 elements | 975.0 | 220.0 | 4.43× faster |
| Output reuse: prod | 512 × 3, float64 | 4,280.0 | 960.0 | 4.46× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 190.0 | 4.47× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,405.0 | 1,650.0 | 4.49× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 970.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: var correction | 512 × 3, float64 | 15,145.0 | 3,345.0 | 4.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 370.0 | 4.54× faster |
| 2D vector cross product | pre-existing rows | 353.3 | 77.5 | 4.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,000.0 | 2,400.0 | 4.58× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,560.0 | 340.0 | 4.59× faster |
| interp.unordered | 3 elements | 552.5 | 120.0 | 4.60× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,565.0 | 5,965.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| repeat | 3 elements | 650.0 | 139.0 | 4.68× faster |
| meshgrid | two 3-element vectors | 7,292.5 | 1,558.5 | 4.68× faster |
| interp | 3 elements | 581.5 | 123.0 | 4.73× faster |
| argwhere | 1,024 elements | 3,481.5 | 735.3 | 4.73× faster |
| rad2deg | 1,024 elements | 1,245.5 | 262.5 | 4.74× faster |
| inner | 3 elements | 434.5 | 91.5 | 4.75× faster |
| degrees | 1,024 elements | 1,253.5 | 262.8 | 4.77× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,705.0 | 985.0 | 4.78× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,050.0 | 2,300.0 | 4.80× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,960.0 | 1,030.0 | 4.82× faster |
| zeros like: dtype=float | 512 elements | 965.0 | 200.0 | 4.83× faster |
| array | 1,024 elements | 19,412.0 | 3,997.2 | 4.86× faster |
| 3D vector dot product | pre-existing rows | 376.4 | 77.5 | 4.86× faster |
| cross | 1,024 × 3 | 16,226.0 | 3,289.7 | 4.93× faster |
| Array method: mean | 1,024 elements | 1,567.0 | 317.5 | 4.94× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,434.9 | 5,550.0 | 4.94× faster |
| 2D vector dot product | pre-existing rows | 361.4 | 73.0 | 4.95× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,560.0 | 5,540.0 | 4.97× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,365.0 | 5,270.0 | 5.00× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,885.0 | 970.0 | 5.04× faster |
| dot | 3 elements | 387.4 | 76.7 | 5.05× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,885.0 | 5,510.0 | 5.06× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,660.0 | 5,060.0 | 5.07× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,989.9 | 5,510.0 | 5.08× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,265.0 | 640.0 | 5.10× faster |
| linalg.det | 32 × 32 | 6,291.2 | 1,222.2 | 5.15× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,030.0 | 200.0 | 5.15× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 205.0 | 5.17× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 200.0 | 5.20× faster |
| Output reuse: isneginf | 8 × 3, float64 | 890.0 | 170.0 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,715.0 | 5.25× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,540.0 | 5,050.0 | 5.26× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 510.0 | 5.27× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,690.0 | 510.0 | 5.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,170.0 | 600.0 | 5.28× faster |
| zeros like | 1,024 elements | 975.8 | 184.3 | 5.29× faster |
| determinant | 32 × 32 | 6,379.6 | 1,203.2 | 5.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,645.0 | 5,020.0 | 5.31× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,860.0 | 350.0 | 5.31× faster |
| broadcast to | 1,024 elements | 2,030.5 | 379.5 | 5.35× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,745.0 | 510.0 | 5.38× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,870.0 | 345.0 | 5.42× faster |
| Output reuse: amin | 512 × 3, float64 | 8,480.0 | 1,560.0 | 5.44× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,360.0 | 250.0 | 5.44× faster |
| hstack | 3 elements | 907.9 | 166.0 | 5.47× faster |
| Array method: mean | 3 elements | 1,394.5 | 254.0 | 5.49× faster |
| Array protocol: contains | 1,024 int64 elements | 1,192.3 | 217.1 | 5.49× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,930.0 | 1,260.0 | 5.50× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,550.0 | 1,720.0 | 5.55× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 190.0 | 5.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 550.0 | 5.64× faster |
| diagflat | 32 elements | 2,573.5 | 452.5 | 5.69× faster |
| 2D vector squared length | pre-existing rows | 413.7 | 72.6 | 5.70× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,430.0 | 2,350.0 | 5.71× faster |
| Output reuse: prod | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| Arguments: unique options | 512 elements | 16,635.0 | 2,895.0 | 5.75× faster |
| Output reuse: sum | 8 × 3, float64 | 1,380.0 | 240.0 | 5.75× faster |
| 3D vector squared length | pre-existing rows | 407.2 | 70.5 | 5.78× faster |
| ravel multi index | 1,024 elements | 3,728.0 | 641.5 | 5.81× faster |
| squared length | 3 elements | 407.4 | 70.1 | 5.81× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.0 | 1,730.0 | 5.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,295.0 | 1,765.0 | 5.83× faster |
| unique: return index, return counts, return inverse | 512 elements | 18,160.0 | 3,110.0 | 5.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,110.0 | 1,730.0 | 5.84× faster |
| isclose | 1,024 elements | 10,327.0 | 1,759.0 | 5.87× faster |
| ones | 3 elements | 546.7 | 92.4 | 5.92× faster |
| nansum | 1,024 elements, finite/NaN | 4,322.0 | 726.0 | 5.95× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,695.0 | 280.0 | 6.05× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| linspace: dtype=int64 | 8 samples | 3,320.0 | 540.0 | 6.15× faster |
| unique: return index | 8 elements | 2,770.0 | 450.0 | 6.16× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,115.0 | 180.0 | 6.19× faster |
| around | 3 elements | 743.5 | 120.0 | 6.20× faster |
| Output reuse: all | 8 × 3, float64 | 1,370.0 | 220.0 | 6.23× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,005.0 | 320.0 | 6.27× faster |
| linspace | 1,024 elements | 3,143.5 | 499.8 | 6.29× faster |
| argmax | 3 elements | 776.5 | 122.5 | 6.34× faster |
| Output reuse: amin | 8 × 3, float64 | 1,460.0 | 230.0 | 6.35× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,270.0 | 200.0 | 6.35× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,180.0 | 810.0 | 6.40× faster |
| ones like | 3 elements | 770.5 | 120.0 | 6.42× faster |
| argmin | 3 elements | 790.5 | 123.0 | 6.43× faster |
| sum | 1,024 elements | 1,119.6 | 172.7 | 6.48× faster |
| diagflat | 3 elements | 2,237.0 | 344.5 | 6.49× faster |
| linspace: dtype=float64 | 8 samples | 2,860.0 | 440.0 | 6.50× faster |
| outer | 3 elements | 1,101.0 | 169.0 | 6.51× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,110.0 | 170.0 | 6.53× faster |
| random.uniform | 3 elements | 1,169.5 | 177.0 | 6.61× faster |
| allclose | 1,024 elements | 11,497.0 | 1,706.0 | 6.74× faster |
| Output reuse: any | 8 × 3, float64 | 1,420.0 | 210.0 | 6.76× faster |
| searchsorted | 3 elements | 660.5 | 97.0 | 6.81× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,330.0 | 1,810.0 | 6.81× faster |
| argsort | 3 elements, non-monotonic | 887.0 | 130.0 | 6.82× faster |
| tile | 1,024 elements | 2,242.0 | 325.5 | 6.89× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 445.0 | 6.92× faster |
| linspace: endpoint=False | 8 samples | 2,445.0 | 350.0 | 6.99× faster |
| isneginf | 3 elements | 825.0 | 118.0 | 6.99× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,700.0 | 1,100.0 | 7.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,120.0 | 160.0 | 7.00× faster |
| linspace: retstep=True | 8 samples | 2,670.0 | 380.0 | 7.03× faster |
| round | 3 elements | 670.8 | 94.9 | 7.07× faster |
| fabs | 1,024 elements | 2,146.0 | 303.0 | 7.08× faster |
| zeros like | 3 elements | 680.8 | 96.1 | 7.08× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,100.0 | 7.09× faster |
| any | 3 elements | 1,190.5 | 167.5 | 7.11× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,285.0 | 180.0 | 7.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,325.0 | 180.0 | 7.36× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,845.0 | 250.0 | 7.38× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,750.0 | 1,050.0 | 7.38× faster |
| Arguments: interp period | 8 elements | 6,050.0 | 810.0 | 7.47× faster |
| cumsum | 3 elements | 1,016.0 | 134.5 | 7.55× faster |
| prod | 3 elements | 947.0 | 125.0 | 7.58× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,070.0 | 405.0 | 7.58× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,470.0 | 190.0 | 7.74× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,750.0 | 1,000.0 | 7.75× faster |
| ptp | 3 elements | 1,384.5 | 177.5 | 7.80× faster |
| interp.unordered | 1,024 elements | 43,703.0 | 5,442.5 | 8.03× faster |
| cumprod | 3 elements | 956.9 | 118.9 | 8.05× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 900.0 | 8.11× faster |
| squared distance | 3 elements | 621.4 | 76.5 | 8.12× faster |
| any | 1,024 elements | 1,352.5 | 166.5 | 8.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,870.0 | 230.0 | 8.13× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 800.0 | 8.25× faster |
| indices | 2 × 2 | 1,712.0 | 206.5 | 8.29× faster |
| amax | 3 elements | 917.9 | 109.9 | 8.35× faster |
| 2D vector squared distance | pre-existing rows | 648.7 | 76.9 | 8.44× faster |
| interp.periodic | 3 elements | 5,650.5 | 667.5 | 8.47× faster |
| amin | 3 elements | 912.2 | 107.5 | 8.49× faster |
| 3D vector squared distance | pre-existing rows | 648.3 | 76.4 | 8.49× faster |
| mean | 1,024 elements | 1,877.5 | 218.5 | 8.59× faster |
| sum | 3 elements | 948.1 | 110.1 | 8.61× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,600.0 | 750.0 | 8.80× faster |
| isposinf | 3 elements | 1,038.5 | 118.0 | 8.80× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,940.0 | 220.0 | 8.82× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,100.0 | 800.0 | 8.88× faster |
| roll | 1,024 elements | 4,508.0 | 493.5 | 9.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,309.9 | 250.0 | 9.24× faster |
| 2D vector length (norm) | pre-existing rows | 782.7 | 83.7 | 9.35× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,500.0 | 800.0 | 9.38× faster |
| Output reuse: any | 512 × 3, float64 | 4,890.0 | 520.0 | 9.40× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,420.0 | 255.0 | 9.49× faster |
| clip | 3 elements | 1,388.5 | 146.3 | 9.49× faster |
| linalg.norm | 3 elements | 757.0 | 79.3 | 9.55× faster |
| 3D vector length (norm) | pre-existing rows | 797.8 | 83.5 | 9.55× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,800.0 | 700.0 | 9.71× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,800.0 | 700.0 | 9.71× faster |
| 3D vector distance | pre-existing rows | 1,045.4 | 107.6 | 9.72× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,935.0 | 910.0 | 9.82× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,685.0 | 170.0 | 9.91× faster |
| all | 3 elements | 1,126.7 | 112.1 | 10.05× faster |
| distance | 3 elements | 1,094.2 | 108.8 | 10.06× faster |
| 2D vector distance | pre-existing rows | 1,102.7 | 108.5 | 10.16× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,150.0 | 600.0 | 10.25× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,200.0 | 600.0 | 10.33× faster |
| Output reuse: mean | 8 × 3, float64 | 2,480.0 | 240.0 | 10.33× faster |
| Output reuse: all | 512 × 3, float64 | 5,010.0 | 480.0 | 10.44× faster |
| nansum | 3 elements, finite/NaN | 2,299.5 | 220.0 | 10.45× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,300.0 | 600.0 | 10.50× faster |
| mean | 3 elements | 1,658.0 | 155.0 | 10.70× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 1,980.0 | 180.0 | 11.00× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,800.0 | 600.0 | 11.33× faster |
| linalg.det | 3 × 3 | 1,487.5 | 129.8 | 11.46× faster |
| determinant | 3 × 3 | 1,489.6 | 129.1 | 11.54× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,600.0 | 650.0 | 11.69× faster |
| random.randint | 3 elements | 2,672.5 | 223.0 | 11.98× faster |
| linspace | 3 elements | 2,448.8 | 200.0 | 12.24× faster |
| unique: return counts | 8 elements | 5,025.0 | 410.0 | 12.26× faster |
| 3D vector normalization | pre-existing rows | 1,186.5 | 96.6 | 12.28× faster |
| unique: axis=0, return counts | 512 × 2 | 136,575.0 | 10,970.0 | 12.45× faster |
| normalize | 3 elements | 1,165.7 | 91.1 | 12.80× faster |
| Output reuse: var | 8 × 3, float64 | 5,645.0 | 435.0 | 12.98× faster |
| Output reuse: std | 8 × 3, float64 | 5,970.0 | 460.0 | 12.98× faster |
| roll | 3 elements | 4,194.5 | 319.0 | 13.15× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,965.0 | 225.0 | 13.18× faster |
| 2D vector normalization | pre-existing rows | 1,198.8 | 90.7 | 13.22× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 149,774.9 | 11,300.0 | 13.25× faster |
| unique: axis=0, return index | 512 × 2 | 148,749.9 | 11,170.0 | 13.32× faster |
| argwhere | 3 elements | 1,554.7 | 116.3 | 13.37× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,830.0 | 580.0 | 13.50× faster |
| Arguments: unique equal nan | 8 elements | 5,280.0 | 385.0 | 13.71× faster |
| tile | 3 elements | 1,965.0 | 139.5 | 14.09× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,389.9 | 665.0 | 14.12× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,800.0 | 380.0 | 15.26× faster |
| nanmax | 3 elements, finite/NaN | 1,696.0 | 109.5 | 15.49× faster |
| nanmin | 3 elements, finite/NaN | 1,670.5 | 107.5 | 15.54× faster |
| Array protocol: contains | 3 int64 elements | 1,017.9 | 64.5 | 15.78× faster |
| Arguments: unique options | 8 elements | 9,335.0 | 590.0 | 15.82× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,130.0 | 385.0 | 15.92× faster |
| Arguments: std correction | 8 × 3, float64 | 5,750.0 | 350.0 | 16.43× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,735.0 | 11,450.0 | 16.83× faster |
| Arguments: var correction | 8 × 3, float64 | 5,805.0 | 340.0 | 17.07× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,010.0 | 340.0 | 17.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,710.0 | 320.0 | 17.84× faster |
| unique | 3 elements | 4,800.0 | 229.7 | 20.90× faster |
| std | 3 elements | 5,125.5 | 213.0 | 24.06× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 20,480.0 | 680.0 | 30.12× faster |
| unique: axis=0, return index | 8 × 2 | 16,960.0 | 540.0 | 31.41× faster |
| isclose | 3 elements | 8,356.5 | 264.5 | 31.59× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,844.9 | 690.0 | 33.11× faster |
| unique: axis=0, return counts | 8 × 2 | 19,140.0 | 555.0 | 34.49× faster |
| allclose | 3 elements | 9,611.0 | 148.0 | 64.94× faster |
| 3D vector cross product | pre-existing rows | 11,432.0 | 99.8 | 114.55× faster |
| cross | 3 elements | 11,030.0 | 94.1 | 117.22× faster |
| Array protocol: repr | 3 int64 elements | 13,080.5 | 106.8 | 122.48× faster |
| coplanar | 4 points | 13,541.0 | 52.0 | 260.40× faster |
| coplanar | 1,024 points | 679,753.9 | 980.5 | 693.27× faster |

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
