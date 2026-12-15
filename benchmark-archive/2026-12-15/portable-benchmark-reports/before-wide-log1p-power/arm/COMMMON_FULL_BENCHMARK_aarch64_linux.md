# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 12:25 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1969/1997**
Median nvarray vs NumPy: **2.20× faster** · Average nvarray vs NumPy: **3.72× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| fmin.different **NumPy wins** | 1,024 elements | 449.5 | 844.5 | 1.88× slower |
| Array method: max **NumPy wins** | 1,024 elements | 463.6 | 840.3 | 1.81× slower |
| fmin **NumPy wins** | 1,024 elements | 493.0 | 878.5 | 1.78× slower |
| Array method: min **NumPy wins** | 1,024 elements | 464.9 | 828.4 | 1.78× slower |
| log1p **NumPy wins** | 1,024 elements | 5,320.0 | 9,379.5 | 1.76× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,221.7 | 2,115.8 | 1.73× slower |
| fmax **NumPy wins** | 1,024 elements | 520.5 | 880.0 | 1.69× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,389.4 | 2,115.9 | 1.52× slower |
| maximum **NumPy wins** | 1,024 elements | 466.6 | 665.1 | 1.43× slower |
| true divide **NumPy wins** | 1,024 elements | 479.7 | 666.2 | 1.39× slower |
| divide **NumPy wins** | 1,024 elements | 460.0 | 632.3 | 1.37× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 835.0 | 1,140.0 | 1.37× slower |
| minimum **NumPy wins** | 1,024 elements | 510.1 | 671.0 | 1.32× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 905.0 | 1,140.0 | 1.26× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 900.0 | 1,130.0 | 1.26× slower |
| sqrt **NumPy wins** | 1,024 elements | 579.5 | 710.8 | 1.23× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 890.0 | 1,075.0 | 1.21× slower |
| ptp **NumPy wins** | 1,024 elements | 1,965.0 | 2,336.5 | 1.19× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 915.0 | 1,080.0 | 1.18× slower |
| log2 **NumPy wins** | 1,024 elements | 3,807.0 | 4,152.5 | 1.09× slower |
| isinf **NumPy wins** | 3 elements | 276.0 | 298.5 | 1.08× slower |
| arctan **NumPy wins** | 1,024 elements | 3,710.5 | 3,989.0 | 1.08× slower |
| asarray **NumPy wins** | 3 elements | 70.0 | 72.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 70.5 | 72.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 70.5 | 72.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 71.0 | 73.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 56.3 | 56.4 | 1.00× slower |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 1,010.0 | same speed |
| Array protocol: len | 3 int64 elements | 56.5 | 56.3 | 1.00× faster |
| sqrt out | 512 elements | 500.0 | 490.0 | 1.02× faster |
| Array method: tolist | 3 elements | 135.1 | 132.1 | 1.02× faster |
| Array method: tobytes | 1,024 elements | 211.2 | 205.4 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 9,200.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,800.0 | 1.03× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 91,584.5 | 88,048.0 | 1.04× faster |
| Output reuse: power | 512 × 3, float64 | 10,670.0 | 10,220.0 | 1.04× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 9,000.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,164.0 | 15,235.0 | 1.06× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 3,100.0 | 1.06× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 77,353.0 | 72,255.5 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolist.rows | 3 × 3 float64 | 232.0 | 215.0 | 1.08× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 8,500.0 | 1.08× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,400.0 | 1.10× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,700.0 | 8,800.0 | 1.10× faster |
| Array method: tobytes | 3 elements | 96.2 | 86.8 | 1.11× faster |
| bincount | 1,024 elements | 1,316.5 | 1,182.5 | 1.11× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,400.0 | 1.12× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 8,400.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 2,500.0 | 1.12× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 410.0 | 1.12× faster |
| sign | 1,024 elements | 702.5 | 625.4 | 1.12× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,749.5 | 10,450.0 | 1.12× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,295.0 | 50,881.0 | 1.13× faster |
| fromiter | 1,024 elements | 13,492.0 | 11,933.5 | 1.13× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 440.0 | 1.14× faster |
| Output reuse: square | 512 × 3, float64 | 500.0 | 440.0 | 1.14× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| Arguments: asarray copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,230.0 | 1,950.0 | 1.14× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,300.0 | 1.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 8,300.0 | 1.14× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 410.0 | 1.15× faster |
| Array protocol: reversed | 3 int64 elements | 265.1 | 229.4 | 1.16× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,974.9 | 11,210.0 | 1.16× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 75,068.0 | 64,833.5 | 1.16× faster |
| Output reuse: minimum | 512 × 3, float64 | 895.0 | 770.0 | 1.16× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,054.9 | 11,220.0 | 1.16× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 152.5 | 131.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Output reuse: abs | 512 × 3, float64 | 490.0 | 420.0 | 1.17× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 420.0 | 1.17× faster |
| Output reuse: maximum | 512 × 3, float64 | 900.0 | 770.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 196.5 | 168.0 | 1.17× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 8,200.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,700.0 | 1.17× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,780.0 | 6,620.0 | 1.18× faster |
| Output reuse: floor | 512 × 3, float64 | 495.0 | 420.0 | 1.18× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,200.0 | 2,700.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 2,400.0 | 1.19× faster |
| Arguments: bincount weights | 512 elements | 1,000.0 | 840.0 | 1.19× faster |
| Array method: transpose | 3 elements | 205.5 | 172.5 | 1.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 2,600.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,100.0 | 2,600.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 2,600.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 2,600.0 | 1.19× faster |
| logical and | 1,024 elements | 807.6 | 672.8 | 1.20× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,750.0 | 9,780.0 | 1.20× faster |
| interp | 1,024 elements | 3,544.0 | 2,946.5 | 1.20× faster |
| Output reuse: ceil | 512 × 3, float64 | 499.9 | 415.0 | 1.20× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,400.0 | 1.21× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 12,600.0 | 10,400.0 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Output reuse: negative | 512 × 3, float64 | 510.0 | 420.0 | 1.21× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,200.0 | 1.23× faster |
| Array method: prod | 1,024 elements | 1,753.5 | 1,428.5 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,900.0 | 1.23× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,895.0 | 11,280.0 | 1.23× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,700.0 | 10,300.0 | 1.23× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 7,900.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,350.0 | 2,700.0 | 1.24× faster |
| Array method: ravel | 1,024 elements | 113.9 | 91.5 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 2,650.0 | 1.25× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,400.0 | 9,950.0 | 1.25× faster |
| trunc | 1,024 elements | 421.0 | 337.5 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,000.0 | 1.25× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| power | 1,024 elements | 7,233.5 | 5,749.4 | 1.26× faster |
| pow | 1,024 elements | 7,165.1 | 5,681.3 | 1.26× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,900.0 | 1.27× faster |
| concatenate | 3 elements | 395.0 | 310.5 | 1.27× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,200.0 | 2,500.0 | 1.28× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,739.9 | 21,615.0 | 1.28× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,799.9 | 21,650.0 | 1.28× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| amax | 1,024 elements | 1,049.7 | 808.7 | 1.30× faster |
| Array method: ravel | 3 elements | 113.5 | 87.4 | 1.30× faster |
| floor | 1,024 elements | 371.1 | 284.1 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,779.9 | 21,255.0 | 1.31× faster |
| hypot | 1,024 elements | 4,482.7 | 3,428.6 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,750.0 | 2,100.0 | 1.31× faster |
| floor divide | 1,024 elements | 5,169.3 | 3,945.9 | 1.31× faster |
| square | 1,024 elements | 415.0 | 316.5 | 1.31× faster |
| Array method: reshape | 1,024 elements | 168.8 | 128.7 | 1.31× faster |
| zeros | 1,024 elements | 200.4 | 152.6 | 1.31× faster |
| amin | 1,024 elements | 1,043.8 | 794.0 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,950.0 | 21,229.9 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,400.3 | 1,063.0 | 1.32× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 4,640.0 | 1.32× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 750.0 | 1.32× faster |
| right shift | 1,024 elements | 555.6 | 418.8 | 1.33× faster |
| squeeze | 1 × 3 | 247.0 | 185.5 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,485.0 | 21,299.9 | 1.34× faster |
| log | 1,024 elements | 3,883.5 | 2,903.0 | 1.34× faster |
| exp | 1,024 elements | 3,419.0 | 2,553.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,654.9 | 21,289.9 | 1.35× faster |
| operator.right shift | 1,024 elements | 561.8 | 417.0 | 1.35× faster |
| unique | 1,024 elements | 8,693.8 | 6,445.2 | 1.35× faster |
| random.rand | 1,024 elements | 4,016.0 | 2,973.5 | 1.35× faster |
| in-place mod | 1,024 elements | 2,300.0 | 1,700.0 | 1.35× faster |
| var | 3 elements | 5,173.0 | 3,817.0 | 1.36× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 217.4 | 160.3 | 1.36× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 235.0 | 1.36× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,979.9 | 21,270.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,000.0 | 2,200.0 | 1.36× faster |
| subtract | 1,024 elements | 438.3 | 320.4 | 1.37× faster |
| negative | 1,024 elements | 370.9 | 271.1 | 1.37× faster |
| isfinite | 1,024 elements | 377.0 | 275.5 | 1.37× faster |
| Output reuse: round | 512 × 3, float64 | 1,000.0 | 730.0 | 1.37× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,050.0 | 765.0 | 1.37× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 550.0 | 400.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 799.5 | 1.38× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,060.0 | 770.0 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 12,400.0 | 9,000.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,100.0 | 3,700.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 12,300.0 | 8,900.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| rint | 1,024 elements | 417.0 | 301.0 | 1.39× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 230.0 | 1.39× faster |
| Output reuse: clip | 512 × 3, float64 | 1,920.0 | 1,380.0 | 1.39× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,350.0 | 970.0 | 1.39× faster |
| arange | 1,024 elements | 631.3 | 451.9 | 1.40× faster |
| Output reuse: exp | 512 × 3, float64 | 4,855.0 | 3,470.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| logical xor | 1,024 elements | 904.0 | 644.9 | 1.40× faster |
| flip | 1,024 elements | 365.0 | 260.0 | 1.40× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,200.0 | 3,700.0 | 1.41× faster |
| ceil | 1,024 elements | 390.2 | 277.6 | 1.41× faster |
| atleast 1d | 1,024 elements | 216.0 | 153.0 | 1.41× faster |
| count nonzero | 1,024 elements | 538.0 | 381.0 | 1.41× faster |
| arctan2 | 1,024 elements | 8,386.4 | 5,930.1 | 1.41× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,360.0 | 960.0 | 1.42× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,830.0 | 5,520.0 | 1.42× faster |
| flip | 3 elements | 371.0 | 261.5 | 1.42× faster |
| absolute | 1,024 elements | 373.7 | 263.2 | 1.42× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 30,179.9 | 21,250.0 | 1.42× faster |
| add | 1,024 elements | 438.9 | 308.4 | 1.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| abs | 1,024 elements | 365.5 | 255.3 | 1.43× faster |
| Arguments: fromiter count | 512 Python integers | 7,330.0 | 5,110.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,950.0 | 1.44× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 7,800.0 | 1.44× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,050.0 | 3,510.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,600.0 | 1.44× faster |
| atleast 1d | 3 elements | 214.0 | 148.0 | 1.45× faster |
| concatenate | 1,024 elements | 755.0 | 521.0 | 1.45× faster |
| Output reuse: log | 512 × 3, float64 | 5,560.0 | 3,835.0 | 1.45× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,000.0 | 1.45× faster |
| random.seed | seed value | 1,453.0 | 1,001.5 | 1.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 740.0 | 510.0 | 1.45× faster |
| integer floor divide | 1,024 elements, int64 | 1,181.4 | 814.0 | 1.45× faster |
| empty | 3 elements | 125.7 | 86.6 | 1.45× faster |
| Output reuse: invert | 512 × 3, int64 | 610.0 | 420.0 | 1.45× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 7,500.0 | 1.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,105.0 | 760.0 | 1.45× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,200.0 | 7,700.0 | 1.45× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,100.0 | 1.45× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,330.0 | 1,600.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,400.0 | 1.46× faster |
| multiply | 1,024 elements | 460.9 | 315.8 | 1.46× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,560.0 | 3,795.0 | 1.47× faster |
| argmax | 1,024 elements | 1,125.5 | 768.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,600.0 | 7,900.0 | 1.47× faster |
| nvarray | 1,024 elements | 213.4 | 145.3 | 1.47× faster |
| Output reuse: cos | 512 × 3, float64 | 5,810.0 | 3,955.0 | 1.47× faster |
| integer negative | 1,024 elements, int64 | 379.8 | 258.1 | 1.47× faster |
| divmod | 1,024 elements | 5,197.7 | 3,528.1 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,950.0 | 2,000.0 | 1.48× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,950.0 | 2,000.0 | 1.48× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 9,200.0 | 1.48× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,520.0 | 1.49× faster |
| empty | 1,024 elements | 149.1 | 100.3 | 1.49× faster |
| Array method: reshape | 3 elements | 167.3 | 112.5 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,214.1 | 812.3 | 1.49× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 1,800.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 750.0 | 500.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,810.0 | 2,540.0 | 1.50× faster |
| nvarray | 3 elements | 129.6 | 86.1 | 1.51× faster |
| float64 | scalar 1,024 | 129.5 | 86.0 | 1.51× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 830.0 | 550.0 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,745.9 | 1,818.9 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 6,145.0 | 4,070.0 | 1.51× faster |
| integer remainder | 1,024 elements, int64 | 1,616.6 | 1,070.5 | 1.51× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 8,800.0 | 1.51× faster |
| operator.divmod | 1,024 elements | 1,903.8 | 1,258.8 | 1.51× faster |
| Output reuse: sin | 512 × 3, float64 | 6,160.0 | 4,060.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 250.0 | 1.52× faster |
| integer less equal | 1,024 elements, int64 | 394.6 | 259.6 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,500.0 | 2,300.0 | 1.52× faster |
| where(condition): 1d | 8 elements | 320.0 | 210.0 | 1.52× faster |
| Arguments: astype dtype | 512 × 3, float64 | 595.0 | 390.0 | 1.53× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 840.0 | 550.0 | 1.53× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 840.0 | 550.0 | 1.53× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,300.0 | 850.0 | 1.53× faster |
| greater | 1,024 elements | 436.4 | 285.3 | 1.53× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 7,250.0 | 1.53× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,540.0 | 4,270.0 | 1.53× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 720.0 | 470.0 | 1.53× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,135.0 | 740.0 | 1.53× faster |
| integer mod | 1,024 elements, int64 | 1,613.0 | 1,051.5 | 1.53× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,535.0 | 4,910.0 | 1.53× faster |
| float64 | scalar 3 | 130.5 | 85.0 | 1.54× faster |
| less equal | 1,024 elements | 434.5 | 283.0 | 1.54× faster |
| zeros | 3 elements | 129.3 | 84.2 | 1.54× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 540.0 | 1.54× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,235.0 | 4,040.0 | 1.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,090.0 | 2,000.0 | 1.55× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| Output reuse: multiply | 512 × 3, float64 | 680.0 | 440.0 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 1,906.4 | 1,231.7 | 1.55× faster |
| integer operator.negative | 1,024 elements, int64 | 402.6 | 260.0 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| logical not | 1,024 elements | 708.7 | 456.9 | 1.55× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,800.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| indices | 32 × 32 | 2,478.0 | 1,591.5 | 1.56× faster |
| frombuffer.writable | 3 elements | 193.0 | 123.5 | 1.56× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| integer operator.greater | 1,024 elements, int64 | 414.1 | 263.9 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,099.5 | 700.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 699.5 | 1.57× faster |
| frombuffer.writable | 1,024 elements | 195.0 | 124.0 | 1.57× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 2,000.0 | 1.58× faster |
| integer equal | 1,024 elements, int64 | 395.6 | 251.1 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 600.0 | 380.0 | 1.58× faster |
| iterable | 3 elements | 117.0 | 74.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 7,200.0 | 1.58× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 240.0 | 1.58× faster |
| less | 1,024 elements | 440.0 | 277.8 | 1.58× faster |
| integer less | 1,024 elements, int64 | 419.3 | 264.4 | 1.59× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,455.0 | 4,700.0 | 1.59× faster |
| Arguments: take clip | 512 × 3, float64 | 2,000.0 | 1,260.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 2,200.0 | 1.59× faster |
| Arguments: empty like shape | 8 × 3, float64 | 350.0 | 220.0 | 1.59× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,732.6 | 1,087.6 | 1.59× faster |
| integer greater | 1,024 elements, int64 | 425.1 | 266.8 | 1.59× faster |
| tan | 1,024 elements | 4,486.1 | 2,813.3 | 1.59× faster |
| bincount | 3 elements | 262.5 | 164.5 | 1.60× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 7,700.0 | 1.60× faster |
| integer greater equal | 1,024 elements, int64 | 403.1 | 252.2 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 2,000.0 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 8,000.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 800.0 | 500.0 | 1.60× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| iterable | 1,024 elements | 118.5 | 74.0 | 1.60× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,300.0 | 1.60× faster |
| Output reuse: divmod | 8 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| round.decimals | 1,024 elements | 2,381.5 | 1,483.0 | 1.61× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 6,100.0 | 1.61× faster |
| around.decimals | 1,024 elements | 2,305.0 | 1,432.0 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 5,900.0 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,400.0 | 7,700.0 | 1.61× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,300.0 | 1.62× faster |
| left shift | 1,024 elements | 546.1 | 337.7 | 1.62× faster |
| fromiter | 3 elements | 433.5 | 268.0 | 1.62× faster |
| equal | 1,024 elements | 402.2 | 248.5 | 1.62× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,800.0 | 6,050.0 | 1.62× faster |
| Array protocol: unpickle | 3 int64 elements | 2,576.8 | 1,587.1 | 1.62× faster |
| vecdot | 1,024 elements | 886.5 | 546.0 | 1.62× faster |
| Array method: astype | 1,024 elements | 454.5 | 279.8 | 1.62× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,400.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| add | 3 elements | 250.6 | 154.2 | 1.63× faster |
| greater equal | 1,024 elements | 435.5 | 267.1 | 1.63× faster |
| integer operator.equal | 1,024 elements, int64 | 438.8 | 269.0 | 1.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 760.0 | 1.63× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Output reuse: trunc | 8 × 3, float64 | 310.0 | 190.0 | 1.63× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 980.0 | 600.0 | 1.63× faster |
| Output reuse: left shift | 512 × 3, int64 | 850.0 | 520.0 | 1.63× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 900.0 | 550.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 2,750.0 | 1.64× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,200.0 | 1.64× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,310.0 | 800.0 | 1.64× faster |
| array | 3 elements | 216.7 | 132.3 | 1.64× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 250.0 | 1.64× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 250.0 | 1.64× faster |
| Arguments: transpose axes | 8 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| Arguments: transpose axes | 512 × 3, float64 | 460.0 | 280.0 | 1.64× faster |
| integer operator.less equal | 1,024 elements, int64 | 435.9 | 264.9 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,550.0 | 5,800.0 | 1.65× faster |
| diag | 32 elements | 1,062.5 | 645.0 | 1.65× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 7,100.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,700.0 | 2,850.0 | 1.65× faster |
| Array method: copy | 3 elements | 169.2 | 102.6 | 1.65× faster |
| deg2rad | 3 elements | 227.9 | 138.1 | 1.65× faster |
| random.uniform | 1,024 elements | 5,063.0 | 3,068.0 | 1.65× faster |
| sin out | 512 elements | 2,360.0 | 1,430.0 | 1.65× faster |
| integer operator.less | 1,024 elements, int64 | 416.0 | 251.9 | 1.65× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 11,900.0 | 7,200.0 | 1.65× faster |
| take | 1,024 elements | 1,465.0 | 886.0 | 1.65× faster |
| degrees | 3 elements | 226.8 | 137.1 | 1.65× faster |
| Output reuse: power | 8 × 3, float64 | 580.0 | 350.0 | 1.66× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 4,655.0 | 1.66× faster |
| mod | 1,024 elements | 5,142.4 | 3,098.2 | 1.66× faster |
| integer abs | 1,024 elements, int64 | 450.1 | 270.3 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 10,000.0 | 6,000.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 240.0 | 1.67× faster |
| Array method: flatten | 1,024 elements | 322.3 | 193.2 | 1.67× faster |
| sort | 1,024 elements, non-monotonic, repeated | 20,122.0 | 12,059.0 | 1.67× faster |
| remainder | 1,024 elements | 5,121.9 | 3,068.3 | 1.67× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,235.0 | 4,330.0 | 1.67× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,050.0 | 6,600.0 | 1.67× faster |
| radians | 3 elements | 217.5 | 129.8 | 1.68× faster |
| array split | 3 elements | 4,262.0 | 2,543.0 | 1.68× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,400.0 | 6,800.0 | 1.68× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,700.0 | 2,800.0 | 1.68× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| subtract | 3 elements | 241.9 | 144.1 | 1.68× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,600.0 | 7,500.0 | 1.68× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,699.5 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,900.0 | 1.68× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,900.0 | 1.68× faster |
| isinf | 1,024 elements | 464.5 | 275.5 | 1.69× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,300.0 | 6,700.0 | 1.69× faster |
| sin | 1,024 elements | 4,128.7 | 2,447.1 | 1.69× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,350.0 | 800.0 | 1.69× faster |
| prod | 1,024 elements | 2,321.5 | 1,372.0 | 1.69× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,250.0 | 3,100.0 | 1.69× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 7,200.0 | 1.69× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 2,800.0 | 1.70× faster |
| Array method: copy | 1,024 elements | 326.9 | 192.6 | 1.70× faster |
| multiply | 3 elements | 260.6 | 153.4 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 1,000.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| var | 1,024 elements | 6,758.0 | 3,962.5 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,655.0 | 970.0 | 1.71× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,050.0 | 1.71× faster |
| integer absolute | 1,024 elements, int64 | 437.9 | 256.4 | 1.71× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 10,250.0 | 6,000.0 | 1.71× faster |
| copysign | 3 elements | 276.0 | 161.5 | 1.71× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 530.0 | 310.0 | 1.71× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 530.0 | 310.0 | 1.71× faster |
| Output reuse: sign | 8 × 3, float64 | 325.0 | 190.0 | 1.71× faster |
| power | 3 elements | 272.4 | 159.2 | 1.71× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,400.0 | 1.71× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,245.0 | 9,470.0 | 1.72× faster |
| integer subtract | 1,024 elements, int64 | 468.7 | 272.5 | 1.72× faster |
| Output reuse: isinf | 8 × 3, float64 | 310.0 | 180.0 | 1.72× faster |
| Output reuse: invert | 8 × 3, int64 | 310.0 | 180.0 | 1.72× faster |
| Array method: all | 1,024 elements | 824.3 | 478.2 | 1.72× faster |
| integer not equal | 1,024 elements, int64 | 433.9 | 251.5 | 1.73× faster |
| operator.left shift | 1,024 elements | 554.4 | 321.2 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: divide | 512 × 3, float64 | 760.0 | 440.0 | 1.73× faster |
| Array method: flatten | 3 elements | 175.7 | 101.7 | 1.73× faster |
| rad2deg | 3 elements | 221.3 | 127.8 | 1.73× faster |
| atleast 2d | 3 elements | 401.0 | 231.5 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 520.0 | 300.0 | 1.73× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 484.3 | 279.4 | 1.73× faster |
| sin out | 8 elements | 330.0 | 190.0 | 1.74× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 7,300.0 | 4,200.0 | 1.74× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,650.0 | 2,100.0 | 1.74× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: sin | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| integer operator.greater equal | 1,024 elements, int64 | 439.2 | 252.2 | 1.74× faster |
| trunc | 3 elements | 263.0 | 151.0 | 1.74× faster |
| atleast 2d | 1,024 elements | 406.0 | 233.0 | 1.74× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 410.0 | 235.0 | 1.74× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 235.0 | 1.74× faster |
| bitwise and | 1,024 elements | 494.9 | 283.6 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,049.5 | 600.0 | 1.75× faster |
| bitwise invert | 1,024 elements | 454.4 | 259.7 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,779.9 | 3,870.0 | 1.75× faster |
| pow | 3 elements | 276.3 | 157.6 | 1.75× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,050.0 | 1.76× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,264.9 | 16,090.0 | 1.76× faster |
| 3D vector component-wise multiplication | pre-existing rows | 265.5 | 151.1 | 1.76× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 250.0 | 1.76× faster |
| Output reuse: expm1 | 8 × 3, float64 | 405.0 | 230.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| square | 3 elements | 255.5 | 145.0 | 1.76× faster |
| cos | 1,024 elements | 4,202.4 | 2,384.1 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: rint | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| bitwise xor | 1,024 elements | 489.1 | 277.1 | 1.77× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| integer multiply | 1,024 elements, int64 | 614.5 | 346.7 | 1.77× faster |
| fabs | 3 elements | 255.0 | 143.5 | 1.78× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 640.0 | 360.0 | 1.78× faster |
| invert | 1,024 elements | 462.0 | 259.6 | 1.78× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,850.0 | 1,600.0 | 1.78× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,100.0 | 2,300.0 | 1.78× faster |
| fmin | 3 elements | 294.5 | 165.0 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 425.8 | 238.5 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| where(condition): 2d | 8 × 2 | 500.0 | 280.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| Output reuse: concatenate | 8 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| remainder | 3 elements | 265.5 | 148.4 | 1.79× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,045.0 | 1,140.0 | 1.79× faster |
| integer operator.not equal | 1,024 elements, int64 | 478.1 | 266.4 | 1.79× faster |
| diagonal | 1 × 3 | 530.5 | 295.5 | 1.80× faster |
| diagonal | 32 × 32 | 536.0 | 298.5 | 1.80× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 345.0 | 1.80× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 500.7 | 278.2 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| in-place floor divide | 3 elements | 900.0 | 500.0 | 1.80× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 350.0 | 1.80× faster |
| bitwise not | 1,024 elements | 467.9 | 259.8 | 1.80× faster |
| integer operator.subtract | 1,024 elements, int64 | 491.6 | 272.9 | 1.80× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,950.0 | 3,300.0 | 1.80× faster |
| integer add | 1,024 elements, int64 | 495.5 | 274.1 | 1.81× faster |
| Arguments: take clip | 8 × 3, float64 | 850.0 | 470.0 | 1.81× faster |
| not equal | 1,024 elements | 462.5 | 255.6 | 1.81× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,800.0 | 2,100.0 | 1.81× faster |
| log | 3 elements | 253.5 | 140.0 | 1.81× faster |
| ndim | 1,024 elements | 169.5 | 93.5 | 1.81× faster |
| integer operator.add | 1,024 elements, int64 | 488.2 | 269.3 | 1.81× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,472.2 | 2,465.2 | 1.81× faster |
| Output reuse: less equal | 512 × 3, float64 | 635.0 | 350.0 | 1.81× faster |
| Output reuse: greater equal | 512 × 3, float64 | 635.0 | 350.0 | 1.81× faster |
| signbit | 1,024 elements | 358.5 | 197.5 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,200.0 | 6,700.0 | 1.82× faster |
| exp | 3 elements | 256.0 | 140.5 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| ndim | 3 elements | 169.0 | 92.5 | 1.83× faster |
| operator.xor | 1,024 elements | 506.1 | 276.4 | 1.83× faster |
| integer operator.multiply | 1,024 elements, int64 | 639.6 | 349.2 | 1.83× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,099.5 | 600.0 | 1.83× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,140.0 | 3,350.0 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: isnan | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| logical or | 1,024 elements | 805.7 | 439.3 | 1.83× faster |
| integer operator.absolute | 1,024 elements, int64 | 506.2 | 275.2 | 1.84× faster |
| argmin | 1,024 elements | 1,127.5 | 611.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| log2 | 3 elements | 255.0 | 138.0 | 1.85× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 6,600.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,350.0 | 1.85× faster |
| Output reuse: abs | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| Output reuse: take | 8 × 3, float64 | 1,150.0 | 620.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: empty like shape | 512 × 3, float64 | 390.0 | 210.0 | 1.86× faster |
| expm1 | 3 elements | 258.5 | 139.0 | 1.86× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 930.0 | 500.0 | 1.86× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,500.0 | 1.86× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| integer power | 1,024 elements, int64 | 1,485.2 | 796.7 | 1.86× faster |
| bitwise or | 1,024 elements | 518.0 | 277.7 | 1.87× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,912.5 | 11,190.0 | 1.87× faster |
| 2D vector subtraction | pre-existing rows | 266.9 | 142.5 | 1.87× faster |
| 3D vector subtraction | pre-existing rows | 269.4 | 143.8 | 1.87× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 600.0 | 320.0 | 1.88× faster |
| array split | 1,024 elements | 5,158.5 | 2,749.0 | 1.88× faster |
| mod | 3 elements | 281.1 | 149.6 | 1.88× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,350.0 | 3,900.0 | 1.88× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,450.0 | 1,300.0 | 1.88× faster |
| integer pow | 1,024 elements, int64 | 1,486.7 | 788.6 | 1.89× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,750.0 | 1.89× faster |
| frombuffer | 3 elements | 231.0 | 122.5 | 1.89× faster |
| 2D vector addition | pre-existing rows | 283.1 | 150.1 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 30,540.0 | 16,134.9 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| arctan | 3 elements | 258.5 | 136.5 | 1.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,700.0 | 6,700.0 | 1.90× faster |
| unique: return counts | 512 elements | 7,570.0 | 3,990.0 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 2,000.0 | 1.90× faster |
| integer maximum | 1,024 elements, int64 | 451.7 | 237.6 | 1.90× faster |
| 3D vector addition | pre-existing rows | 281.6 | 148.0 | 1.90× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,000.0 | 2,100.0 | 1.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 3,150.0 | 1.90× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,100.0 | 6,350.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,099.5 | 5,300.0 | 1.91× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,315.0 | 4,360.0 | 1.91× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 6,500.0 | 1.91× faster |
| rint | 3 elements | 250.0 | 131.0 | 1.91× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,200.0 | 2,200.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 420.0 | 220.0 | 1.91× faster |
| fmin.different | 3 elements | 253.5 | 132.5 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 11,100.0 | 5,800.0 | 1.91× faster |
| copy | 1,024 elements | 484.5 | 253.0 | 1.92× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 5,300.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| integer divide | 1,024 elements, int64 | 1,189.0 | 620.2 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 243.5 | 127.0 | 1.92× faster |
| frombuffer | 1,024 elements | 233.5 | 121.5 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,700.0 | 6,600.0 | 1.92× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,540.0 | 1,320.0 | 1.92× faster |
| arcsin | 3 elements | 262.0 | 136.0 | 1.93× faster |
| 2D vector component-wise multiplication | pre-existing rows | 274.7 | 142.5 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,699.5 | 1,400.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 2,800.0 | 1.93× faster |
| normalize | 1,024 elements | 1,843.2 | 955.3 | 1.93× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,750.0 | 6,600.0 | 1.93× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 300.0 | 1.93× faster |
| integer operator.invert | 1,024 elements, int64 | 523.3 | 270.6 | 1.93× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 330.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,800.0 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,850.0 | 1.95× faster |
| interp.periodic | 1,024 elements | 26,125.0 | 13,401.5 | 1.95× faster |
| divide | 3 elements | 239.2 | 122.4 | 1.95× faster |
| Arguments: take wrap | 8 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,350.0 | 1.96× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,350.0 | 1,200.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 530.0 | 270.0 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 530.0 | 270.0 | 1.96× faster |
| true divide | 3 elements | 252.8 | 128.7 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| log1p | 3 elements | 267.5 | 136.0 | 1.97× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,859.9 | 15,180.0 | 1.97× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 610.0 | 1.97× faster |
| logical xor | 3 elements | 259.1 | 131.6 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,915.0 | 970.0 | 1.97× faster |
| logical or | 3 elements | 261.4 | 132.1 | 1.98× faster |
| operator.divmod | 3 elements | 561.0 | 283.0 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,508.8 | 761.1 | 1.98× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 405.0 | 204.0 | 1.99× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,222.3 | 615.4 | 1.99× faster |
| fmax | 3 elements | 322.0 | 162.0 | 1.99× faster |
| sinh | 3 elements | 266.0 | 133.5 | 1.99× faster |
| linalg.norm | 1,024 elements | 1,254.4 | 628.9 | 1.99× faster |
| Array method: astype | 3 elements | 218.8 | 109.6 | 2.00× faster |
| integer divmod | 3 elements, int64 | 566.5 | 283.6 | 2.00× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,400.0 | 1,700.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,250.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 700.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 450.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 450.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 700.0 | 350.0 | 2.00× faster |
| signbit | 3 elements | 255.5 | 127.5 | 2.00× faster |
| empty like | 3 elements | 238.0 | 118.5 | 2.01× faster |
| arcsinh | 3 elements | 273.0 | 135.5 | 2.01× faster |
| Output reuse: remainder | 8 × 3, float64 | 545.0 | 270.0 | 2.02× faster |
| column stack | 1,024 elements | 1,798.5 | 890.0 | 2.02× faster |
| isnan | 1,024 elements | 566.0 | 279.5 | 2.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 33,340.0 | 16,455.0 | 2.03× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,980.0 | 3,935.0 | 2.03× faster |
| bitwise or | 3 elements | 242.7 | 119.5 | 2.03× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,050.0 | 1,500.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 12,000.0 | 5,900.0 | 2.03× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,200.0 | 5,500.0 | 2.04× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,100.0 | 5,450.0 | 2.04× faster |
| greater | 3 elements | 266.2 | 130.6 | 2.04× faster |
| Output reuse: sinh | 8 × 3, float64 | 470.0 | 230.0 | 2.04× faster |
| integer true divide | 1,024 elements, int64 | 1,270.2 | 620.4 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,600.0 | 1,750.0 | 2.06× faster |
| isnan | 3 elements | 265.5 | 129.0 | 2.06× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,550.0 | 5,600.0 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 245.6 | 119.0 | 2.06× faster |
| copy | 3 elements | 321.0 | 155.5 | 2.06× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,900.0 | 1,400.0 | 2.07× faster |
| arange | 3 elements | 273.9 | 132.1 | 2.07× faster |
| integer floor divide | 3 elements, int64 | 241.4 | 116.3 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,300.0 | 2.08× faster |
| Arguments: astype dtype | 8 × 3, float64 | 270.0 | 130.0 | 2.08× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,410.0 | 1,160.0 | 2.08× faster |
| greater equal | 3 elements | 272.3 | 130.9 | 2.08× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 5,100.0 | 2,450.0 | 2.08× faster |
| ceil | 3 elements | 221.3 | 106.3 | 2.08× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,250.0 | 600.0 | 2.08× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,200.0 | 2.08× faster |
| logical and | 3 elements | 259.9 | 124.5 | 2.09× faster |
| arcsinh | 1,024 elements | 7,343.5 | 3,517.5 | 2.09× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,295.0 | 620.0 | 2.09× faster |
| arctan2 | 3 elements | 258.4 | 123.6 | 2.09× faster |
| isfinite | 3 elements | 260.0 | 124.0 | 2.10× faster |
| isscalar | 3 elements | 562.0 | 268.0 | 2.10× faster |
| integer less equal | 3 elements, int64 | 241.2 | 114.9 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| split | 3 elements | 4,725.0 | 2,247.5 | 2.10× faster |
| Array protocol: pickle | 3 int64 elements | 3,988.3 | 1,895.9 | 2.10× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| in-place floor divide | 1,024 elements | 1,900.0 | 900.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| hypot | 3 elements | 257.6 | 121.3 | 2.12× faster |
| isscalar | 1,024 elements | 566.0 | 266.5 | 2.12× faster |
| not equal | 3 elements | 254.5 | 119.8 | 2.12× faster |
| floor | 3 elements | 217.8 | 102.4 | 2.13× faster |
| integer not equal | 3 elements, int64 | 241.6 | 113.3 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 1,800.0 | 2.14× faster |
| maximum | 3 elements | 264.3 | 123.5 | 2.14× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,500.0 | 3,500.0 | 2.14× faster |
| bitwise and | 3 elements | 255.5 | 119.2 | 2.14× faster |
| integer less | 3 elements, int64 | 241.6 | 112.5 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| bitwise xor | 3 elements | 241.6 | 112.1 | 2.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,949.5 | 7,400.0 | 2.16× faster |
| Output reuse: take | 512 × 3, float64 | 2,160.0 | 1,000.0 | 2.16× faster |
| integer pow | 3 elements, int64 | 238.9 | 110.6 | 2.16× faster |
| integer greater | 3 elements, int64 | 244.1 | 113.0 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,105.0 | 510.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| invert | 3 elements | 214.3 | 98.6 | 2.17× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 500.0 | 230.0 | 2.17× faster |
| integer remainder | 3 elements, int64 | 239.4 | 109.8 | 2.18× faster |
| cos | 3 elements | 219.4 | 100.6 | 2.18× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 550.0 | 2.18× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,900.0 | 870.0 | 2.18× faster |
| left shift | 3 elements | 257.8 | 117.7 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| right shift | 3 elements | 244.7 | 111.6 | 2.19× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,350.0 | 7,000.0 | 2.19× faster |
| minimum | 3 elements | 260.3 | 118.5 | 2.20× faster |
| sin | 3 elements | 219.5 | 99.9 | 2.20× faster |
| size | 1,024 elements | 210.0 | 95.5 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| integer multiply | 3 elements, int64 | 239.2 | 108.7 | 2.20× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,850.0 | 7,200.0 | 2.20× faster |
| integer positive | 3 elements, int64 | 216.9 | 98.3 | 2.21× faster |
| empty like | 1,024 elements | 264.0 | 119.5 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,200.0 | 1,900.0 | 2.21× faster |
| array equal | 1,024 elements | 1,177.0 | 531.0 | 2.22× faster |
| integer mod | 3 elements, int64 | 240.8 | 108.6 | 2.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,750.0 | 7,100.0 | 2.22× faster |
| bitwise not | 3 elements | 216.7 | 97.6 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| integer add | 3 elements, int64 | 241.4 | 108.6 | 2.22× faster |
| integer negative | 3 elements, int64 | 219.9 | 98.5 | 2.23× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 425.0 | 190.0 | 2.24× faster |
| Output reuse: minimum | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| equal | 3 elements | 250.3 | 111.7 | 2.24× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,650.0 | 2.24× faster |
| operator.floordiv | 3 elements | 261.1 | 116.2 | 2.25× faster |
| integer subtract | 3 elements, int64 | 240.5 | 107.0 | 2.25× faster |
| integer equal | 3 elements, int64 | 259.4 | 115.4 | 2.25× faster |
| integer operator.bitwise or | 3 elements, int64 | 267.1 | 118.8 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,349.5 | 600.0 | 2.25× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,170.0 | 520.0 | 2.25× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,350.0 | 600.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place bitwise or | 3 elements | 900.0 | 400.0 | 2.25× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| Output reuse: hypot | 8 × 3, float64 | 540.0 | 240.0 | 2.25× faster |
| arcsin | 1,024 elements | 6,707.0 | 2,979.0 | 2.25× faster |
| arccos | 3 elements | 222.2 | 98.5 | 2.26× faster |
| less equal | 3 elements | 277.7 | 122.9 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,150.0 | 2.26× faster |
| integer power | 3 elements, int64 | 253.3 | 111.8 | 2.27× faster |
| sign | 3 elements | 231.2 | 102.0 | 2.27× faster |
| where | 1,024 elements | 1,120.0 | 493.5 | 2.27× faster |
| integer maximum | 3 elements, int64 | 241.3 | 106.3 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,150.0 | 2.27× faster |
| integer minimum | 3 elements, int64 | 242.2 | 106.5 | 2.27× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,100.0 | 1,800.0 | 2.28× faster |
| copysign | 1,024 elements | 762.0 | 334.5 | 2.28× faster |
| operator.left shift | 3 elements | 268.1 | 117.5 | 2.28× faster |
| tan | 3 elements | 228.1 | 99.9 | 2.28× faster |
| Output reuse: stack | 512 × 3, float64 | 5,005.0 | 2,190.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,800.0 | 5,600.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,200.0 | 1,400.0 | 2.29× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,605.0 | 700.0 | 2.29× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,225.0 | 970.0 | 2.29× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,700.0 | 2.29× faster |
| less | 3 elements | 274.4 | 119.5 | 2.30× faster |
| 3D vector component-wise division | pre-existing rows | 272.9 | 118.8 | 2.30× faster |
| integer operator.power | 3 elements, int64 | 259.5 | 112.9 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 200.0 | 2.30× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,300.0 | 2.30× faster |
| integer operator.less equal | 3 elements, int64 | 264.4 | 114.7 | 2.31× faster |
| bitwise invert | 3 elements | 216.9 | 94.0 | 2.31× faster |
| integer operator.not equal | 3 elements, int64 | 277.6 | 120.3 | 2.31× faster |
| log10 | 1,024 elements | 6,917.0 | 2,997.5 | 2.31× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,300.0 | 2.31× faster |
| integer operator.remainder | 3 elements, int64 | 260.7 | 112.9 | 2.31× faster |
| integer operator.greater | 3 elements, int64 | 277.0 | 119.6 | 2.32× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,580.0 | 680.0 | 2.32× faster |
| integer operator.greater equal | 3 elements, int64 | 279.3 | 120.2 | 2.32× faster |
| Output reuse: multiply | 8 × 3, float64 | 465.0 | 200.0 | 2.33× faster |
| column stack | 3 elements | 1,221.0 | 525.0 | 2.33× faster |
| arccos | 1,024 elements | 4,337.2 | 1,863.6 | 2.33× faster |
| operator.xor | 3 elements | 270.3 | 116.0 | 2.33× faster |
| 2D vector component-wise division | pre-existing rows | 275.2 | 118.1 | 2.33× faster |
| logical not | 3 elements | 219.8 | 94.3 | 2.33× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 180.0 | 2.33× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,199.5 | 2.33× faster |
| positive | 3 elements | 229.0 | 97.7 | 2.34× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: maximum | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: fmin | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,370.0 | 580.0 | 2.36× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| Output reuse: vecdot | 8 × 3, float64 | 710.0 | 300.0 | 2.37× faster |
| array equiv | 3 elements | 1,088.5 | 459.5 | 2.37× faster |
| integer operator.bitwise and | 3 elements, int64 | 267.1 | 112.5 | 2.37× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 391.4 | 164.6 | 2.38× faster |
| absolute | 3 elements | 220.2 | 92.6 | 2.38× faster |
| unravel index | 1,024 elements | 1,918.0 | 805.5 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| integer operator.equal | 3 elements, int64 | 278.9 | 116.7 | 2.39× faster |
| integer operator.add | 3 elements, int64 | 268.8 | 112.4 | 2.39× faster |
| integer positive | 1,024 elements, int64 | 468.6 | 195.9 | 2.39× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,950.0 | 1,230.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,800.0 | 2,000.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 480.0 | 200.0 | 2.40× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 350.0 | 2.40× faster |
| sqrt | 3 elements | 222.0 | 92.2 | 2.41× faster |
| integer abs | 3 elements, int64 | 220.6 | 91.5 | 2.41× faster |
| result type | 1,024 elements | 165.1 | 68.4 | 2.41× faster |
| integer operator.less | 3 elements, int64 | 277.0 | 114.7 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,200.0 | 2.42× faster |
| result type | 3 elements | 165.8 | 68.6 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| nonzero | 3 elements | 432.0 | 178.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| searchsorted | 1,024 elements | 9,680.0 | 3,970.5 | 2.44× faster |
| operator.right shift | 3 elements | 268.5 | 110.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,130.0 | 870.0 | 2.45× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,560.0 | 1,045.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,080.0 | 440.0 | 2.45× faster |
| integer operator.multiply | 3 elements, int64 | 265.2 | 107.7 | 2.46× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,600.0 | 2.47× faster |
| Output reuse: copysign | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| integer operator.subtract | 3 elements, int64 | 265.6 | 107.3 | 2.48× faster |
| negative | 3 elements | 222.1 | 89.4 | 2.48× faster |
| full | 1,024 elements | 728.5 | 293.0 | 2.49× faster |
| any | 1,024 elements | 1,620.0 | 651.5 | 2.49× faster |
| abs | 3 elements | 219.4 | 88.2 | 2.49× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,500.0 | 1,000.0 | 2.50× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,250.0 | 900.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,830.0 | 730.0 | 2.51× faster |
| 2D vector absolute value | pre-existing rows | 220.7 | 88.0 | 2.51× faster |
| around.decimals | 3 elements | 1,659.5 | 660.0 | 2.51× faster |
| integer absolute | 3 elements, int64 | 230.4 | 91.5 | 2.52× faster |
| 3D vector absolute value | pre-existing rows | 223.5 | 88.7 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,400.0 | 4,100.0 | 2.54× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,900.0 | 3,900.0 | 2.54× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 185.0 | 2.54× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: unique equal nan | 512 elements | 7,340.0 | 2,880.0 | 2.55× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,750.0 | 1,470.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,280.0 | 500.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| split | 1,024 elements | 7,633.0 | 2,969.5 | 2.57× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| Array method: prod | 3 elements | 496.0 | 192.0 | 2.58× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 850.0 | 2.59× faster |
| Array method: max | 3 elements | 366.8 | 141.6 | 2.59× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,100.0 | 2.59× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| Output reuse: greater | 8 × 3, float64 | 480.0 | 185.0 | 2.59× faster |
| shape | 3 elements | 192.0 | 74.0 | 2.59× faster |
| Array method: min | 3 elements | 363.6 | 139.9 | 2.60× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| Output reuse: round | 8 × 3, float64 | 780.0 | 300.0 | 2.60× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,150.0 | 3,900.0 | 2.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| isneginf | 1,024 elements | 1,215.0 | 465.5 | 2.61× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| bool | scalar 1,024 | 198.5 | 76.0 | 2.61× faster |
| unravel index | 3 elements | 596.0 | 227.5 | 2.62× faster |
| bool | scalar 3 | 198.0 | 75.5 | 2.62× faster |
| shape | 1,024 elements | 193.0 | 73.5 | 2.63× faster |
| vstack | 3 elements | 1,392.0 | 530.0 | 2.63× faster |
| diag | 3 elements | 800.0 | 304.5 | 2.63× faster |
| round.decimals | 3 elements | 1,742.5 | 663.0 | 2.63× faster |
| reshape | 1,024 elements | 549.5 | 209.0 | 2.63× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 950.0 | 2.63× faster |
| floor divide | 3 elements | 370.8 | 140.9 | 2.63× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,160.0 | 3,100.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| where(condition): 2d | 512 × 2 | 4,375.0 | 1,650.0 | 2.65× faster |
| log10 | 3 elements | 362.5 | 136.5 | 2.66× faster |
| transpose | 16 × 64 | 326.0 | 122.5 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,640.0 | 615.0 | 2.67× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,840.0 | 1,440.0 | 2.67× faster |
| transpose | 1 × 3 | 324.0 | 121.5 | 2.67× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,150.0 | 430.0 | 2.67× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,100.0 | 2.68× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,665.0 | 620.0 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,045.0 | 760.0 | 2.69× faster |
| Arguments: index range | 512 × 3, float64 | 18,035.0 | 6,695.0 | 2.69× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,870.0 | 690.0 | 2.71× faster |
| integer operator.invert | 3 elements, int64 | 259.9 | 95.8 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,900.0 | 700.0 | 2.71× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 4,080.0 | 2.72× faster |
| Output reuse: positive | 512 × 3, float64 | 870.0 | 320.0 | 2.72× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,450.0 | 900.0 | 2.72× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| eye | 2 × 2 | 780.0 | 285.0 | 2.74× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,140.0 | 780.0 | 2.74× faster |
| sinh | 1,024 elements | 6,806.0 | 2,475.5 | 2.75× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,200.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| integer operator.positive | 1,024 elements, int64 | 530.8 | 192.5 | 2.76× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 800.0 | 290.0 | 2.76× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,050.0 | 2.76× faster |
| Arguments: reshape copy | 8 × 3, float64 | 830.0 | 300.0 | 2.77× faster |
| eye | 32 × 32 | 1,068.0 | 386.0 | 2.77× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 430.0 | 2.77× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,140.0 | 1,490.0 | 2.78× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,150.0 | 2.78× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,930.0 | 690.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,130.0 | 760.0 | 2.80× faster |
| integer operator.positive | 3 elements, int64 | 268.8 | 95.8 | 2.81× faster |
| outer | 1,024 elements | 7,037.0 | 2,507.0 | 2.81× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,940.0 | 690.0 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,100.0 | 4,300.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,400.0 | 2.82× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,370.0 | 840.0 | 2.82× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,185.0 | 420.0 | 2.82× faster |
| nonzero | 1,024 elements | 2,452.0 | 869.0 | 2.82× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 4,000.0 | 2.83× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 4,000.0 | 2.83× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,550.0 | 900.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| integer operator.negative | 3 elements, int64 | 259.4 | 91.4 | 2.84× faster |
| 3D vector unary plus | pre-existing rows | 258.9 | 91.1 | 2.84× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,650.0 | 580.0 | 2.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 13,100.0 | 4,600.0 | 2.85× faster |
| Output reuse: sum | 512 × 3, float64 | 5,130.0 | 1,800.0 | 2.85× faster |
| squared distance | 1,024 elements | 1,293.3 | 453.4 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 301.5 | 105.5 | 2.86× faster |
| Array method: any | 3 elements | 765.5 | 267.5 | 2.86× faster |
| integer operator.absolute | 3 elements, int64 | 277.3 | 96.1 | 2.89× faster |
| clip | 1,024 elements | 1,666.3 | 577.4 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| count nonzero | 3 elements | 234.0 | 81.0 | 2.89× faster |
| sort | 3 elements, non-monotonic | 601.5 | 208.0 | 2.89× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,149.5 | 4,200.0 | 2.89× faster |
| 2D vector unary plus | pre-existing rows | 261.5 | 90.3 | 2.90× faster |
| full like | 1,024 elements | 930.5 | 320.0 | 2.91× faster |
| 2D vector negation | pre-existing rows | 249.4 | 85.7 | 2.91× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 650.0 | 2.92× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,050.0 | 2.93× faster |
| diff | 1,024 elements | 1,739.5 | 594.0 | 2.93× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| flatnonzero | 1,024 elements | 2,821.0 | 961.0 | 2.94× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 950.0 | 2.95× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 950.0 | 2.95× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,950.0 | 1,000.0 | 2.95× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,100.0 | 2.95× faster |
| 3D vector negation | pre-existing rows | 257.9 | 86.8 | 2.97× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,950.0 | 2,000.0 | 2.97× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 5,200.0 | 2.98× faster |
| Output reuse: stack | 8 × 3, float64 | 1,760.0 | 590.0 | 2.98× faster |
| random.randint | 1,024 elements | 9,274.0 | 3,108.0 | 2.98× faster |
| broadcast arrays | 3 elements | 963.0 | 322.0 | 2.99× faster |
| reshape | 3 elements | 559.5 | 187.0 | 2.99× faster |
| Arguments: interp period | 512 elements | 10,155.0 | 3,390.0 | 3.00× faster |
| repeat | 1,024 elements | 2,401.5 | 801.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,900.0 | 5,300.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,100.0 | 700.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,100.0 | 700.0 | 3.00× faster |
| trace | 32 × 32 | 811.0 | 269.0 | 3.01× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,341.5 | 7,077.6 | 3.02× faster |
| ones | 1,024 elements | 819.3 | 271.5 | 3.02× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,250.0 | 3.02× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,270.0 | 420.0 | 3.02× faster |
| stack | 1,024 elements | 1,765.9 | 582.6 | 3.03× faster |
| all | 1,024 elements | 1,392.1 | 458.4 | 3.04× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,230.0 | 730.0 | 3.05× faster |
| array equiv | 1,024 elements | 1,806.5 | 590.5 | 3.06× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,330.0 | 3,370.0 | 3.07× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,450.0 | 2,100.0 | 3.07× faster |
| intp | scalar 3 | 230.5 | 75.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,400.0 | 780.0 | 3.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,850.0 | 600.0 | 3.08× faster |
| Array protocol: iter | 1,024 int64 elements | 21,544.5 | 6,986.6 | 3.08× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 20,100.0 | 6,500.0 | 3.09× faster |
| Output reuse: std | 512 × 3, float64 | 15,880.0 | 5,135.0 | 3.09× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| int64 | scalar 3 | 230.5 | 74.0 | 3.11× faster |
| fliplr | 1,024 elements | 294.5 | 94.5 | 3.12× faster |
| fliplr | 3 elements | 295.5 | 94.5 | 3.13× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,400.0 | 6,200.0 | 3.13× faster |
| around | 1,024 elements | 931.5 | 297.5 | 3.13× faster |
| int64 | scalar 1,024 | 232.0 | 74.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 700.0 | 3.14× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| nanmax | 1,024 elements, finite/NaN | 2,038.0 | 647.5 | 3.15× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| linspace: dtype=float64 | 512 samples | 3,499.9 | 1,110.0 | 3.15× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,100.0 | 5,100.0 | 3.16× faster |
| intp | scalar 1,024 | 234.0 | 74.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,555.0 | 490.0 | 3.17× faster |
| matmul | 1,024 elements | 967.7 | 303.6 | 3.19× faster |
| divmod | 3 elements | 566.3 | 177.5 | 3.19× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,399.5 | 2,000.0 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,400.0 | 4,800.0 | 3.21× faster |
| Array method: sum | 1,024 elements | 546.3 | 169.6 | 3.22× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,935.0 | 600.0 | 3.23× faster |
| frombuffer.offset | 3 elements | 435.5 | 135.0 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,750.0 | 2,400.0 | 3.23× faster |
| size | 3 elements | 308.5 | 95.5 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| Arguments: std dtype | 512 × 3, float64 | 16,000.0 | 4,950.0 | 3.23× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,850.0 | 3.24× faster |
| Array protocol: repr | 1,024 int64 elements | 18,602.0 | 5,731.9 | 3.25× faster |
| frombuffer.offset | 1,024 elements | 436.5 | 134.5 | 3.25× faster |
| rollaxis | 1 × 3 | 527.5 | 162.5 | 3.25× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,240.0 | 690.0 | 3.25× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 14,950.0 | 4,600.0 | 3.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,200.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| Arguments: std correction | 512 × 3, float64 | 16,025.0 | 4,930.0 | 3.25× faster |
| round | 1,024 elements | 876.2 | 269.4 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,600.0 | 3.26× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,250.0 | 690.0 | 3.26× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| Arguments: std ddof | 512 × 3, float64 | 16,195.0 | 4,960.0 | 3.27× faster |
| random.rand | 3 elements | 442.5 | 135.5 | 3.27× faster |
| positive | 1,024 elements | 616.1 | 188.6 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,200.0 | 2,200.0 | 3.27× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,200.0 | 3.27× faster |
| nanmin | 1,024 elements, finite/NaN | 2,156.0 | 657.5 | 3.28× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,300.0 | 700.0 | 3.29× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 2,000.0 | 3.30× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| Array method: any | 1,024 elements | 916.5 | 277.0 | 3.31× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 630.0 | 190.0 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 900.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| trace | 1 × 3 | 853.5 | 255.0 | 3.35× faster |
| Output reuse: clip | 8 × 3, float64 | 1,510.0 | 450.0 | 3.36× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,700.0 | 1,100.0 | 3.36× faster |
| Arguments: index range | 8 × 3, float64 | 1,515.0 | 450.0 | 3.37× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 950.0 | 3.37× faster |
| broadcast arrays | 1,024 elements | 969.0 | 287.5 | 3.37× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,200.0 | 3.38× faster |
| array equal | 3 elements | 1,004.5 | 297.5 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,200.0 | 650.0 | 3.38× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 650.0 | 3.38× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,300.0 | 3.38× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,600.0 | 1,350.0 | 3.41× faster |
| linspace: dtype=int64 | 512 samples | 4,235.0 | 1,240.0 | 3.42× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| cumprod | 1,024 elements | 4,476.5 | 1,307.9 | 3.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,450.0 | 1,300.0 | 3.42× faster |
| Array protocol: iter | 3 int64 elements | 473.4 | 137.9 | 3.43× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,235.0 | 650.0 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 590.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,585.0 | 750.0 | 3.45× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D vector addition | indexed row, tuple as left operand | 503.2 | 145.7 | 3.45× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 6,300.0 | 3.46× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| moveaxis | 1 × 3 | 2,186.0 | 628.0 | 3.48× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,080.0 | 310.0 | 3.48× faster |
| identity | 32 × 32 | 1,441.0 | 413.5 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,450.0 | 700.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 600.0 | 3.50× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,095.0 | 595.0 | 3.52× faster |
| Output reuse: argmax | 8 × 3, float64 | 810.0 | 230.0 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,100.0 | 3.52× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 6,300.0 | 3.52× faster |
| matmul | 3 elements | 501.7 | 142.1 | 3.53× faster |
| vecdot | 3 elements | 422.0 | 119.5 | 3.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 580.0 | 3.53× faster |
| Output reuse: ptp | 8 × 3, float64 | 2,015.0 | 570.0 | 3.54× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,100.0 | 310.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,800.0 | 3.56× faster |
| Output reuse: mean | 512 × 3, float64 | 6,400.0 | 1,800.0 | 3.56× faster |
| 3D vector addition | indexed row, tuple as left operand | 524.8 | 146.9 | 3.57× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,800.0 | 1,900.0 | 3.58× faster |
| distance | 1,024 elements | 1,756.8 | 490.1 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 514.0 | 143.2 | 3.59× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 510.1 | 142.1 | 3.59× faster |
| Array method: sum | 3 elements | 391.6 | 108.9 | 3.60× faster |
| Arguments: full like shape | 8 × 3, float64 | 900.0 | 250.0 | 3.60× faster |
| ones like | 1,024 elements | 1,078.0 | 298.5 | 3.61× faster |
| diff | 3 elements | 1,502.5 | 415.0 | 3.62× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,350.0 | 1,200.0 | 3.62× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,900.0 | 800.0 | 3.62× faster |
| 2D vector addition | indexed row, tuple as right operand | 512.0 | 141.1 | 3.63× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 530.5 | 146.0 | 3.63× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 520.0 | 3.63× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,890.0 | 520.0 | 3.63× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 1,100.0 | 3.64× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 530.3 | 145.7 | 3.64× faster |
| ravel multi index | 3 elements | 655.0 | 179.0 | 3.66× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,200.0 | 600.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| ix  | 1,024 elements | 1,656.1 | 450.1 | 3.68× faster |
| stack | 3 elements | 1,390.2 | 376.8 | 3.69× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,700.0 | 459.9 | 3.70× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 532.2 | 143.1 | 3.72× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 531.9 | 143.0 | 3.72× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: argmin | 8 × 3, float64 | 820.0 | 220.0 | 3.73× faster |
| meshgrid | two 32-element vectors | 8,861.0 | 2,374.5 | 3.73× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,800.0 | 750.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as right operand | 532.6 | 142.6 | 3.73× faster |
| where | 3 elements | 486.5 | 129.9 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,000.0 | 800.0 | 3.75× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 514.7 | 137.2 | 3.75× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,890.0 | 1,570.0 | 3.75× faster |
| broadcast shapes | 3 elements | 939.0 | 250.0 | 3.76× faster |
| operator.matmul | 1,024 elements | 922.0 | 243.5 | 3.79× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 549.5 | 145.1 | 3.79× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 470.0 | 3.79× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 910.0 | 240.0 | 3.79× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 548.7 | 144.7 | 3.79× faster |
| Arguments: searchsorted right | 512 elements | 835.0 | 220.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| broadcast shapes | 1,024 elements | 943.5 | 248.0 | 3.80× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 527.0 | 138.5 | 3.81× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,050.0 | 800.0 | 3.81× faster |
| Arguments: ones like shape | 8 × 3, float64 | 915.0 | 240.0 | 3.81× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,305.0 | 1,390.0 | 3.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| Output reuse: cumsum | 512 × 3, float64 | 5,045.0 | 1,320.0 | 3.82× faster |
| take | 3 elements | 707.5 | 185.0 | 3.82× faster |
| Output reuse: cumprod | 512 × 3, float64 | 5,010.0 | 1,310.0 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,330.0 | 1,390.0 | 3.83× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,090.0 | 545.0 | 3.83× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 650.0 | 3.85× faster |
| ix  | 3 elements | 1,654.5 | 429.9 | 3.85× faster |
| squared length | 1,024 elements | 824.6 | 213.9 | 3.86× faster |
| linspace: dtype=bool | 512 samples | 3,820.0 | 990.0 | 3.86× faster |
| inner | 1,024 elements | 940.5 | 242.5 | 3.88× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.3 | 111.4 | 3.88× faster |
| dot | 1,024 elements | 796.0 | 204.8 | 3.89× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,450.0 | 2,430.0 | 3.89× faster |
| identity | 2 × 2 | 1,192.5 | 306.5 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,950.0 | 500.0 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 200.0 | 3.90× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 532.8 | 136.6 | 3.90× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,250.0 | 1,600.0 | 3.91× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 920.0 | 235.0 | 3.91× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 554.3 | 141.0 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 438.4 | 111.5 | 3.93× faster |
| broadcast to | 3 elements | 1,723.5 | 437.5 | 3.94× faster |
| Output reuse: amax | 512 × 3, float64 | 8,950.0 | 2,270.0 | 3.94× faster |
| linspace: retstep=True | 512 samples | 3,315.0 | 840.0 | 3.95× faster |
| 2D vector subtraction | existing row, tuple as right operand | 437.8 | 110.6 | 3.96× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,600.0 | 650.0 | 4.00× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 800.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 1,000.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| hstack | 1,024 elements | 1,363.6 | 340.9 | 4.00× faster |
| Output reuse: ptp | 512 × 3, float64 | 17,105.0 | 4,260.0 | 4.02× faster |
| radians | 1,024 elements | 1,198.3 | 297.8 | 4.02× faster |
| 3D vector subtraction | existing row, tuple as right operand | 448.6 | 110.9 | 4.05× faster |
| moveaxis | 16 × 64 | 2,535.0 | 625.0 | 4.06× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,965.0 | 730.0 | 4.06× faster |
| 2D vector addition | existing row, tuple as right operand | 449.6 | 109.7 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 950.0 | 4.11× faster |
| expand dims | 3 elements | 1,265.0 | 308.0 | 4.11× faster |
| 2D vector addition | existing row, tuple as left operand | 434.3 | 105.7 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,900.0 | 460.0 | 4.13× faster |
| integer divide | 3 elements, int64 | 515.3 | 124.6 | 4.14× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 445.1 | 107.1 | 4.16× faster |
| integer operator.matmul | 3 elements, int64 | 490.8 | 117.6 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 450.4 | 107.7 | 4.18× faster |
| 2D vector subtraction | existing row, tuple as left operand | 452.5 | 107.7 | 4.20× faster |
| rollaxis | 16 × 64 | 595.5 | 141.5 | 4.21× faster |
| broadcast to | 1,024 elements | 1,717.0 | 407.5 | 4.21× faster |
| deg2rad | 1,024 elements | 1,247.8 | 295.9 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| full | 3 elements | 500.5 | 118.5 | 4.22× faster |
| Output reuse: var | 512 × 3, float64 | 15,425.0 | 3,645.0 | 4.23× faster |
| std | 1,024 elements | 6,690.0 | 1,578.0 | 4.24× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 31,819.9 | 7,505.0 | 4.24× faster |
| 3D vector subtraction | existing row, tuple as left operand | 486.4 | 114.7 | 4.24× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 445.7 | 105.1 | 4.24× faster |
| integer true divide | 3 elements, int64 | 543.5 | 128.0 | 4.25× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 457.0 | 107.6 | 4.25× faster |
| Array method: all | 3 elements | 627.1 | 147.1 | 4.26× faster |
| 3D vector addition | existing row, tuple as left operand | 456.8 | 107.0 | 4.27× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,850.0 | 900.0 | 4.28× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,370.0 | 320.0 | 4.28× faster |
| vstack | 1,024 elements | 3,348.0 | 777.5 | 4.31× faster |
| cumsum | 1,024 elements | 5,781.0 | 1,340.5 | 4.31× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,400.0 | 3,800.0 | 4.32× faster |
| 3D vector addition | existing row, tuple as right operand | 469.2 | 108.6 | 4.32× faster |
| expand dims | 1,024 elements | 1,324.5 | 306.5 | 4.32× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,600.0 | 600.0 | 4.33× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| full like | 3 elements | 644.5 | 148.5 | 4.34× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 30,434.9 | 6,985.0 | 4.36× faster |
| integer operator.true divide | 3 elements, int64 | 527.8 | 120.7 | 4.37× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,415.0 | 1,695.0 | 4.37× faster |
| unique: return index | 512 elements | 9,110.0 | 2,080.0 | 4.38× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,510.0 | 3,540.0 | 4.38× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,450.0 | 330.0 | 4.39× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 469.4 | 106.8 | 4.40× faster |
| Arguments: var correction | 512 × 3, float64 | 15,575.0 | 3,540.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,730.0 | 6,290.0 | 4.41× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,195.0 | 950.0 | 4.42× faster |
| operator.matmul | 3 elements | 456.0 | 103.0 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,980.0 | 1,120.0 | 4.45× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 3,800.0 | 4.45× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,625.0 | 3,505.0 | 4.46× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,700.0 | 1,500.0 | 4.47× faster |
| meshgrid | two 3-element vectors | 7,781.5 | 1,732.5 | 4.49× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,485.0 | 770.0 | 4.53× faster |
| zeros like: dtype=bool | 8 elements | 860.0 | 190.0 | 4.53× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,490.0 | 550.0 | 4.53× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 320.0 | 4.53× faster |
| zeros like: dtype=float | 512 elements | 1,020.0 | 225.0 | 4.53× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,970.0 | 655.0 | 4.53× faster |
| Output reuse: prod | 512 × 3, float64 | 4,540.0 | 1,000.0 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,469.9 | 6,255.0 | 4.55× faster |
| zeros like: dtype=int | 8 elements | 824.9 | 180.0 | 4.58× faster |
| expm1 | 1,024 elements | 9,785.0 | 2,133.5 | 4.59× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 487.0 | 106.0 | 4.59× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 385.0 | 4.60× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,500.0 | 2,500.0 | 4.60× faster |
| zeros like: dtype=float | 8 elements | 830.0 | 180.0 | 4.61× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,455.0 | 965.0 | 4.62× faster |
| 2D vector dot product | pre-existing rows | 350.9 | 76.0 | 4.62× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,310.0 | 500.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,760.0 | 380.0 | 4.63× faster |
| linspace: endpoint=False | 512 samples | 3,045.0 | 650.0 | 4.68× faster |
| interp.unordered | 3 elements | 604.5 | 128.0 | 4.72× faster |
| repeat | 3 elements | 699.5 | 148.0 | 4.73× faster |
| 3D vector dot product | pre-existing rows | 348.0 | 73.6 | 4.73× faster |
| argwhere | 1,024 elements | 3,454.6 | 730.3 | 4.73× faster |
| zeros like: dtype=bool | 512 elements | 900.0 | 190.0 | 4.74× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,600.0 | 970.0 | 4.74× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,450.0 | 4.78× faster |
| interp | 3 elements | 594.5 | 124.0 | 4.79× faster |
| zeros like: dtype=int | 512 elements | 1,010.0 | 210.0 | 4.81× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,570.0 | 325.0 | 4.83× faster |
| dot | 3 elements | 354.2 | 72.9 | 4.86× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,980.0 | 1,020.0 | 4.88× faster |
| inner | 3 elements | 475.0 | 97.0 | 4.90× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,080.0 | 220.0 | 4.91× faster |
| array | 1,024 elements | 19,089.0 | 3,870.3 | 4.93× faster |
| 2D vector cross product | pre-existing rows | 354.5 | 71.7 | 4.94× faster |
| Array method: mean | 1,024 elements | 1,661.0 | 335.5 | 4.95× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,045.0 | 210.0 | 4.98× faster |
| determinant | 32 × 32 | 6,316.2 | 1,266.4 | 4.99× faster |
| mean method: out | 512 × 4 × 3, float64 | 29,120.0 | 5,830.0 | 4.99× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,580.0 | 5,520.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,800.0 | 5.01× faster |
| rad2deg | 1,024 elements | 1,245.6 | 247.6 | 5.03× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,740.0 | 5,260.0 | 5.08× faster |
| cross | 1,024 × 3 | 16,380.0 | 3,219.9 | 5.09× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,070.0 | 210.0 | 5.10× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,965.0 | 970.0 | 5.12× faster |
| isposinf | 1,024 elements | 2,043.5 | 399.0 | 5.12× faster |
| mean function: out | 512 × 4 × 3, float64 | 30,209.9 | 5,850.0 | 5.16× faster |
| ravel multi index | 1,024 elements | 4,064.0 | 784.5 | 5.18× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,990.0 | 5,014.9 | 5.18× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 30,260.0 | 5,795.0 | 5.22× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 380.0 | 5.26× faster |
| degrees | 1,024 elements | 1,247.1 | 236.9 | 5.26× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 200.0 | 5.30× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,235.0 | 5,270.0 | 5.36× faster |
| sum method: out | 512 × 4 × 3, float64 | 29,089.9 | 5,410.0 | 5.38× faster |
| Output reuse: isneginf | 8 × 3, float64 | 920.0 | 170.0 | 5.41× faster |
| linalg.det | 32 × 32 | 6,631.0 | 1,218.8 | 5.44× faster |
| flatnonzero | 3 elements | 1,313.5 | 241.0 | 5.45× faster |
| Output reuse: amin | 512 × 3, float64 | 8,940.0 | 1,630.0 | 5.48× faster |
| Output reuse: vecdot | 512 × 3, float64 | 10,040.0 | 1,825.0 | 5.50× faster |
| squared length | 3 elements | 383.2 | 69.4 | 5.52× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,160.0 | 570.0 | 5.54× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,440.0 | 620.0 | 5.55× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,870.0 | 335.0 | 5.58× faster |
| 3D vector squared length | pre-existing rows | 389.6 | 69.7 | 5.59× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,435.0 | 1,330.0 | 5.59× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,820.0 | 500.0 | 5.64× faster |
| Array protocol: contains | 1,024 int64 elements | 1,169.9 | 205.8 | 5.68× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,860.0 | 500.0 | 5.72× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,890.0 | 330.0 | 5.73× faster |
| Output reuse: sum | 8 × 3, float64 | 1,405.0 | 245.0 | 5.73× faster |
| nansum | 1,024 elements, finite/NaN | 4,679.0 | 804.5 | 5.82× faster |
| Output reuse: prod | 8 × 3, float64 | 1,340.0 | 230.0 | 5.83× faster |
| Arguments: unique options | 512 elements | 17,560.0 | 2,990.0 | 5.87× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,355.0 | 230.0 | 5.89× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,120.0 | 190.0 | 5.89× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,775.0 | 3,015.0 | 5.90× faster |
| diagflat | 32 elements | 2,813.5 | 476.5 | 5.90× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,720.0 | 460.0 | 5.91× faster |
| around | 3 elements | 750.0 | 126.0 | 5.95× faster |
| Output reuse: amax | 8 × 3, float64 | 1,460.0 | 245.0 | 5.96× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,075.0 | 1,690.0 | 5.96× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,885.0 | 1,820.0 | 5.98× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,049.9 | 1,670.0 | 6.02× faster |
| 2D vector squared length | pre-existing rows | 419.5 | 69.2 | 6.06× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,159.9 | 2,330.0 | 6.08× faster |
| hstack | 3 elements | 898.3 | 147.7 | 6.08× faster |
| isclose | 1,024 elements | 11,422.0 | 1,860.0 | 6.14× faster |
| Output reuse: amin | 8 × 3, float64 | 1,475.0 | 240.0 | 6.15× faster |
| ones | 3 elements | 551.1 | 88.2 | 6.25× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,130.0 | 180.0 | 6.28× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,770.0 | 280.0 | 6.32× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,330.0 | 209.9 | 6.34× faster |
| argmax | 3 elements | 821.0 | 129.5 | 6.34× faster |
| random.uniform | 3 elements | 1,206.0 | 188.0 | 6.41× faster |
| ones like | 3 elements | 812.5 | 125.5 | 6.47× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,490.0 | 840.0 | 6.54× faster |
| argmin | 3 elements | 840.0 | 128.5 | 6.54× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,030.0 | 310.0 | 6.55× faster |
| outer | 3 elements | 1,165.0 | 176.5 | 6.60× faster |
| linspace | 1,024 elements | 3,175.6 | 478.6 | 6.64× faster |
| zeros like | 1,024 elements | 927.6 | 139.8 | 6.64× faster |
| Output reuse: all | 8 × 3, float64 | 1,400.0 | 210.0 | 6.67× faster |
| searchsorted | 3 elements | 679.5 | 101.5 | 6.69× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,340.0 | 200.0 | 6.70× faster |
| Output reuse: any | 8 × 3, float64 | 1,410.0 | 210.0 | 6.71× faster |
| unique: return index | 8 elements | 2,904.9 | 430.0 | 6.76× faster |
| sum | 1,024 elements | 1,151.8 | 170.1 | 6.77× faster |
| argsort | 3 elements, non-monotonic | 960.0 | 139.0 | 6.91× faster |
| Array method: mean | 3 elements | 1,911.0 | 276.5 | 6.91× faster |
| tile | 1,024 elements | 2,375.5 | 343.0 | 6.93× faster |
| linspace: dtype=int64 | 8 samples | 3,525.0 | 500.0 | 7.05× faster |
| fabs | 1,024 elements | 2,252.0 | 319.0 | 7.06× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,360.0 | 190.0 | 7.16× faster |
| allclose | 1,024 elements | 12,422.0 | 1,734.0 | 7.16× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| round | 3 elements | 661.8 | 91.3 | 7.25× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,250.0 | 1,000.0 | 7.25× faster |
| linspace: dtype=float64 | 8 samples | 3,070.0 | 420.0 | 7.31× faster |
| isneginf | 3 elements | 906.5 | 124.0 | 7.31× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,995.0 | 1,760.0 | 7.38× faster |
| linspace: dtype=bool | 8 samples | 3,285.0 | 440.0 | 7.47× faster |
| cumsum | 3 elements | 1,068.5 | 143.0 | 7.47× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| zeros like | 3 elements | 676.9 | 89.4 | 7.57× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,600.0 | 1,000.0 | 7.60× faster |
| interp.unordered | 1,024 elements | 44,906.0 | 5,863.5 | 7.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 900.0 | 7.67× faster |
| linspace: retstep=True | 8 samples | 2,840.0 | 370.0 | 7.68× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,235.0 | 420.0 | 7.70× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,870.0 | 240.0 | 7.79× faster |
| ptp | 3 elements | 1,471.0 | 187.5 | 7.85× faster |
| any | 3 elements | 1,363.5 | 172.5 | 7.90× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,150.0 | 900.0 | 7.94× faster |
| linspace: endpoint=False | 8 samples | 2,630.0 | 330.0 | 7.97× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 900.0 | 8.00× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,200.0 | 150.0 | 8.00× faster |
| Arguments: interp period | 8 elements | 6,045.0 | 755.0 | 8.01× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,460.0 | 180.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,500.0 | 800.0 | 8.12× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,885.0 | 230.0 | 8.20× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,000.0 | 850.0 | 8.24× faster |
| prod | 3 elements | 1,083.5 | 130.5 | 8.30× faster |
| diagflat | 3 elements | 3,063.5 | 365.0 | 8.39× faster |
| 3D vector squared distance | pre-existing rows | 620.6 | 73.3 | 8.47× faster |
| indices | 2 × 2 | 1,854.5 | 219.0 | 8.47× faster |
| squared distance | 3 elements | 650.3 | 76.7 | 8.48× faster |
| sum | 3 elements | 952.2 | 112.3 | 8.48× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,850.0 | 800.0 | 8.56× faster |
| amax | 3 elements | 916.2 | 106.7 | 8.59× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.0 | 220.0 | 8.68× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,950.0 | 800.0 | 8.69× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,930.0 | 220.0 | 8.77× faster |
| isposinf | 3 elements | 1,106.0 | 126.0 | 8.78× faster |
| mean | 1,024 elements | 2,037.5 | 232.0 | 8.78× faster |
| amin | 3 elements | 919.8 | 104.4 | 8.81× faster |
| cumprod | 3 elements | 962.8 | 108.9 | 8.84× faster |
| 2D vector squared distance | pre-existing rows | 648.8 | 73.1 | 8.88× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,200.0 | 800.0 | 9.00× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,430.0 | 269.9 | 9.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,349.5 | 700.0 | 9.07× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,730.0 | 190.0 | 9.11× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,465.0 | 270.0 | 9.13× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| clip | 3 elements | 1,312.6 | 143.4 | 9.15× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,500.0 | 700.0 | 9.29× faster |
| 3D vector distance | pre-existing rows | 1,029.9 | 108.8 | 9.47× faster |
| linalg.norm | 3 elements | 753.7 | 79.3 | 9.50× faster |
| roll | 1,024 elements | 5,076.5 | 532.5 | 9.53× faster |
| 2D vector length (norm) | pre-existing rows | 754.4 | 79.1 | 9.54× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,700.0 | 700.0 | 9.57× faster |
| 3D vector length (norm) | pre-existing rows | 801.1 | 83.1 | 9.64× faster |
| Output reuse: any | 512 × 3, float64 | 5,280.0 | 540.0 | 9.78× faster |
| distance | 3 elements | 1,056.2 | 107.5 | 9.83× faster |
| interp.periodic | 3 elements | 6,942.0 | 705.0 | 9.85× faster |
| 2D vector distance | pre-existing rows | 1,029.7 | 102.9 | 10.01× faster |
| Output reuse: mean | 8 × 3, float64 | 2,455.0 | 240.0 | 10.23× faster |
| all | 3 elements | 1,200.4 | 114.4 | 10.49× faster |
| nansum | 3 elements, finite/NaN | 2,458.0 | 230.5 | 10.66× faster |
| Output reuse: all | 512 × 3, float64 | 5,345.0 | 500.0 | 10.69× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,450.0 | 600.0 | 10.75× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,935.0 | 820.0 | 10.90× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 600.0 | 11.00× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,600.0 | 600.0 | 11.00× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,105.0 | 190.0 | 11.08× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,099.5 | 600.0 | 11.83× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,100.0 | 600.0 | 11.83× faster |
| random.randint | 3 elements | 2,829.5 | 234.5 | 12.07× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,915.0 | 240.0 | 12.15× faster |
| unique: axis=0, return counts | 512 × 2 | 145,429.7 | 11,470.0 | 12.68× faster |
| 2D vector normalization | pre-existing rows | 1,171.1 | 91.4 | 12.81× faster |
| linalg.det | 3 × 3 | 1,499.6 | 115.8 | 12.95× faster |
| determinant | 3 × 3 | 1,579.2 | 121.6 | 12.99× faster |
| normalize | 3 elements | 1,218.0 | 91.3 | 13.34× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 158,864.7 | 11,840.0 | 13.42× faster |
| 3D vector normalization | pre-existing rows | 1,244.4 | 92.7 | 13.42× faster |
| unique: axis=0, return index | 512 × 2 | 150,414.7 | 11,109.9 | 13.54× faster |
| Output reuse: std | 8 × 3, float64 | 5,860.0 | 430.0 | 13.63× faster |
| linspace | 3 elements | 2,513.0 | 181.3 | 13.86× faster |
| Output reuse: var | 8 × 3, float64 | 5,550.0 | 400.0 | 13.88× faster |
| mean | 3 elements | 2,273.5 | 162.0 | 14.03× faster |
| tile | 3 elements | 2,059.0 | 146.5 | 14.05× faster |
| unique: return counts | 8 elements | 5,380.0 | 380.0 | 14.16× faster |
| argwhere | 3 elements | 1,607.4 | 108.0 | 14.88× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,334.9 | 560.0 | 14.88× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,700.0 | 360.0 | 15.83× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,039.9 | 380.0 | 15.89× faster |
| Arguments: unique options | 8 elements | 9,260.0 | 580.0 | 15.97× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,310.0 | 580.0 | 16.05× faster |
| Arguments: unique equal nan | 8 elements | 5,955.0 | 370.0 | 16.09× faster |
| Array protocol: contains | 3 int64 elements | 1,070.7 | 65.2 | 16.42× faster |
| Arguments: std correction | 8 × 3, float64 | 6,020.0 | 360.0 | 16.72× faster |
| Arguments: var correction | 8 × 3, float64 | 5,720.0 | 340.0 | 16.82× faster |
| nanmin | 3 elements, finite/NaN | 1,900.5 | 112.5 | 16.89× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,010.0 | 340.0 | 17.68× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,705.0 | 320.0 | 17.83× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 210,044.9 | 11,535.0 | 18.21× faster |
| nanmax | 3 elements, finite/NaN | 2,116.0 | 116.0 | 18.24× faster |
| std | 3 elements | 5,529.5 | 224.5 | 24.63× faster |
| unique | 3 elements | 5,000.0 | 194.9 | 25.65× faster |
| roll | 3 elements | 8,686.0 | 338.5 | 25.66× faster |
| isclose | 3 elements | 9,153.5 | 352.0 | 26.00× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 21,105.0 | 640.0 | 32.98× faster |
| unique: axis=0, return index | 8 × 2 | 16,990.0 | 490.0 | 34.67× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,455.0 | 650.0 | 36.08× faster |
| unique: axis=0, return counts | 8 × 2 | 19,295.0 | 500.0 | 38.59× faster |
| allclose | 3 elements | 10,626.5 | 157.5 | 67.47× faster |
| 3D vector cross product | pre-existing rows | 11,425.0 | 95.2 | 120.01× faster |
| cross | 3 elements | 11,183.0 | 90.8 | 123.16× faster |
| Array protocol: repr | 3 int64 elements | 13,032.0 | 103.2 | 126.28× faster |
| coplanar | 4 points | 14,428.0 | 51.5 | 280.16× faster |
| coplanar | 1,024 points | 724,473.8 | 1,030.0 | 703.37× faster |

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
