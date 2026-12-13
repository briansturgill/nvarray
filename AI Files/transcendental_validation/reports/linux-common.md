# nvarray common-path full benchmark (aarch64, linux)

**2026-12-12 21:14 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1968/1997**
Median nvarray vs NumPy: **2.14× faster** · Average nvarray vs NumPy: **3.66× faster**

This build disables handwritten ARM NEON kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: min **NumPy wins** | 1,024 elements | 481.0 | 873.4 | 1.82× slower |
| Array method: max **NumPy wins** | 1,024 elements | 473.6 | 852.9 | 1.80× slower |
| fmin.different **NumPy wins** | 1,024 elements | 480.0 | 840.5 | 1.75× slower |
| fmin **NumPy wins** | 1,024 elements | 508.5 | 882.0 | 1.73× slower |
| fmax **NumPy wins** | 1,024 elements | 504.5 | 874.0 | 1.73× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,204.8 | 2,014.4 | 1.67× slower |
| minimum **NumPy wins** | 1,024 elements | 451.7 | 705.2 | 1.56× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,374.7 | 2,069.0 | 1.51× slower |
| maximum **NumPy wins** | 1,024 elements | 476.9 | 687.7 | 1.44× slower |
| divide **NumPy wins** | 1,024 elements | 476.0 | 681.3 | 1.43× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 790.0 | 1,090.0 | 1.38× slower |
| true divide **NumPy wins** | 1,024 elements | 479.0 | 651.5 | 1.36× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 840.0 | 1,080.0 | 1.29× slower |
| ptp **NumPy wins** | 1,024 elements | 1,765.0 | 2,222.5 | 1.26× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 860.0 | 1,080.0 | 1.26× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 840.0 | 1,020.0 | 1.21× slower |
| sqrt **NumPy wins** | 1,024 elements | 612.4 | 742.0 | 1.21× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 850.0 | 1,025.0 | 1.21× slower |
| Output reuse: minimum **NumPy wins** | 512 × 3, float64 | 830.0 | 970.0 | 1.17× slower |
| Output reuse: maximum **NumPy wins** | 512 × 3, float64 | 890.0 | 970.0 | 1.09× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.0 | 73.5 | 1.05× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.5 | 56.0 | 1.05× slower |
| asarray **NumPy wins** | 1,024 elements | 69.0 | 72.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 70.5 | 73.0 | 1.04× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.7 | 55.6 | 1.04× slower |
| asarray **NumPy wins** | 3 elements | 71.0 | 71.5 | 1.01× slower |
| sqrt out | 512 elements | 480.0 | 480.0 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Output reuse: power | 512 × 3, float64 | 10,685.0 | 10,625.0 | 1.01× faster |
| Array method: tolist | 3 elements | 128.0 | 125.9 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 9,600.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,200.0 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 72,841.0 | 70,230.5 | 1.04× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 960.0 | 1.05× faster |
| Array protocol: reversed | 3 int64 elements | 275.1 | 260.1 | 1.06× faster |
| Array method: tolist | 1,024 elements | 15,961.5 | 15,046.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 89,469.0 | 84,132.0 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 9,100.0 | 1.08× faster |
| Arguments: asarray copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Arguments: asarray copy | 512 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,500.0 | 1.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 10,200.0 | 9,400.0 | 1.09× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 8,500.0 | 1.09× faster |
| Array method: tobytes | 1,024 elements | 220.6 | 202.4 | 1.09× faster |
| Array method: tobytes | 3 elements | 99.9 | 91.5 | 1.09× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,030.0 | 10,080.0 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,395.5 | 65,622.5 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,500.0 | 1.11× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,500.0 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 59,028.5 | 53,174.5 | 1.11× faster |
| bincount | 1,024 elements | 1,326.5 | 1,181.0 | 1.12× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,075.0 | 11,610.0 | 1.13× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,650.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 247.5 | 218.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 8,400.0 | 1.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,255.0 | 6,345.0 | 1.14× faster |
| Array method: transpose | 3 elements | 183.0 | 160.0 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,130.0 | 1,860.0 | 1.15× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,035.0 | 11,350.0 | 1.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 8,350.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 2,600.0 | 1.15× faster |
| logical and | 1,024 elements | 787.6 | 678.1 | 1.16× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 430.0 | 1.16× faster |
| Array method: transpose | 1,024 elements | 182.0 | 156.5 | 1.16× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,320.0 | 11,440.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 420.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,300.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,300.0 | 1.17× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 400.0 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,600.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 2,600.0 | 1.19× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 385.0 | 1.19× faster |
| Arguments: bincount weights | 512 elements | 980.0 | 820.0 | 1.20× faster |
| fromiter | 1,024 elements | 13,522.5 | 11,286.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 500.0 | 1.20× faster |
| interp | 1,024 elements | 3,334.5 | 2,772.5 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,900.0 | 1.21× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 390.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 9,800.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 141.0 | 116.0 | 1.22× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,300.0 | 1.22× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 5,690.0 | 1.22× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,700.0 | 1.22× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 2,700.0 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| zeros | 1,024 elements | 205.3 | 167.1 | 1.23× faster |
| pow | 1,024 elements | 6,813.3 | 5,537.5 | 1.23× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 2,600.0 | 1.23× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 390.0 | 1.23× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 12,700.0 | 10,300.0 | 1.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 9,750.0 | 1.24× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 800.0 | 1.25× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 400.0 | 1.25× faster |
| power | 1,024 elements | 6,879.9 | 5,497.8 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,791.5 | 1,429.5 | 1.25× faster |
| amax | 1,024 elements | 1,017.9 | 811.7 | 1.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,800.0 | 10,200.0 | 1.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,300.0 | 1.26× faster |
| amin | 1,024 elements | 1,015.5 | 801.6 | 1.27× faster |
| operator.right shift | 1,024 elements | 564.9 | 445.2 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,600.0 | 1.27× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 7,300.0 | 1.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 219.0 | 171.9 | 1.27× faster |
| right shift | 1,024 elements | 548.4 | 430.4 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,200.0 | 21,300.0 | 1.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,210.0 | 21,300.0 | 1.28× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,250.0 | 1.28× faster |
| Array method: ravel | 1,024 elements | 113.5 | 88.5 | 1.28× faster |
| Array method: ravel | 3 elements | 119.7 | 93.3 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 240.0 | 1.29× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 7,300.0 | 1.30× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 230.0 | 1.30× faster |
| unique | 1,024 elements | 8,195.0 | 6,272.8 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,600.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 2,400.0 | 1.31× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,045.0 | 795.0 | 1.31× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 8,900.0 | 1.31× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,000.0 | 3,800.0 | 1.32× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 4,400.0 | 1.32× faster |
| concatenate | 3 elements | 406.5 | 308.0 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,650.0 | 2,000.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 176.4 | 132.7 | 1.33× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 28,740.0 | 21,595.0 | 1.33× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 450.0 | 1.33× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,270.0 | 950.0 | 1.34× faster |
| floor | 1,024 elements | 386.2 | 288.8 | 1.34× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 710.0 | 1.34× faster |
| add | 1,024 elements | 432.4 | 322.9 | 1.34× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,600.0 | 1.35× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,950.0 | 21,430.0 | 1.35× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,150.0 | 850.0 | 1.35× faster |
| integer negative | 1,024 elements, int64 | 376.1 | 277.4 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,420.0 | 20,220.0 | 1.36× faster |
| nvarray | 3 elements | 130.2 | 96.0 | 1.36× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| absolute | 1,024 elements | 374.6 | 275.6 | 1.36× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,379.3 | 1,014.5 | 1.36× faster |
| empty | 1,024 elements | 149.9 | 110.0 | 1.36× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,200.0 | 1.36× faster |
| Output reuse: clip | 512 × 3, float64 | 1,815.0 | 1,330.0 | 1.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,750.0 | 8,600.0 | 1.37× faster |
| subtract | 1,024 elements | 452.8 | 331.4 | 1.37× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,105.0 | 21,270.0 | 1.37× faster |
| arange | 1,024 elements | 629.8 | 459.7 | 1.37× faster |
| Output reuse: cos | 512 × 3, float64 | 5,515.0 | 4,020.0 | 1.37× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 510.0 | 1.37× faster |
| integer floor divide | 1,024 elements, int64 | 1,190.7 | 866.0 | 1.37× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| in-place power | 3 elements | 550.0 | 400.0 | 1.38× faster |
| Arguments: bincount weights | 8 elements | 385.0 | 280.0 | 1.38× faster |
| abs | 1,024 elements | 380.7 | 276.8 | 1.38× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 8,500.0 | 1.38× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,375.1 | 20,575.0 | 1.38× faster |
| arctan | 1,024 elements | 3,497.0 | 2,535.5 | 1.38× faster |
| exp | 1,024 elements | 3,427.0 | 2,483.0 | 1.38× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,935.0 | 20,240.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,340.0 | 970.0 | 1.38× faster |
| logical xor | 1,024 elements | 853.2 | 617.2 | 1.38× faster |
| round.decimals | 1,024 elements | 2,365.5 | 1,711.0 | 1.38× faster |
| multiply | 1,024 elements | 445.4 | 322.1 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| trunc | 1,024 elements | 446.0 | 322.0 | 1.39× faster |
| negative | 1,024 elements | 370.0 | 266.9 | 1.39× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,050.0 | 2,200.0 | 1.39× faster |
| flip | 3 elements | 365.0 | 262.5 | 1.39× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| flip | 1,024 elements | 366.5 | 263.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,150.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 350.0 | 250.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,200.0 | 3,700.0 | 1.41× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 4,160.0 | 1.41× faster |
| nvarray | 1,024 elements | 204.8 | 145.5 | 1.41× faster |
| count nonzero | 1,024 elements | 509.0 | 361.5 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,850.0 | 8,400.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 850.0 | 1.41× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 12,000.0 | 8,500.0 | 1.41× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,455.0 | 5,280.0 | 1.41× faster |
| hypot | 1,024 elements | 4,430.0 | 3,135.7 | 1.41× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,450.0 | 8,100.0 | 1.41× faster |
| log2 | 1,024 elements | 3,829.0 | 2,708.5 | 1.41× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 8,400.0 | 1.42× faster |
| Array method: reshape | 3 elements | 169.0 | 119.2 | 1.42× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 12,350.0 | 8,700.0 | 1.42× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,520.0 | 1.42× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 7,600.0 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 570.0 | 1.42× faster |
| zeros | 3 elements | 130.4 | 91.6 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,250.0 | 1,570.0 | 1.43× faster |
| ceil | 1,024 elements | 393.1 | 274.1 | 1.43× faster |
| squeeze | 1 × 3 | 265.0 | 184.0 | 1.44× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,835.0 | 4,040.0 | 1.44× faster |
| integer minimum | 1,024 elements, int64 | 418.7 | 289.8 | 1.44× faster |
| sin out | 512 elements | 2,370.0 | 1,640.0 | 1.45× faster |
| atleast 1d | 1,024 elements | 215.5 | 149.0 | 1.45× faster |
| square | 1,024 elements | 459.5 | 317.5 | 1.45× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,600.0 | 8,700.0 | 1.45× faster |
| random.seed | seed value | 1,378.5 | 951.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,900.0 | 2,000.0 | 1.45× faster |
| Arguments: fromiter count | 8 Python integers | 580.0 | 400.0 | 1.45× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,895.1 | 2,680.0 | 1.45× faster |
| concatenate | 1,024 elements | 748.5 | 515.0 | 1.45× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 3,170.0 | 1.45× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| where(condition): 1d | 8 elements | 320.0 | 220.0 | 1.45× faster |
| empty | 3 elements | 125.3 | 86.1 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,902.5 | 1,994.0 | 1.46× faster |
| integer remainder | 1,024 elements, int64 | 1,626.2 | 1,115.0 | 1.46× faster |
| integer operator.negative | 1,024 elements, int64 | 382.0 | 261.9 | 1.46× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,110.0 | 760.0 | 1.46× faster |
| arctan2 | 1,024 elements | 8,823.5 | 6,040.1 | 1.46× faster |
| argmax | 1,024 elements | 1,115.5 | 762.5 | 1.46× faster |
| divmod | 1,024 elements | 5,474.6 | 3,741.9 | 1.46× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,050.0 | 1.46× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 750.0 | 1.47× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,500.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,850.0 | 1.47× faster |
| integer less equal | 1,024 elements, int64 | 398.6 | 270.3 | 1.47× faster |
| isfinite | 1,024 elements | 409.0 | 276.5 | 1.48× faster |
| log | 1,024 elements | 3,884.5 | 2,625.0 | 1.48× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,140.0 | 770.0 | 1.48× faster |
| atleast 1d | 3 elements | 222.5 | 150.0 | 1.48× faster |
| rint | 1,024 elements | 448.0 | 302.0 | 1.48× faster |
| integer equal | 1,024 elements, int64 | 401.8 | 270.8 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,214.3 | 818.0 | 1.48× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,550.0 | 1.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,220.0 | 820.0 | 1.49× faster |
| operator.divmod | 1,024 elements | 1,920.4 | 1,287.7 | 1.49× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.0 | 610.0 | 1.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 375.0 | 1.49× faster |
| var | 1,024 elements | 5,983.0 | 4,004.5 | 1.49× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 9,100.0 | 1.49× faster |
| radians | 3 elements | 216.6 | 144.5 | 1.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,350.0 | 900.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 7,000.0 | 1.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 7,000.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,550.0 | 1,700.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 200.0 | 1.50× faster |
| Output reuse: add | 512 × 3, float64 | 685.0 | 455.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,800.0 | 3,850.0 | 1.51× faster |
| integer mod | 1,024 elements, int64 | 1,646.3 | 1,090.5 | 1.51× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 450.0 | 1.51× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,200.0 | 4,100.0 | 1.51× faster |
| integer divmod | 1,024 elements, int64 | 1,908.0 | 1,261.6 | 1.51× faster |
| isnan | 1,024 elements | 426.5 | 282.0 | 1.51× faster |
| Arguments: transpose axes | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| sin | 1,024 elements | 3,944.1 | 2,593.4 | 1.52× faster |
| Output reuse: subtract | 512 × 3, float64 | 685.0 | 450.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 400.0 | 1.53× faster |
| var | 3 elements | 5,303.5 | 3,477.5 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,505.0 | 4,915.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| integer less | 1,024 elements, int64 | 395.7 | 259.0 | 1.53× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 7,000.0 | 1.53× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 7,000.0 | 1.53× faster |
| logical not | 1,024 elements | 706.9 | 462.3 | 1.53× faster |
| integer operator.equal | 1,024 elements, int64 | 414.9 | 271.0 | 1.53× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,350.0 | 1.53× faster |
| isinf | 1,024 elements | 426.0 | 278.0 | 1.53× faster |
| float64 | scalar 1,024 | 129.5 | 84.5 | 1.53× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,655.0 | 1,077.4 | 1.54× faster |
| float64 | scalar 3 | 131.5 | 85.5 | 1.54× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 195.0 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| integer maximum | 1,024 elements, int64 | 424.2 | 274.6 | 1.54× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 375.0 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| indices | 32 × 32 | 2,389.0 | 1,541.0 | 1.55× faster |
| random.rand | 1,024 elements | 3,901.0 | 2,516.0 | 1.55× faster |
| array | 3 elements | 222.9 | 143.5 | 1.55× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,200.0 | 7,850.0 | 1.55× faster |
| Array protocol: unpickle | 3 int64 elements | 2,494.8 | 1,604.5 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,360.0 | 1.56× faster |
| equal | 1,024 elements | 402.7 | 258.6 | 1.56× faster |
| less equal | 1,024 elements | 412.4 | 264.7 | 1.56× faster |
| Array method: astype | 1,024 elements | 477.3 | 306.2 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,650.0 | 8,100.0 | 1.56× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 275.0 | 1.56× faster |
| greater | 1,024 elements | 404.9 | 258.7 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| deg2rad | 3 elements | 225.3 | 143.9 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,700.0 | 8,100.0 | 1.57× faster |
| mod | 3 elements | 262.5 | 167.3 | 1.57× faster |
| Array method: copy | 3 elements | 173.4 | 110.5 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 6,300.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,400.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| remainder | 3 elements | 262.6 | 166.9 | 1.57× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 3,540.0 | 1.57× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,650.0 | 7,400.0 | 1.57× faster |
| iterable | 1,024 elements | 116.5 | 74.0 | 1.57× faster |
| pow | 3 elements | 259.0 | 164.5 | 1.57× faster |
| integer greater equal | 1,024 elements, int64 | 405.5 | 257.5 | 1.57× faster |
| integer greater | 1,024 elements, int64 | 417.9 | 265.3 | 1.58× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,325.0 | 840.0 | 1.58× faster |
| Array method: copy | 1,024 elements | 325.7 | 206.4 | 1.58× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 14,050.0 | 8,900.0 | 1.58× faster |
| degrees | 3 elements | 215.9 | 136.7 | 1.58× faster |
| left shift | 1,024 elements | 540.3 | 342.0 | 1.58× faster |
| power | 3 elements | 260.1 | 164.6 | 1.58× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,400.0 | 2,150.0 | 1.58× faster |
| iterable | 3 elements | 115.5 | 73.0 | 1.58× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| greater equal | 1,024 elements | 408.3 | 257.8 | 1.58× faster |
| floor divide | 1,024 elements | 4,820.8 | 3,043.7 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,450.0 | 4,700.0 | 1.59× faster |
| integer operator.less | 1,024 elements, int64 | 410.1 | 258.6 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,200.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 6,600.0 | 1.59× faster |
| rad2deg | 3 elements | 217.9 | 136.9 | 1.59× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,080.0 | 1,935.0 | 1.59× faster |
| Array method: all | 1,024 elements | 777.5 | 487.7 | 1.59× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 370.0 | 1.59× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| vecdot | 1,024 elements | 878.0 | 550.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,400.0 | 6,500.0 | 1.60× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 750.0 | 1.60× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,000.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Arguments: take clip | 512 × 3, float64 | 1,970.0 | 1,230.0 | 1.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 1,900.0 | 1.61× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 5,900.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,600.0 | 7,200.0 | 1.61× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 180.0 | 1.61× faster |
| subtract | 3 elements | 243.7 | 151.1 | 1.61× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 310.0 | 1.61× faster |
| around.decimals | 1,024 elements | 2,252.0 | 1,396.0 | 1.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,210.0 | 750.0 | 1.61× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 840.0 | 520.0 | 1.62× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 520.0 | 1.62× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 840.0 | 520.0 | 1.62× faster |
| multiply | 3 elements | 241.7 | 149.6 | 1.62× faster |
| cos | 1,024 elements | 4,191.6 | 2,590.9 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| fromiter | 3 elements | 431.0 | 266.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 6,900.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| less | 1,024 elements | 430.9 | 265.1 | 1.63× faster |
| integer operator.greater equal | 1,024 elements, int64 | 422.2 | 259.2 | 1.63× faster |
| frombuffer.writable | 3 elements | 204.5 | 125.5 | 1.63× faster |
| bincount | 3 elements | 270.0 | 165.5 | 1.63× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 9,000.0 | 1.63× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,750.0 | 1.64× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,200.0 | 1.64× faster |
| integer operator.greater | 1,024 elements, int64 | 424.1 | 258.7 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| tan | 1,024 elements | 4,573.5 | 2,783.8 | 1.64× faster |
| arcsin | 1,024 elements | 4,097.0 | 2,492.5 | 1.64× faster |
| integer add | 1,024 elements, int64 | 468.8 | 284.7 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 485.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,300.0 | 2,000.0 | 1.65× faster |
| Array method: flatten | 3 elements | 176.6 | 106.9 | 1.65× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,300.0 | 1.65× faster |
| Output reuse: log2 | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| integer abs | 1,024 elements, int64 | 440.4 | 266.5 | 1.65× faster |
| bitwise xor | 1,024 elements | 475.6 | 287.2 | 1.66× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,850.0 | 7,150.0 | 1.66× faster |
| bitwise invert | 1,024 elements | 443.4 | 267.5 | 1.66× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 6,450.0 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,610.0 | 970.0 | 1.66× faster |
| integer subtract | 1,024 elements, int64 | 465.8 | 280.6 | 1.66× faster |
| integer not equal | 1,024 elements, int64 | 429.6 | 258.6 | 1.66× faster |
| Array method: flatten | 1,024 elements | 324.5 | 195.3 | 1.66× faster |
| bitwise not | 1,024 elements | 447.5 | 269.2 | 1.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,500.0 | 2,700.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 1,800.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place right shift | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: divide | 512 × 3, float64 | 750.0 | 450.0 | 1.67× faster |
| frombuffer.writable | 1,024 elements | 207.0 | 124.0 | 1.67× faster |
| operator.left shift | 1,024 elements | 551.8 | 330.2 | 1.67× faster |
| take | 1,024 elements | 1,427.0 | 853.0 | 1.67× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,430.0 | 9,220.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,150.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,150.0 | 1.67× faster |
| fmax | 3 elements | 281.5 | 168.0 | 1.68× faster |
| Output reuse: left shift | 512 × 3, int64 | 840.0 | 500.0 | 1.68× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,940.0 | 4,130.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Arguments: empty like shape | 512 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,170.0 | 2,474.2 | 1.69× faster |
| add | 3 elements | 254.5 | 151.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 437.3 | 259.2 | 1.69× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 9,000.0 | 1.69× faster |
| invert | 1,024 elements | 449.5 | 265.8 | 1.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,950.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 650.0 | 1.69× faster |
| integer absolute | 1,024 elements, int64 | 445.7 | 263.1 | 1.69× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 2,300.0 | 1.70× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 230.0 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 5,600.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 5,700.0 | 1.70× faster |
| trunc | 3 elements | 254.5 | 149.5 | 1.70× faster |
| Output reuse: sqrt | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,050.0 | 1,200.0 | 1.71× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| copysign | 3 elements | 268.5 | 157.0 | 1.71× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 485.7 | 283.9 | 1.71× faster |
| sign | 1,024 elements | 1,140.1 | 665.9 | 1.71× faster |
| square | 3 elements | 253.5 | 148.0 | 1.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,200.0 | 4,200.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,920.0 | 1,120.0 | 1.71× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 175.0 | 1.71× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 175.0 | 1.71× faster |
| 2D vector subtraction | pre-existing rows | 267.3 | 155.8 | 1.72× faster |
| split | 1,024 elements | 4,898.0 | 2,850.0 | 1.72× faster |
| Output reuse: take | 8 × 3, float64 | 1,100.0 | 640.0 | 1.72× faster |
| array split | 1,024 elements | 4,392.5 | 2,551.5 | 1.72× faster |
| fmin | 3 elements | 281.5 | 163.5 | 1.72× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| not equal | 1,024 elements | 445.9 | 258.2 | 1.73× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| bitwise or | 1,024 elements | 499.1 | 288.9 | 1.73× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 490.9 | 283.8 | 1.73× faster |
| integer operator.add | 1,024 elements, int64 | 487.5 | 281.7 | 1.73× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,200.0 | 3,000.0 | 1.73× faster |
| floor divide | 3 elements | 248.9 | 143.5 | 1.73× faster |
| diagonal | 1 × 3 | 498.0 | 287.0 | 1.74× faster |
| Arguments: argsort descending | 512 × 3, float64 | 7,340.1 | 4,230.0 | 1.74× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,440.0 | 3,710.0 | 1.74× faster |
| fabs | 3 elements | 250.0 | 144.0 | 1.74× faster |
| operator.xor | 1,024 elements | 496.9 | 286.1 | 1.74× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,900.0 | 1.74× faster |
| remainder | 1,024 elements | 5,131.6 | 2,951.5 | 1.74× faster |
| mod | 1,024 elements | 5,123.2 | 2,944.8 | 1.74× faster |
| atleast 2d | 3 elements | 412.0 | 236.0 | 1.75× faster |
| unique: return counts | 512 elements | 7,180.0 | 4,110.0 | 1.75× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| integer operator.not equal | 1,024 elements, int64 | 456.9 | 260.3 | 1.76× faster |
| integer operator.subtract | 1,024 elements, int64 | 492.8 | 280.7 | 1.76× faster |
| bitwise and | 1,024 elements | 504.1 | 287.1 | 1.76× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,050.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,150.0 | 650.0 | 1.77× faster |
| integer operator.multiply | 1,024 elements, int64 | 637.0 | 360.0 | 1.77× faster |
| prod | 1,024 elements | 2,418.0 | 1,365.5 | 1.77× faster |
| Output reuse: arccos | 8 × 3, float64 | 390.0 | 220.0 | 1.77× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,800.0 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 800.0 | 450.0 | 1.78× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 500.0 | 1.78× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 2,300.0 | 1.78× faster |
| Arguments: take wrap | 8 × 3, float64 | 820.0 | 460.0 | 1.78× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 230.0 | 1.78× faster |
| integer multiply | 1,024 elements, int64 | 654.2 | 366.8 | 1.78× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.6 | 148.3 | 1.78× faster |
| atleast 2d | 1,024 elements | 401.5 | 225.0 | 1.78× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Arguments: astype dtype | 8 × 3, float64 | 250.0 | 140.0 | 1.79× faster |
| divide | 3 elements | 237.1 | 132.7 | 1.79× faster |
| logical or | 1,024 elements | 746.2 | 417.6 | 1.79× faster |
| log1p | 1,024 elements | 5,297.5 | 2,964.5 | 1.79× faster |
| Output reuse: less equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| sin out | 8 elements | 340.0 | 190.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 285.0 | 1.79× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 4,090.0 | 1.79× faster |
| Output reuse: less | 512 × 3, float64 | 610.0 | 340.0 | 1.79× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 500.0 | 1.80× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 500.0 | 1.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,000.0 | 7,200.0 | 1.81× faster |
| integer operator.invert | 1,024 elements, int64 | 474.1 | 262.5 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,550.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: floor divide | 8 × 3, float64 | 525.0 | 290.0 | 1.81× faster |
| diagonal | 32 × 32 | 511.5 | 282.5 | 1.81× faster |
| empty like | 3 elements | 215.5 | 119.0 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 6,000.0 | 1.82× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 545.0 | 300.0 | 1.82× faster |
| 2D vector addition | pre-existing rows | 268.3 | 147.6 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,400.0 | 6,800.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 340.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 6,500.0 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 477.0 | 260.2 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,600.0 | 6,850.0 | 1.84× faster |
| exp | 3 elements | 254.0 | 138.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| argmin | 1,024 elements | 1,129.0 | 612.5 | 1.84× faster |
| 2D vector component-wise multiplication | pre-existing rows | 280.5 | 152.1 | 1.84× faster |
| operator.divmod | 3 elements | 580.4 | 314.5 | 1.85× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| integer divide | 1,024 elements, int64 | 1,223.7 | 661.5 | 1.85× faster |
| random.uniform | 1,024 elements | 4,838.5 | 2,613.0 | 1.85× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,150.0 | 1,700.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 2,050.0 | 1.85× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,500.0 | 6,200.0 | 1.85× faster |
| ndim | 3 elements | 168.0 | 90.5 | 1.86× faster |
| log1p | 3 elements | 252.5 | 136.0 | 1.86× faster |
| log | 3 elements | 259.0 | 139.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Output reuse: remainder | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| rint | 3 elements | 242.5 | 130.5 | 1.86× faster |
| arctan | 3 elements | 242.0 | 130.0 | 1.86× faster |
| log10 | 3 elements | 260.0 | 139.5 | 1.86× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,238.1 | 663.8 | 1.87× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 6,400.0 | 1.87× faster |
| frombuffer | 3 elements | 230.0 | 123.0 | 1.87× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 235.0 | 1.87× faster |
| expm1 | 3 elements | 257.5 | 137.5 | 1.87× faster |
| true divide | 3 elements | 237.4 | 126.7 | 1.87× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 3,110.0 | 1.87× faster |
| 3D vector addition | pre-existing rows | 278.2 | 148.4 | 1.87× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 2,000.0 | 1.88× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,200.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| logical xor | 3 elements | 247.7 | 132.1 | 1.88× faster |
| arcsin | 3 elements | 244.5 | 130.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| integer true divide | 1,024 elements, int64 | 1,202.3 | 638.0 | 1.88× faster |
| log10 | 1,024 elements | 5,579.5 | 2,958.0 | 1.89× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,700.0 | 6,200.0 | 1.89× faster |
| ndim | 1,024 elements | 168.0 | 89.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,950.0 | 5,800.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,700.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,800.0 | 1.89× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,800.0 | 1.89× faster |
| Array method: astype | 3 elements | 223.3 | 118.2 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,600.0 | 5,600.0 | 1.89× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,650.0 | 1,400.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| log2 | 3 elements | 260.5 | 137.5 | 1.89× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 31,300.0 | 16,510.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,200.0 | 5,900.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 3D vector subtraction | pre-existing rows | 281.7 | 148.0 | 1.90× faster |
| arange | 3 elements | 269.4 | 141.5 | 1.90× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,050.0 | 6,300.0 | 1.91× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.1 | 1,260.0 | 1.91× faster |
| copy | 1,024 elements | 494.5 | 258.5 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| frombuffer | 1,024 elements | 233.0 | 121.5 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 620.0 | 1.92× faster |
| floor | 3 elements | 218.4 | 113.6 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,270.0 | 15,205.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,700.0 | 1.93× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,750.0 | 6,100.0 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 13,100.0 | 6,800.0 | 1.93× faster |
| integer power | 1,024 elements, int64 | 1,487.0 | 769.7 | 1.93× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 3,100.0 | 1.94× faster |
| array split | 3 elements | 3,872.0 | 1,998.5 | 1.94× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,300.0 | 670.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| normalize | 1,024 elements | 1,856.9 | 956.5 | 1.94× faster |
| interp.periodic | 1,024 elements | 24,848.5 | 12,788.5 | 1.94× faster |
| ceil | 3 elements | 219.8 | 112.9 | 1.95× faster |
| integer greater | 3 elements, int64 | 242.3 | 123.8 | 1.96× faster |
| integer pow | 3 elements, int64 | 241.9 | 123.5 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,510.5 | 770.5 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| logical or | 3 elements | 259.0 | 131.8 | 1.97× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,500.0 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 247.0 | 125.5 | 1.97× faster |
| Output reuse: invert | 8 × 3, int64 | 315.0 | 160.0 | 1.97× faster |
| sinh | 3 elements | 253.0 | 128.0 | 1.98× faster |
| where | 1,024 elements | 1,056.1 | 533.2 | 1.98× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,900.0 | 5,500.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,900.0 | 6,000.0 | 1.98× faster |
| Output reuse: not equal | 512 × 3, float64 | 655.0 | 330.0 | 1.98× faster |
| signbit | 1,024 elements | 392.5 | 197.5 | 1.99× faster |
| arctan2 | 3 elements | 257.7 | 129.5 | 1.99× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,835.0 | 920.0 | 1.99× faster |
| integer equal | 3 elements, int64 | 241.5 | 120.8 | 2.00× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,300.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,500.0 | 5,750.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,080.0 | 540.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 700.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 550.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 470.0 | 235.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 255.0 | 2.00× faster |
| hypot | 3 elements | 245.9 | 122.7 | 2.00× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 384.5 | 191.5 | 2.01× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,300.0 | 1,145.0 | 2.01× faster |
| linalg.norm | 1,024 elements | 1,192.2 | 593.4 | 2.01× faster |
| copy | 3 elements | 314.5 | 156.5 | 2.01× faster |
| Array protocol: pickle | 3 int64 elements | 3,866.8 | 1,924.0 | 2.01× faster |
| integer less | 3 elements, int64 | 242.2 | 120.4 | 2.01× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,100.0 | 8,000.0 | 2.01× faster |
| isfinite | 3 elements | 255.5 | 126.5 | 2.02× faster |
| signbit | 3 elements | 249.5 | 123.5 | 2.02× faster |
| arcsinh | 3 elements | 259.0 | 128.0 | 2.02× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 32,430.0 | 16,010.0 | 2.03× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,300.0 | 3,600.0 | 2.03× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,450.0 | 1,700.0 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| integer greater equal | 3 elements, int64 | 243.0 | 119.6 | 2.03× faster |
| integer divmod | 3 elements, int64 | 584.5 | 287.4 | 2.03× faster |
| integer pow | 1,024 elements, int64 | 1,567.2 | 770.3 | 2.03× faster |
| bitwise xor | 3 elements | 240.9 | 118.1 | 2.04× faster |
| fmin.different | 3 elements | 250.5 | 122.5 | 2.04× faster |
| column stack | 1,024 elements | 1,820.0 | 890.0 | 2.04× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 13,100.0 | 6,400.0 | 2.05× faster |
| greater | 3 elements | 253.3 | 123.7 | 2.05× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,000.0 | 7,800.0 | 2.05× faster |
| bitwise and | 3 elements | 245.7 | 119.7 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| isinf | 3 elements | 259.0 | 126.0 | 2.06× faster |
| isnan | 3 elements | 257.0 | 125.0 | 2.06× faster |
| minimum | 3 elements | 259.8 | 126.3 | 2.06× faster |
| 2D vector component-wise division | pre-existing rows | 260.7 | 126.7 | 2.06× faster |
| maximum | 3 elements | 249.2 | 120.9 | 2.06× faster |
| integer floor divide | 3 elements, int64 | 240.6 | 116.7 | 2.06× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 8,000.0 | 2.06× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 3,665.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,800.0 | 2,800.0 | 2.07× faster |
| expm1 | 1,024 elements | 4,105.0 | 1,981.5 | 2.07× faster |
| bitwise or | 3 elements | 245.0 | 118.0 | 2.08× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 16,000.0 | 7,700.0 | 2.08× faster |
| less equal | 3 elements | 247.9 | 119.2 | 2.08× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,725.1 | 15,235.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| integer positive | 3 elements, int64 | 218.3 | 104.5 | 2.09× faster |
| operator.left shift | 3 elements | 269.8 | 129.1 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,750.0 | 7,500.0 | 2.10× faster |
| 3D vector component-wise division | pre-existing rows | 259.2 | 123.4 | 2.10× faster |
| in-place left shift | 1,024 elements | 1,050.5 | 500.0 | 2.10× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,555.0 | 740.0 | 2.10× faster |
| empty like | 1,024 elements | 248.0 | 118.0 | 2.10× faster |
| split | 3 elements | 4,440.0 | 2,110.0 | 2.10× faster |
| cos | 3 elements | 223.4 | 106.1 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| less | 3 elements | 266.9 | 126.4 | 2.11× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 690.0 | 2.12× faster |
| right shift | 3 elements | 247.3 | 116.8 | 2.12× faster |
| integer power | 3 elements, int64 | 251.1 | 118.5 | 2.12× faster |
| integer minimum | 3 elements, int64 | 239.5 | 112.8 | 2.12× faster |
| integer not equal | 3 elements, int64 | 254.4 | 119.7 | 2.13× faster |
| integer less equal | 3 elements, int64 | 254.4 | 119.6 | 2.13× faster |
| not equal | 3 elements | 251.1 | 118.0 | 2.13× faster |
| integer multiply | 3 elements, int64 | 239.7 | 112.4 | 2.13× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,500.0 | 2.13× faster |
| greater equal | 3 elements | 251.0 | 117.4 | 2.14× faster |
| Output reuse: vecdot | 8 × 3, float64 | 685.0 | 320.0 | 2.14× faster |
| isscalar | 1,024 elements | 562.0 | 262.5 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,500.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,800.0 | 840.0 | 2.14× faster |
| logical and | 3 elements | 258.7 | 120.6 | 2.15× faster |
| arccos | 3 elements | 231.4 | 107.7 | 2.15× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 200.0 | 2.15× faster |
| Output reuse: take | 512 × 3, float64 | 2,150.0 | 1,000.0 | 2.15× faster |
| integer add | 3 elements, int64 | 240.7 | 111.9 | 2.15× faster |
| isscalar | 3 elements | 569.5 | 264.5 | 2.15× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 410.0 | 190.0 | 2.16× faster |
| tan | 3 elements | 225.3 | 104.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,800.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| Output reuse: divide | 8 × 3, float64 | 455.0 | 210.0 | 2.17× faster |
| integer operator.power | 3 elements, int64 | 259.6 | 119.6 | 2.17× faster |
| integer subtract | 3 elements, int64 | 241.6 | 111.3 | 2.17× faster |
| integer operator.bitwise or | 3 elements, int64 | 268.8 | 123.7 | 2.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,000.0 | 6,900.0 | 2.17× faster |
| Output reuse: multiply | 8 × 3, float64 | 435.0 | 200.0 | 2.17× faster |
| integer absolute | 3 elements, int64 | 221.2 | 101.7 | 2.18× faster |
| left shift | 3 elements | 254.6 | 116.9 | 2.18× faster |
| size | 3 elements | 209.5 | 96.0 | 2.18× faster |
| size | 1,024 elements | 209.5 | 96.0 | 2.18× faster |
| positive | 3 elements | 217.4 | 99.5 | 2.18× faster |
| equal | 3 elements | 260.8 | 119.0 | 2.19× faster |
| sin | 3 elements | 229.8 | 104.8 | 2.19× faster |
| integer operator.less | 3 elements, int64 | 263.9 | 120.3 | 2.19× faster |
| sign | 3 elements | 232.0 | 105.6 | 2.20× faster |
| integer operator.equal | 3 elements, int64 | 265.2 | 120.6 | 2.20× faster |
| integer operator.less equal | 3 elements, int64 | 278.5 | 126.6 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| Output reuse: fmin | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| integer negative | 3 elements, int64 | 217.7 | 98.9 | 2.20× faster |
| column stack | 3 elements | 1,186.0 | 538.5 | 2.20× faster |
| integer operator.greater | 3 elements, int64 | 263.3 | 119.5 | 2.20× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 5,800.0 | 2.21× faster |
| integer abs | 3 elements, int64 | 213.9 | 96.7 | 2.21× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,400.0 | 5,600.0 | 2.21× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,400.0 | 2.21× faster |
| integer maximum | 3 elements, int64 | 239.6 | 108.2 | 2.21× faster |
| 3D vector absolute value | pre-existing rows | 217.5 | 98.2 | 2.21× faster |
| logical not | 3 elements | 230.4 | 104.0 | 2.22× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 230.0 | 2.22× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,200.0 | 540.0 | 2.22× faster |
| integer operator.greater equal | 3 elements, int64 | 267.0 | 120.1 | 2.22× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,750.0 | 2.23× faster |
| bitwise not | 3 elements | 216.3 | 96.6 | 2.24× faster |
| integer mod | 3 elements, int64 | 253.1 | 113.0 | 2.24× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,250.0 | 2.24× faster |
| integer remainder | 3 elements, int64 | 254.7 | 113.3 | 2.25× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 443.0 | 196.7 | 2.25× faster |
| operator.floordiv | 3 elements | 265.6 | 117.9 | 2.25× faster |
| invert | 3 elements | 219.3 | 97.3 | 2.25× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,240.0 | 550.0 | 2.25× faster |
| Output reuse: round | 8 × 3, float64 | 745.0 | 330.0 | 2.26× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,125.0 | 940.0 | 2.26× faster |
| bitwise invert | 3 elements | 219.5 | 96.8 | 2.27× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 394.2 | 173.8 | 2.27× faster |
| integer operator.positive | 3 elements, int64 | 235.9 | 103.8 | 2.27× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,100.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 5,500.0 | 2.27× faster |
| result type | 1,024 elements | 165.9 | 72.9 | 2.28× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 13,200.0 | 5,800.0 | 2.28× faster |
| result type | 3 elements | 173.2 | 76.1 | 2.28× faster |
| vstack | 1,024 elements | 1,737.5 | 762.5 | 2.28× faster |
| operator.right shift | 3 elements | 279.5 | 122.5 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,700.0 | 2.29× faster |
| operator.xor | 3 elements | 269.4 | 117.4 | 2.29× faster |
| 2D vector unary plus | pre-existing rows | 232.4 | 101.2 | 2.30× faster |
| sqrt | 3 elements | 212.7 | 92.6 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| Output reuse: fmax | 8 × 3, float64 | 450.0 | 195.0 | 2.31× faster |
| integer operator.multiply | 3 elements, int64 | 264.3 | 114.5 | 2.31× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,780.0 | 1,200.0 | 2.32× faster |
| integer operator.not equal | 3 elements, int64 | 280.6 | 120.8 | 2.32× faster |
| arccos | 1,024 elements | 4,370.9 | 1,881.4 | 2.32× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,050.0 | 450.0 | 2.33× faster |
| 3D vector unary plus | pre-existing rows | 243.9 | 104.5 | 2.33× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,750.0 | 1,600.0 | 2.34× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 340.0 | 2.35× faster |
| negative | 3 elements | 219.4 | 93.1 | 2.36× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 1,950.0 | 2.36× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,900.0 | 2.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: copysign | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| integer operator.remainder | 3 elements, int64 | 270.4 | 113.7 | 2.38× faster |
| integer operator.add | 3 elements, int64 | 266.3 | 111.9 | 2.38× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,475.0 | 1,040.0 | 2.38× faster |
| absolute | 3 elements | 218.5 | 91.8 | 2.38× faster |
| copysign | 1,024 elements | 787.5 | 330.5 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 464.5 | 194.8 | 2.38× faster |
| integer operator.subtract | 3 elements, int64 | 265.9 | 111.5 | 2.38× faster |
| integer operator.bitwise and | 3 elements, int64 | 284.9 | 119.2 | 2.39× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,640.0 | 3,195.0 | 2.39× faster |
| 2D vector absolute value | pre-existing rows | 231.4 | 96.7 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 233.3 | 97.4 | 2.40× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,300.0 | 4,300.0 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 500.0 | 2.40× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,805.0 | 750.0 | 2.41× faster |
| diag | 32 elements | 959.5 | 398.5 | 2.41× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,200.0 | 2.42× faster |
| Array method: prod | 3 elements | 430.5 | 178.0 | 2.42× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,400.0 | 4,300.0 | 2.42× faster |
| Array method: min | 3 elements | 361.2 | 149.2 | 2.42× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 950.0 | 2.42× faster |
| Array method: max | 3 elements | 362.8 | 149.5 | 2.43× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,555.0 | 640.0 | 2.43× faster |
| Output reuse: stack | 512 × 3, float64 | 5,130.0 | 2,110.0 | 2.43× faster |
| searchsorted | 1,024 elements | 9,626.0 | 3,957.5 | 2.43× faster |
| integer operator.invert | 3 elements, int64 | 235.0 | 96.5 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| integer operator.absolute | 3 elements, int64 | 232.3 | 94.7 | 2.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,060.0 | 430.0 | 2.47× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,145.0 | 870.0 | 2.47× faster |
| nonzero | 3 elements | 415.5 | 168.0 | 2.47× faster |
| vstack | 3 elements | 1,306.5 | 524.5 | 2.49× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,250.0 | 500.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,800.0 | 2.50× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,000.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,600.0 | 640.0 | 2.50× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 420.0 | 2.50× faster |
| unravel index | 1,024 elements | 1,900.0 | 756.5 | 2.51× faster |
| reshape | 1,024 elements | 524.0 | 208.5 | 2.51× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,900.0 | 1,550.0 | 2.52× faster |
| abs | 3 elements | 233.4 | 92.7 | 2.52× faster |
| unravel index | 3 elements | 550.5 | 218.5 | 2.52× faster |
| Arguments: unique equal nan | 512 elements | 6,980.0 | 2,760.0 | 2.53× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,930.0 | 760.0 | 2.54× faster |
| 3D vector negation | pre-existing rows | 236.3 | 92.9 | 2.54× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,870.0 | 735.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| round.decimals | 3 elements | 1,688.0 | 663.0 | 2.55× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| repeat | 1,024 elements | 1,932.5 | 754.0 | 2.56× faster |
| bool | scalar 3 | 194.0 | 75.5 | 2.57× faster |
| full | 1,024 elements | 753.0 | 293.0 | 2.57× faster |
| where(condition): 2d | 512 × 2 | 4,345.0 | 1,690.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D vector negation | pre-existing rows | 236.2 | 91.8 | 2.57× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.0 | 4,100.0 | 2.57× faster |
| arcsinh | 1,024 elements | 7,090.0 | 2,745.0 | 2.58× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,240.0 | 480.0 | 2.58× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,100.0 | 2.59× faster |
| bool | scalar 1,024 | 194.0 | 75.0 | 2.59× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,400.0 | 1,700.0 | 2.59× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: less equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| around.decimals | 3 elements | 1,596.0 | 616.5 | 2.59× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| diag | 3 elements | 751.0 | 288.5 | 2.60× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,120.0 | 430.0 | 2.60× faster |
| squared distance | 1,024 elements | 1,256.1 | 481.8 | 2.61× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,150.0 | 2.61× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,200.0 | 460.0 | 2.61× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 830.0 | 2.61× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 3,900.0 | 2.62× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,155.0 | 820.0 | 2.63× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 300.0 | 2.63× faster |
| clip | 1,024 elements | 1,625.8 | 616.9 | 2.64× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 1,024 elements | 192.5 | 73.0 | 2.64× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,110.0 | 420.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,250.0 | 850.0 | 2.65× faster |
| array equiv | 1,024 elements | 1,411.5 | 532.5 | 2.65× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,750.0 | 1,410.0 | 2.66× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,810.0 | 680.0 | 2.66× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,120.0 | 420.0 | 2.67× faster |
| array equal | 1,024 elements | 1,177.0 | 440.0 | 2.68× faster |
| shape | 3 elements | 193.0 | 72.0 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.5 | 800.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 17,120.0 | 6,350.0 | 2.70× faster |
| transpose | 16 × 64 | 323.5 | 119.5 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,000.0 | 4,800.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| eye | 32 × 32 | 1,059.5 | 389.0 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,450.0 | 2.72× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,100.0 | 4,800.0 | 2.73× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,540.0 | 3,860.0 | 2.73× faster |
| ones | 1,024 elements | 783.3 | 286.2 | 2.74× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,835.0 | 1,390.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,720.0 | 1,710.0 | 2.76× faster |
| Array method: any | 3 elements | 724.5 | 262.0 | 2.77× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,800.0 | 3,900.0 | 2.77× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 650.0 | 2.77× faster |
| transpose | 1 × 3 | 331.0 | 119.5 | 2.77× faster |
| eye | 2 × 2 | 787.5 | 284.0 | 2.77× faster |
| Output reuse: clip | 8 × 3, float64 | 1,415.0 | 510.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,700.0 | 2,400.0 | 2.79× faster |
| Arguments: reshape copy | 8 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 750.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 294.0 | 105.0 | 2.80× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,050.0 | 4,300.0 | 2.80× faster |
| Output reuse: positive | 512 × 3, float64 | 815.0 | 290.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,800.0 | 4,550.0 | 2.81× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,300.0 | 2.83× faster |
| nonzero | 1,024 elements | 2,305.5 | 815.0 | 2.83× faster |
| divmod | 3 elements | 552.9 | 195.2 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,560.0 | 550.0 | 2.84× faster |
| stack | 1,024 elements | 1,822.0 | 641.6 | 2.84× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,100.0 | 2,500.0 | 2.84× faster |
| outer | 1,024 elements | 6,840.5 | 2,403.0 | 2.85× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| full like | 1,024 elements | 919.0 | 319.5 | 2.88× faster |
| array equiv | 3 elements | 1,117.5 | 388.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 770.0 | 2.89× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,300.0 | 2.89× faster |
| sinh | 1,024 elements | 6,980.5 | 2,410.5 | 2.90× faster |
| Output reuse: stack | 8 × 3, float64 | 1,710.0 | 590.0 | 2.90× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| all | 1,024 elements | 1,358.1 | 468.2 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,100.0 | 2,100.0 | 2.90× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 1,100.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,750.0 | 600.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,300.0 | 2,500.0 | 2.92× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,000.0 | 5,450.0 | 2.94× faster |
| Array protocol: iter | 1,024 int64 elements | 21,418.5 | 7,254.8 | 2.95× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,250.0 | 2,450.0 | 2.96× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,150.0 | 5,450.0 | 2.96× faster |
| count nonzero | 3 elements | 227.5 | 76.5 | 2.97× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 595.0 | 200.0 | 2.97× faster |
| Array protocol: iter | 3 int64 elements | 443.0 | 148.9 | 2.98× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,150.0 | 2.98× faster |
| trace | 32 × 32 | 761.5 | 254.5 | 2.99× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 6,450.0 | 2.99× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,300.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,500.0 | 2,500.0 | 3.00× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 6,350.0 | 3.00× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 770.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 700.0 | 3.00× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,415.0 | 7,468.8 | 3.00× faster |
| sort | 3 elements, non-monotonic | 608.0 | 202.5 | 3.00× faster |
| fliplr | 1,024 elements | 282.5 | 94.0 | 3.01× faster |
| Output reuse: std | 512 × 3, float64 | 14,670.0 | 4,880.0 | 3.01× faster |
| flatnonzero | 1,024 elements | 2,639.5 | 878.0 | 3.01× faster |
| Arguments: interp period | 512 elements | 10,040.0 | 3,330.0 | 3.02× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,930.0 | 640.0 | 3.02× faster |
| diff | 1,024 elements | 1,709.5 | 566.5 | 3.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,815.0 | 600.0 | 3.02× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,350.0 | 3.04× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 5,200.0 | 3.04× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,600.0 | 2,500.0 | 3.04× faster |
| intp | scalar 3 | 223.5 | 73.5 | 3.04× faster |
| reshape | 3 elements | 572.5 | 188.0 | 3.05× faster |
| intp | scalar 1,024 | 225.5 | 74.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 2,000.0 | 3.05× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,650.0 | 2,500.0 | 3.06× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,115.0 | 690.0 | 3.07× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,450.0 | 2,100.0 | 3.07× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 690.0 | 3.07× faster |
| array equal | 3 elements | 896.5 | 291.5 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| int64 | scalar 1,024 | 227.0 | 73.5 | 3.09× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| linspace: dtype=float64 | 512 samples | 3,525.0 | 1,140.0 | 3.09× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 2,100.0 | 3.10× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,800.0 | 5,100.0 | 3.10× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| trace | 1 × 3 | 757.5 | 243.0 | 3.12× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,950.0 | 3.13× faster |
| int64 | scalar 3 | 230.0 | 73.5 | 3.13× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| frombuffer.offset | 3 elements | 432.0 | 137.5 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,265.1 | 3,260.0 | 3.15× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 650.0 | 3.15× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,840.0 | 4,705.0 | 3.15× faster |
| Arguments: index range | 8 × 3, float64 | 1,455.0 | 460.0 | 3.16× faster |
| nanmax | 1,024 elements, finite/NaN | 2,056.5 | 650.0 | 3.16× faster |
| fliplr | 3 elements | 296.0 | 93.5 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std correction | 512 × 3, float64 | 14,900.0 | 4,695.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| frombuffer.offset | 1,024 elements | 433.5 | 136.5 | 3.18× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 560.0 | 3.18× faster |
| isneginf | 1,024 elements | 1,248.5 | 392.5 | 3.18× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,700.0 | 2,100.0 | 3.19× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 470.0 | 3.19× faster |
| random.randint | 1,024 elements | 8,886.5 | 2,783.0 | 3.19× faster |
| stack | 3 elements | 1,310.6 | 410.4 | 3.19× faster |
| positive | 1,024 elements | 639.0 | 200.0 | 3.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| flatnonzero | 3 elements | 734.5 | 229.5 | 3.20× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,145.0 | 670.0 | 3.20× faster |
| round | 1,024 elements | 879.5 | 274.7 | 3.20× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 640.0 | 3.20× faster |
| matmul | 1,024 elements | 889.5 | 276.7 | 3.21× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,030.0 | 320.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 17,475.5 | 5,416.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,910.0 | 590.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,950.0 | 600.0 | 3.25× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,040.0 | 320.0 | 3.25× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,850.0 | 2,100.0 | 3.26× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,770.0 | 540.0 | 3.28× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 503.8 | 153.7 | 3.28× faster |
| matmul | 3 elements | 474.5 | 144.2 | 3.29× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,900.0 | 2,400.0 | 3.29× faster |
| ix  | 1,024 elements | 1,658.6 | 503.4 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| Array method: sum | 1,024 elements | 556.5 | 168.2 | 3.31× faster |
| 3D vector addition | indexed row, tuple as left operand | 522.2 | 157.8 | 3.31× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,640.1 | 4,720.0 | 3.31× faster |
| broadcast arrays | 1,024 elements | 990.5 | 298.5 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,040.0 | 610.0 | 3.34× faster |
| Arguments: full like shape | 8 × 3, float64 | 870.0 | 260.0 | 3.35× faster |
| broadcast arrays | 3 elements | 985.5 | 293.0 | 3.36× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 523.8 | 155.6 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,408.6 | 1,307.1 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 517.1 | 153.1 | 3.38× faster |
| linspace: dtype=int64 | 512 samples | 4,190.0 | 1,240.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 650.0 | 3.38× faster |
| diff | 3 elements | 1,424.5 | 420.5 | 3.39× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 900.0 | 3.39× faster |
| around | 1,024 elements | 997.0 | 294.0 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| distance | 1,024 elements | 1,807.7 | 531.6 | 3.40× faster |
| Array method: any | 1,024 elements | 886.0 | 260.0 | 3.41× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 3D vector addition | indexed row, tuple as right operand | 530.5 | 155.2 | 3.42× faster |
| moveaxis | 16 × 64 | 2,143.0 | 626.5 | 3.42× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,570.0 | 750.0 | 3.43× faster |
| random.rand | 3 elements | 439.0 | 128.0 | 3.43× faster |
| 2D vector addition | indexed row, tuple as left operand | 512.8 | 149.3 | 3.43× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 6,000.0 | 3.45× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 533.1 | 154.0 | 3.46× faster |
| Output reuse: mean | 512 × 3, float64 | 5,920.0 | 1,710.1 | 3.46× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 518.9 | 149.2 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,750.0 | 3.49× faster |
| moveaxis | 1 × 3 | 2,171.5 | 622.5 | 3.49× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 543.8 | 154.8 | 3.51× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 531.1 | 151.1 | 3.51× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 6,000.0 | 3.52× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,710.0 | 770.0 | 3.52× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 517.9 | 147.0 | 3.52× faster |
| 2D vector addition | indexed row, tuple as right operand | 537.0 | 152.1 | 3.53× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,250.0 | 1,200.0 | 3.54× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 480.0 | 3.54× faster |
| identity | 32 × 32 | 1,479.0 | 417.5 | 3.54× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| ix  | 3 elements | 1,641.9 | 462.3 | 3.55× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 497.2 | 139.6 | 3.56× faster |
| Array method: sum | 3 elements | 375.3 | 105.3 | 3.56× faster |
| ones like | 1,024 elements | 1,095.5 | 306.5 | 3.57× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| vecdot | 3 elements | 425.0 | 118.0 | 3.60× faster |
| nanmin | 1,024 elements, finite/NaN | 2,333.5 | 646.5 | 3.61× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,585.0 | 1,270.0 | 3.61× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| Output reuse: argmin | 8 × 3, float64 | 800.0 | 220.0 | 3.64× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 580.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| Arguments: searchsorted right | 8 elements | 730.0 | 200.0 | 3.65× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 534.6 | 145.9 | 3.66× faster |
| 2D vector addition | existing row, tuple as left operand | 430.4 | 117.4 | 3.67× faster |
| Output reuse: amax | 512 × 3, float64 | 8,470.0 | 2,310.0 | 3.67× faster |
| ravel multi index | 3 elements | 655.5 | 178.5 | 3.67× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,370.0 | 370.0 | 3.70× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| where | 3 elements | 490.9 | 132.1 | 3.72× faster |
| identity | 2 × 2 | 1,159.0 | 311.5 | 3.72× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,940.0 | 790.0 | 3.72× faster |
| operator.matmul | 1,024 elements | 909.0 | 244.0 | 3.73× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,380.0 | 370.0 | 3.73× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 554.8 | 148.5 | 3.74× faster |
| rollaxis | 1 × 3 | 537.0 | 143.5 | 3.74× faster |
| linspace: dtype=bool | 512 samples | 3,820.0 | 1,020.0 | 3.75× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,060.0 | 1,350.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| integer operator.matmul | 3 elements, int64 | 500.1 | 133.3 | 3.75× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,730.0 | 1,260.1 | 3.75× faster |
| linspace: retstep=True | 512 samples | 3,250.0 | 865.0 | 3.76× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 220.0 | 3.77× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 428.1 | 112.8 | 3.80× faster |
| meshgrid | two 32-element vectors | 8,436.0 | 2,221.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| take | 3 elements | 686.0 | 180.5 | 3.80× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 554.1 | 145.6 | 3.81× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,790.0 | 470.0 | 3.81× faster |
| integer divide | 3 elements, int64 | 518.6 | 136.0 | 3.81× faster |
| 3D vector addition | existing row, tuple as left operand | 449.4 | 117.5 | 3.82× faster |
| rollaxis | 16 × 64 | 539.5 | 141.0 | 3.83× faster |
| radians | 1,024 elements | 1,231.6 | 319.4 | 3.86× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,700.0 | 700.0 | 3.86× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,910.0 | 1,530.0 | 3.86× faster |
| 2D vector addition | existing row, tuple as right operand | 437.7 | 113.2 | 3.87× faster |
| dot | 1,024 elements | 798.6 | 206.4 | 3.87× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 455.3 | 117.3 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,315.0 | 3.88× faster |
| integer true divide | 3 elements, int64 | 554.0 | 142.3 | 3.89× faster |
| deg2rad | 1,024 elements | 1,188.8 | 304.9 | 3.90× faster |
| broadcast shapes | 3 elements | 972.5 | 248.5 | 3.91× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,290.0 | 1,350.1 | 3.92× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,980.0 | 760.0 | 3.92× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 438.8 | 111.9 | 3.92× faster |
| broadcast shapes | 1,024 elements | 966.5 | 246.0 | 3.93× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 450.0 | 3.93× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 900.0 | 3.94× faster |
| Arguments: searchsorted right | 512 elements | 830.0 | 210.0 | 3.95× faster |
| 2D vector subtraction | existing row, tuple as right operand | 434.5 | 108.8 | 3.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 650.0 | 4.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,280.0 | 320.0 | 4.00× faster |
| inner | 1,024 elements | 964.0 | 241.0 | 4.00× faster |
| squared length | 1,024 elements | 821.7 | 204.7 | 4.01× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,050.0 | 1,000.0 | 4.05× faster |
| Array method: all | 3 elements | 609.3 | 150.3 | 4.05× faster |
| expand dims | 1,024 elements | 1,240.5 | 306.0 | 4.05× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,035.0 | 995.0 | 4.06× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,650.0 | 900.0 | 4.06× faster |
| 2D vector subtraction | existing row, tuple as left operand | 460.4 | 112.5 | 4.09× faster |
| hstack | 1,024 elements | 1,454.5 | 355.3 | 4.09× faster |
| Output reuse: var | 512 × 3, float64 | 14,230.0 | 3,475.0 | 4.09× faster |
| expand dims | 3 elements | 1,253.5 | 306.0 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 483.8 | 118.1 | 4.10× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 474.4 | 115.8 | 4.10× faster |
| integer operator.true divide | 3 elements, int64 | 538.3 | 131.0 | 4.11× faster |
| 3D vector addition | existing row, tuple as right operand | 451.4 | 109.8 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,845.0 | 7,000.0 | 4.12× faster |
| broadcast to | 1,024 elements | 1,698.0 | 410.0 | 4.14× faster |
| broadcast to | 3 elements | 1,679.0 | 405.0 | 4.15× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,600.0 | 4.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 840.0 | 200.0 | 4.20× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 458.6 | 108.8 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 30,820.0 | 7,310.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 446.9 | 105.4 | 4.24× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,000.0 | 1,650.0 | 4.24× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,845.0 | 670.0 | 4.25× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,220.0 | 990.0 | 4.26× faster |
| isposinf | 1,024 elements | 1,671.0 | 392.0 | 4.26× faster |
| Arguments: var correction | 512 × 3, float64 | 14,310.0 | 3,350.0 | 4.27× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,700.0 | 1,100.0 | 4.27× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,295.0 | 535.0 | 4.29× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,310.0 | 3,330.0 | 4.30× faster |
| unique: return index | 512 elements | 8,600.0 | 1,995.0 | 4.31× faster |
| full | 3 elements | 506.0 | 117.0 | 4.32× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,500.0 | 805.0 | 4.35× faster |
| 3D vector subtraction | existing row, tuple as right operand | 480.7 | 110.5 | 4.35× faster |
| zeros like: dtype=int | 8 elements | 830.0 | 190.0 | 4.37× faster |
| operator.matmul | 3 elements | 455.0 | 104.0 | 4.38× faster |
| full like | 3 elements | 653.0 | 148.5 | 4.40× faster |
| zeros like: dtype=float | 8 elements | 840.0 | 190.0 | 4.42× faster |
| cumsum | 1,024 elements | 4,723.5 | 1,068.0 | 4.42× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,460.0 | 330.0 | 4.42× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 28,455.0 | 6,425.0 | 4.43× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 970.0 | 4.43× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 473.1 | 106.0 | 4.46× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 970.0 | 4.49× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,220.0 | 3,375.0 | 4.51× faster |
| linspace: endpoint=False | 512 samples | 3,030.0 | 670.0 | 4.52× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,490.0 | 550.0 | 4.53× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,670.0 | 1,030.0 | 4.53× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,095.0 | 5,975.0 | 4.53× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 370.0 | 4.57× faster |
| 3D vector subtraction | existing row, tuple as left operand | 533.5 | 116.3 | 4.59× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| meshgrid | two 3-element vectors | 7,645.0 | 1,646.5 | 4.64× faster |
| zeros like: dtype=bool | 512 elements | 930.0 | 200.0 | 4.65× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,000.0 | 2,350.0 | 4.68× faster |
| interp.unordered | 3 elements | 587.5 | 125.5 | 4.68× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 220.0 | 4.68× faster |
| zeros like: dtype=float | 512 elements | 1,030.0 | 220.0 | 4.68× faster |
| std | 1,024 elements | 6,376.0 | 1,361.5 | 4.68× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,350.0 | 500.0 | 4.70× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,445.0 | 5,825.0 | 4.71× faster |
| degrees | 1,024 elements | 1,186.4 | 251.7 | 4.71× faster |
| rad2deg | 1,024 elements | 1,184.8 | 251.2 | 4.72× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,800.0 | 2,500.0 | 4.72× faster |
| 2D vector cross product | pre-existing rows | 343.2 | 72.7 | 4.72× faster |
| argwhere | 1,024 elements | 3,487.5 | 737.2 | 4.73× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,780.0 | 375.0 | 4.75× faster |
| interp | 3 elements | 555.5 | 117.0 | 4.75× faster |
| array | 1,024 elements | 18,508.0 | 3,854.9 | 4.80× faster |
| Output reuse: ptp | 512 × 3, float64 | 20,330.0 | 4,220.0 | 4.82× faster |
| dot | 3 elements | 356.5 | 73.7 | 4.84× faster |
| 3D vector dot product | pre-existing rows | 361.5 | 74.4 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| 2D vector dot product | pre-existing rows | 369.9 | 74.8 | 4.95× faster |
| isclose | 1,024 elements | 10,554.0 | 2,117.5 | 4.98× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,430.0 | 5,300.0 | 4.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,670.0 | 5,540.0 | 4.99× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 800.0 | 5.00× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,050.0 | 210.0 | 5.00× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,000.0 | 200.0 | 5.00× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 170.0 | 5.00× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,010.0 | 200.0 | 5.05× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 2,980.0 | 590.0 | 5.05× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 350.0 | 5.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 29,430.0 | 5,800.0 | 5.07× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,485.0 | 5,810.0 | 5.07× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,930.0 | 970.0 | 5.08× faster |
| Array method: mean | 1,024 elements | 1,609.5 | 316.5 | 5.09× faster |
| inner | 3 elements | 497.5 | 97.0 | 5.13× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,910.0 | 370.0 | 5.16× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,475.0 | 670.0 | 5.19× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,765.0 | 340.0 | 5.19× faster |
| hstack | 3 elements | 952.6 | 181.5 | 5.25× faster |
| linalg.det | 32 × 32 | 6,238.0 | 1,185.9 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,010.0 | 1,710.0 | 5.27× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,700.0 | 5,010.0 | 5.33× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 28,385.0 | 5,325.0 | 5.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,565.0 | 480.0 | 5.34× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,845.0 | 530.0 | 5.37× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,290.1 | 240.0 | 5.38× faster |
| Array method: mean | 3 elements | 1,382.5 | 256.5 | 5.39× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,890.0 | 535.0 | 5.40× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,975.0 | 920.0 | 5.41× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,890.1 | 1,270.0 | 5.43× faster |
| cross | 1,024 × 3 | 17,017.5 | 3,130.9 | 5.44× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,560.0 | 5.44× faster |
| sum method: out | 512 × 4 × 3, float64 | 29,400.0 | 5,365.0 | 5.48× faster |
| determinant | 32 × 32 | 6,561.4 | 1,196.4 | 5.48× faster |
| Output reuse: sum | 8 × 3, float64 | 1,320.0 | 240.0 | 5.50× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,535.0 | 1,725.0 | 5.53× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,025.0 | 185.0 | 5.54× faster |
| diagflat | 32 elements | 2,553.5 | 457.0 | 5.59× faster |
| squared length | 3 elements | 388.9 | 69.5 | 5.60× faster |
| 2D vector squared length | pre-existing rows | 406.1 | 72.3 | 5.62× faster |
| Output reuse: prod | 8 × 3, float64 | 1,245.0 | 220.0 | 5.66× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,320.0 | 3,030.0 | 5.72× faster |
| ones | 3 elements | 556.4 | 97.2 | 5.72× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| 3D vector squared length | pre-existing rows | 409.2 | 70.3 | 5.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,191.0 | 204.2 | 5.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,330.0 | 1,770.0 | 5.84× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,105.0 | 1,730.0 | 5.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,095.0 | 1,720.0 | 5.87× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| ravel multi index | 1,024 elements | 3,977.0 | 673.5 | 5.90× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,890.0 | 320.0 | 5.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,180.0 | 2,390.0 | 5.93× faster |
| zeros like | 1,024 elements | 915.9 | 153.2 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Arguments: unique options | 512 elements | 17,575.0 | 2,890.0 | 6.08× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 240.0 | 6.08× faster |
| around | 3 elements | 772.5 | 125.0 | 6.18× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 500.0 | 6.20× faster |
| linspace: dtype=int64 | 8 samples | 3,480.0 | 560.0 | 6.21× faster |
| Output reuse: all | 8 × 3, float64 | 1,305.0 | 210.0 | 6.21× faster |
| argmax | 3 elements | 806.0 | 129.5 | 6.22× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,720.0 | 275.0 | 6.25× faster |
| unique: return index | 8 elements | 2,795.0 | 445.0 | 6.28× faster |
| nansum | 1,024 elements, finite/NaN | 4,814.0 | 759.5 | 6.34× faster |
| argmin | 3 elements | 818.0 | 128.0 | 6.39× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| sum | 1,024 elements | 1,109.6 | 173.1 | 6.41× faster |
| random.uniform | 3 elements | 1,131.5 | 175.0 | 6.47× faster |
| linspace | 1,024 elements | 3,167.4 | 488.7 | 6.48× faster |
| outer | 3 elements | 1,169.0 | 180.0 | 6.49× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,040.0 | 160.0 | 6.50× faster |
| ones like | 3 elements | 829.0 | 126.0 | 6.58× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 160.0 | 6.62× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,260.0 | 190.0 | 6.63× faster |
| argsort | 3 elements, non-monotonic | 953.5 | 142.5 | 6.69× faster |
| diagflat | 3 elements | 2,320.5 | 346.5 | 6.70× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,425.0 | 810.0 | 6.70× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,450.0 | 1,100.0 | 6.77× faster |
| repeat | 3 elements | 1,002.0 | 147.5 | 6.79× faster |
| linspace: dtype=float64 | 8 samples | 3,060.0 | 450.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,250.0 | 1,050.0 | 6.90× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,100.0 | 6.91× faster |
| searchsorted | 3 elements | 693.5 | 100.0 | 6.94× faster |
| linspace: dtype=bool | 8 samples | 3,280.0 | 470.0 | 6.98× faster |
| tile | 1,024 elements | 2,411.0 | 344.5 | 7.00× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 250.0 | 7.00× faster |
| isneginf | 3 elements | 873.5 | 124.5 | 7.02× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,100.0 | 1,000.0 | 7.10× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,350.0 | 190.0 | 7.11× faster |
| round | 3 elements | 705.9 | 98.9 | 7.14× faster |
| linspace: endpoint=False | 8 samples | 2,590.0 | 360.0 | 7.19× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: retstep=True | 8 samples | 2,810.0 | 390.0 | 7.21× faster |
| cumsum | 3 elements | 1,042.0 | 144.5 | 7.21× faster |
| fabs | 1,024 elements | 2,332.5 | 322.0 | 7.24× faster |
| linspace: array endpoints, axis=1 | 512 samples | 13,075.0 | 1,800.0 | 7.26× faster |
| allclose | 1,024 elements | 12,647.5 | 1,732.5 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| any | 3 elements | 1,297.5 | 172.5 | 7.52× faster |
| Arguments: interp period | 8 elements | 6,085.0 | 800.0 | 7.61× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,770.0 | 230.0 | 7.70× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,700.0 | 1,000.0 | 7.70× faster |
| ptp | 3 elements | 1,441.0 | 187.0 | 7.71× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,390.0 | 180.0 | 7.72× faster |
| zeros like | 3 elements | 719.1 | 93.1 | 7.72× faster |
| prod | 3 elements | 1,016.0 | 130.0 | 7.82× faster |
| cumprod | 3 elements | 946.9 | 119.7 | 7.91× faster |
| interp.unordered | 1,024 elements | 46,464.5 | 5,843.0 | 7.95× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 850.0 | 8.00× faster |
| 2D vector squared distance | pre-existing rows | 616.6 | 76.6 | 8.05× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,450.0 | 800.0 | 8.06× faster |
| indices | 2 × 2 | 1,671.5 | 207.0 | 8.07× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,240.0 | 400.0 | 8.10× faster |
| amax | 3 elements | 909.1 | 110.0 | 8.26× faster |
| amin | 3 elements | 903.6 | 108.6 | 8.32× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| squared distance | 3 elements | 620.2 | 72.9 | 8.51× faster |
| sum | 3 elements | 982.5 | 115.2 | 8.53× faster |
| interp.periodic | 3 elements | 5,643.0 | 655.5 | 8.61× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| mean | 1,024 elements | 2,034.5 | 235.0 | 8.66× faster |
| any | 1,024 elements | 1,505.5 | 173.5 | 8.68× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,830.0 | 210.0 | 8.71× faster |
| isposinf | 3 elements | 1,076.5 | 123.5 | 8.72× faster |
| 3D vector squared distance | pre-existing rows | 645.3 | 72.8 | 8.86× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 800.0 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,750.0 | 190.0 | 9.21× faster |
| roll | 1,024 elements | 4,893.0 | 529.5 | 9.24× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 800.0 | 9.25× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,400.0 | 800.0 | 9.25× faster |
| clip | 3 elements | 1,327.9 | 141.7 | 9.37× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 515.0 | 9.48× faster |
| 2D vector length (norm) | pre-existing rows | 766.6 | 80.5 | 9.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,700.0 | 700.0 | 9.57× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,410.0 | 250.0 | 9.64× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,440.0 | 250.0 | 9.76× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 240.0 | 9.79× faster |
| 3D vector length (norm) | pre-existing rows | 796.0 | 80.3 | 9.91× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,930.0 | 900.0 | 9.92× faster |
| linalg.norm | 3 elements | 800.2 | 79.8 | 10.03× faster |
| all | 3 elements | 1,126.5 | 112.3 | 10.03× faster |
| 3D vector distance | pre-existing rows | 1,061.2 | 105.3 | 10.08× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 600.0 | 10.08× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,100.0 | 600.0 | 10.17× faster |
| 2D vector distance | pre-existing rows | 1,072.8 | 104.9 | 10.23× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,200.0 | 600.0 | 10.33× faster |
| distance | 3 elements | 1,091.7 | 103.7 | 10.53× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,904.0 | 1,880.0 | 10.59× faster |
| nansum | 3 elements, finite/NaN | 2,497.0 | 231.5 | 10.79× faster |
| mean | 3 elements | 1,762.5 | 163.0 | 10.81× faster |
| determinant | 3 × 3 | 1,492.8 | 137.3 | 10.87× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,090.0 | 190.0 | 11.00× faster |
| sort | 1,024 elements, non-monotonic, repeated | 19,301.5 | 1,721.0 | 11.22× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,750.0 | 600.0 | 11.25× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,800.0 | 600.0 | 11.33× faster |
| linalg.det | 3 × 3 | 1,495.4 | 131.0 | 11.42× faster |
| Output reuse: std | 8 × 3, float64 | 5,540.1 | 470.0 | 11.79× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,730.0 | 230.0 | 11.87× faster |
| Output reuse: all | 512 × 3, float64 | 5,765.0 | 480.0 | 12.01× faster |
| random.randint | 3 elements | 2,750.5 | 225.0 | 12.22× faster |
| linspace | 3 elements | 2,452.5 | 198.3 | 12.37× faster |
| unique: return counts | 8 elements | 5,080.0 | 410.0 | 12.39× faster |
| Output reuse: var | 8 × 3, float64 | 5,260.0 | 420.0 | 12.52× faster |
| 3D vector normalization | pre-existing rows | 1,165.9 | 91.6 | 12.73× faster |
| 2D vector normalization | pre-existing rows | 1,178.9 | 90.2 | 13.07× faster |
| Arguments: unique equal nan | 8 elements | 4,985.0 | 380.0 | 13.12× faster |
| normalize | 3 elements | 1,207.3 | 91.1 | 13.25× faster |
| roll | 3 elements | 4,493.0 | 337.5 | 13.31× faster |
| argwhere | 3 elements | 1,626.5 | 120.0 | 13.55× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,345.0 | 605.0 | 13.79× faster |
| tile | 3 elements | 2,058.0 | 147.5 | 13.95× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,075.0 | 640.0 | 14.18× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,420.0 | 365.0 | 14.85× faster |
| Arguments: unique options | 8 elements | 8,870.0 | 585.0 | 15.16× faster |
| nanmax | 3 elements, finite/NaN | 1,792.0 | 117.5 | 15.25× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,690.0 | 370.0 | 15.38× faster |
| nanmin | 3 elements, finite/NaN | 1,783.5 | 115.5 | 15.44× faster |
| Arguments: var correction | 8 × 3, float64 | 5,350.0 | 340.0 | 15.74× faster |
| Array protocol: contains | 3 int64 elements | 1,028.9 | 64.8 | 15.88× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,610.0 | 350.0 | 16.03× faster |
| Arguments: std correction | 8 × 3, float64 | 5,635.0 | 340.0 | 16.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,325.0 | 320.0 | 16.64× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 193,635.2 | 11,460.0 | 16.90× faster |
| unique | 3 elements | 4,800.0 | 218.2 | 22.00× faster |
| std | 3 elements | 5,436.0 | 231.0 | 23.53× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,490.0 | 675.0 | 28.87× faster |
| unique: axis=0, return counts | 512 × 2 | 135,410.0 | 4,410.0 | 30.71× faster |
| unique: axis=0, return index | 8 × 2 | 15,975.0 | 520.0 | 30.72× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 157,920.0 | 4,950.0 | 31.90× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,025.0 | 690.0 | 31.92× faster |
| isclose | 3 elements | 8,512.0 | 266.5 | 31.94× faster |
| unique: axis=0, return counts | 8 × 2 | 18,135.0 | 540.0 | 33.58× faster |
| unique: axis=0, return index | 512 × 2 | 140,365.0 | 3,920.0 | 35.81× faster |
| allclose | 3 elements | 10,270.5 | 157.5 | 65.21× faster |
| 3D vector cross product | pre-existing rows | 11,368.0 | 98.8 | 115.06× faster |
| cross | 3 elements | 11,063.0 | 93.1 | 118.83× faster |
| Array protocol: repr | 3 int64 elements | 13,663.0 | 112.2 | 121.77× faster |
| coplanar | 4 points | 13,516.5 | 50.5 | 267.65× faster |
| coplanar | 1,024 points | 719,562.4 | 976.5 | 736.88× faster |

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
