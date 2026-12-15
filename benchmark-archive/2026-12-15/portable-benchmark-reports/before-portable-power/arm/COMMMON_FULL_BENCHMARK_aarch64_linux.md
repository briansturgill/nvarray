# nvarray common-path full benchmark (aarch64, linux)

**2026-12-15 11:43 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1973/1997**
Median nvarray vs NumPy: **2.12× faster** · Average nvarray vs NumPy: **3.62× faster**

This build selects portable kernels and leaves compiler auto-vectorization enabled.

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array method: max **NumPy wins** | 1,024 elements | 474.5 | 895.2 | 1.89× slower |
| fmin.different **NumPy wins** | 1,024 elements | 427.5 | 802.5 | 1.88× slower |
| Array method: min **NumPy wins** | 1,024 elements | 463.3 | 845.9 | 1.83× slower |
| fmin **NumPy wins** | 1,024 elements | 457.0 | 834.0 | 1.82× slower |
| fmax **NumPy wins** | 1,024 elements | 460.0 | 838.0 | 1.82× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, contiguous | 1,204.5 | 2,040.0 | 1.69× slower |
| maximum **NumPy wins** | 1,024 elements | 436.4 | 647.1 | 1.48× slower |
| minimum **NumPy wins** | 1,024 elements | 443.5 | 643.8 | 1.45× slower |
| 2D sqrt finite-domain **NumPy wins** | 48 × 64, float64, reversed | 1,434.6 | 2,059.5 | 1.44× slower |
| true divide **NumPy wins** | 1,024 elements | 455.9 | 649.4 | 1.42× slower |
| divide **NumPy wins** | 1,024 elements | 455.5 | 648.0 | 1.42× slower |
| Output reuse: sqrt **NumPy wins** | 512 × 3, float64 | 800.0 | 1,090.0 | 1.36× slower |
| Output reuse: fmin **NumPy wins** | 512 × 3, float64 | 840.0 | 1,080.0 | 1.29× slower |
| ptp **NumPy wins** | 1,024 elements | 1,845.5 | 2,286.0 | 1.24× slower |
| sqrt **NumPy wins** | 1,024 elements | 579.3 | 703.9 | 1.22× slower |
| Arguments: fmin zero out **NumPy wins** | 512 × 3, float64 | 900.0 | 1,080.0 | 1.20× slower |
| Arguments: fmax zero out **NumPy wins** | 512 × 3, float64 | 900.0 | 1,035.0 | 1.15× slower |
| Output reuse: fmax **NumPy wins** | 512 × 3, float64 | 910.0 | 1,020.0 | 1.12× slower |
| asarray **NumPy wins** | 1,024 elements | 67.0 | 72.5 | 1.08× slower |
| asarray **NumPy wins** | 3 elements | 66.5 | 71.5 | 1.08× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 66.5 | 68.5 | 1.03× slower |
| Array protocol: len | 3 int64 elements | 53.5 | 53.5 | same speed |
| Array protocol: len | 1,024 int64 elements | 53.4 | 53.4 | same speed |
| Array method: tolist | 3 elements | 128.2 | 127.5 | 1.01× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 960.0 | 1.01× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,450.0 | 9,300.0 | 1.02× faster |
| sqrt out | 512 elements | 500.0 | 490.0 | 1.02× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 9,150.0 | 1.03× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 8,850.0 | 1.03× faster |
| Array method: tobytes | 3 elements | 96.9 | 92.9 | 1.04× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 9,000.0 | 1.04× faster |
| Array method: tolist | 1,024 elements | 16,081.0 | 15,320.0 | 1.05× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 74,256.0 | 70,317.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,554.0 | 82,814.5 | 1.06× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,250.0 | 8,600.0 | 1.08× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,800.0 | 9,000.0 | 1.09× faster |
| sign | 1,024 elements | 691.8 | 633.1 | 1.09× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 8,400.0 | 1.10× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 72,923.5 | 66,553.0 | 1.10× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,800.0 | 8,900.0 | 1.10× faster |
| Array method: tobytes | 1,024 elements | 226.5 | 205.6 | 1.10× faster |
| Array method: tolist.rows | 3 × 3 float64 | 224.0 | 203.0 | 1.10× faster |
| Array protocol: reversed | 3 int64 elements | 269.9 | 244.4 | 1.10× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 135.0 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 2,500.0 | 1.12× faster |
| bincount | 1,024 elements | 1,261.0 | 1,116.0 | 1.13× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,284.5 | 51,576.5 | 1.13× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 440.0 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 2,500.0 | 1.14× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 800.0 | 700.0 | 1.14× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,105.0 | 11,405.0 | 1.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 10,000.0 | 8,700.0 | 1.15× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Output reuse: square | 512 × 3, float64 | 485.0 | 420.0 | 1.15× faster |
| Array method: transpose | 1,024 elements | 196.5 | 170.0 | 1.16× faster |
| logical and | 1,024 elements | 751.7 | 648.4 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 10,100.0 | 8,700.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 8,300.0 | 1.17× faster |
| Output reuse: power | 512 × 3, float64 | 11,415.0 | 9,735.0 | 1.17× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 2,300.0 | 1.17× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 2,300.0 | 1.17× faster |
| Arguments: bincount weights | 512 elements | 990.0 | 840.0 | 1.18× faster |
| interp | 1,024 elements | 3,319.0 | 2,814.0 | 1.18× faster |
| Output reuse: isfinite | 512 × 3, float64 | 460.0 | 390.0 | 1.18× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 9,900.0 | 1.18× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 135.0 | 1.19× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,200.0 | 8,600.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,400.0 | 1.19× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 5,000.0 | 4,200.0 | 1.19× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,215.0 | 1,860.0 | 1.19× faster |
| fromiter | 1,024 elements | 13,445.0 | 11,283.0 | 1.19× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 2,600.0 | 1.19× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 2,600.0 | 1.19× faster |
| Array method: transpose | 3 elements | 201.5 | 169.0 | 1.19× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 500.0 | 1.20× faster |
| Output reuse: abs | 512 × 3, float64 | 480.0 | 400.0 | 1.20× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,725.0 | 11,310.0 | 1.21× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 9,800.0 | 1.21× faster |
| amax | 1,024 elements | 1,033.0 | 850.2 | 1.22× faster |
| Array method: prod | 1,024 elements | 1,653.5 | 1,360.0 | 1.22× faster |
| zeros | 1,024 elements | 210.5 | 172.8 | 1.22× faster |
| Output reuse: minimum | 512 × 3, float64 | 890.0 | 730.0 | 1.22× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 4,100.0 | 1.22× faster |
| Output reuse: negative | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 400.0 | 1.22× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,750.0 | 11,210.0 | 1.23× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 2,200.0 | 1.23× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 2,600.0 | 1.23× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,250.0 | 7,500.0 | 1.23× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 380.0 | 1.24× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 380.0 | 1.24× faster |
| trunc | 1,024 elements | 377.5 | 305.0 | 1.24× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,100.0 | 1.24× faster |
| right shift | 1,024 elements | 549.8 | 443.7 | 1.24× faster |
| Array method: reshape | 1,024 elements | 167.2 | 134.9 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 2,500.0 | 1.24× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 2,500.0 | 1.24× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 980.0 | 790.0 | 1.24× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 150.5 | 121.0 | 1.24× faster |
| pow | 1,024 elements | 6,789.3 | 5,455.6 | 1.24× faster |
| Output reuse: maximum | 512 × 3, float64 | 910.0 | 730.0 | 1.25× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 9,700.0 | 1.25× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 8,135.0 | 6,510.0 | 1.25× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 400.0 | 1.25× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 795.0 | 1.26× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 7,900.0 | 1.27× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,699.9 | 20,220.0 | 1.27× faster |
| Array method: ravel | 3 elements | 113.6 | 89.3 | 1.27× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,715.0 | 20,210.0 | 1.27× faster |
| square | 1,024 elements | 399.5 | 313.5 | 1.27× faster |
| Array method: ravel | 1,024 elements | 113.7 | 89.2 | 1.27× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,255.0 | 21,380.0 | 1.27× faster |
| amin | 1,024 elements | 1,023.6 | 800.0 | 1.28× faster |
| Arguments: fromiter count | 512 Python integers | 7,730.0 | 6,035.0 | 1.28× faster |
| empty | 1,024 elements | 141.6 | 110.5 | 1.28× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 220.2 | 171.7 | 1.28× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,700.0 | 9,900.0 | 1.28× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| squeeze | 1 × 3 | 226.5 | 175.5 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 850.0 | 1.29× faster |
| operator.right shift | 1,024 elements | 563.1 | 434.4 | 1.30× faster |
| power | 1,024 elements | 7,289.9 | 5,619.4 | 1.30× faster |
| concatenate | 3 elements | 379.5 | 292.0 | 1.30× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| exp | 1,024 elements | 3,310.0 | 2,532.5 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,875.0 | 21,260.0 | 1.31× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 800.0 | 1.31× faster |
| add | 1,024 elements | 445.1 | 339.1 | 1.31× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,960.0 | 21,250.0 | 1.32× faster |
| nvarray | 3 elements | 135.8 | 103.1 | 1.32× faster |
| Output reuse: tan | 512 × 3, float64 | 5,830.0 | 4,410.0 | 1.32× faster |
| rint | 1,024 elements | 380.0 | 286.5 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 900.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 2,100.0 | 1.33× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 2,250.0 | 1.33× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,600.0 | 1,200.0 | 1.33× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 450.0 | 1.33× faster |
| arctan | 1,024 elements | 3,385.0 | 2,536.0 | 1.33× faster |
| random.rand | 1,024 elements | 3,938.5 | 2,950.0 | 1.34× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,475.0 | 20,440.0 | 1.34× faster |
| integer negative | 1,024 elements, int64 | 362.4 | 268.8 | 1.35× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 600.0 | 1.35× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,779.9 | 21,270.0 | 1.35× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 700.0 | 1.36× faster |
| arange | 1,024 elements | 627.2 | 461.1 | 1.36× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 8,600.0 | 1.36× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,050.0 | 1.37× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,458.0 | 1,066.3 | 1.37× faster |
| hypot | 1,024 elements | 4,282.8 | 3,119.1 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 2,000.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 2,400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| logical xor | 1,024 elements | 853.0 | 620.2 | 1.38× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 8,500.0 | 1.38× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,350.0 | 980.0 | 1.38× faster |
| unique | 1,024 elements | 8,595.3 | 6,233.8 | 1.38× faster |
| ceil | 1,024 elements | 398.0 | 288.3 | 1.38× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,250.0 | 2,350.0 | 1.38× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,400.0 | 3,900.0 | 1.38× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 720.0 | 520.0 | 1.38× faster |
| abs | 1,024 elements | 381.3 | 274.6 | 1.39× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 12,660.0 | 9,110.0 | 1.39× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,850.0 | 2,050.0 | 1.39× faster |
| floor | 1,024 elements | 385.4 | 277.1 | 1.39× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,045.0 | 750.0 | 1.39× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 710.0 | 1.39× faster |
| count nonzero | 1,024 elements | 505.5 | 362.5 | 1.39× faster |
| subtract | 1,024 elements | 452.8 | 324.5 | 1.40× faster |
| Output reuse: clip | 512 × 3, float64 | 1,830.0 | 1,310.0 | 1.40× faster |
| atleast 1d | 1,024 elements | 205.0 | 146.5 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| flip | 3 elements | 346.0 | 247.0 | 1.40× faster |
| integer operator.negative | 1,024 elements, int64 | 380.5 | 271.6 | 1.40× faster |
| isnan | 1,024 elements | 389.0 | 277.0 | 1.40× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 900.0 | 640.0 | 1.41× faster |
| multiply | 1,024 elements | 461.8 | 328.2 | 1.41× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,500.0 | 3,900.0 | 1.41× faster |
| zeros | 3 elements | 128.9 | 91.2 | 1.41× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Arguments: fromiter count | 8 Python integers | 575.0 | 405.0 | 1.42× faster |
| empty | 3 elements | 124.1 | 87.4 | 1.42× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,800.0 | 8,300.0 | 1.42× faster |
| isinf | 1,024 elements | 391.0 | 275.0 | 1.42× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 400.0 | 1.43× faster |
| copy | 3 elements | 318.5 | 223.5 | 1.43× faster |
| integer operator.greater equal | 1,024 elements, int64 | 418.2 | 293.4 | 1.43× faster |
| isfinite | 1,024 elements | 392.0 | 275.0 | 1.43× faster |
| integer floor divide | 1,024 elements, int64 | 1,246.0 | 872.7 | 1.43× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,000.0 | 2,100.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| argmax | 1,024 elements | 1,040.5 | 728.0 | 1.43× faster |
| flip | 1,024 elements | 354.0 | 247.5 | 1.43× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,929.9 | 20,220.0 | 1.43× faster |
| absolute | 1,024 elements | 377.8 | 263.0 | 1.44× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| Array method: reshape | 3 elements | 167.4 | 116.3 | 1.44× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,310.0 | 910.0 | 1.44× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 360.0 | 250.0 | 1.44× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,550.0 | 8,000.0 | 1.44× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 800.0 | 550.0 | 1.45× faster |
| concatenate | 1,024 elements | 694.0 | 477.0 | 1.45× faster |
| negative | 1,024 elements | 389.0 | 266.9 | 1.46× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,961.0 | 2,028.5 | 1.46× faster |
| mod | 3 elements | 257.9 | 176.4 | 1.46× faster |
| atleast 1d | 3 elements | 205.5 | 140.5 | 1.46× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,070.0 | 730.0 | 1.47× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 225.0 | 1.47× faster |
| log | 1,024 elements | 3,835.5 | 2,611.0 | 1.47× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 1,700.0 | 1.47× faster |
| Arguments: take clip | 512 × 3, float64 | 1,890.0 | 1,285.0 | 1.47× faster |
| equal | 1,024 elements | 404.8 | 274.9 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 950.0 | 1.47× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 380.0 | 1.47× faster |
| nvarray | 1,024 elements | 213.0 | 144.3 | 1.48× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,100.0 | 2,100.0 | 1.48× faster |
| operator.floordiv | 1,024 elements | 1,216.8 | 823.9 | 1.48× faster |
| where(condition): 1d | 8 elements | 325.0 | 220.0 | 1.48× faster |
| around.decimals | 1,024 elements | 2,185.5 | 1,478.5 | 1.48× faster |
| integer less | 1,024 elements, int64 | 414.3 | 279.9 | 1.48× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 12,150.0 | 8,200.0 | 1.48× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,985.0 | 3,360.0 | 1.48× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 6,400.0 | 1.48× faster |
| log2 | 1,024 elements | 3,824.5 | 2,575.5 | 1.48× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,845.0 | 5,280.0 | 1.49× faster |
| degrees | 3 elements | 216.3 | 145.5 | 1.49× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 6,500.0 | 1.49× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,800.0 | 7,900.0 | 1.49× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,685.0 | 2,465.0 | 1.49× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,370.0 | 1,585.0 | 1.50× faster |
| Output reuse: cos | 512 × 3, float64 | 5,635.0 | 3,760.0 | 1.50× faster |
| arctan2 | 1,024 elements | 8,407.4 | 5,609.3 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 7,800.0 | 1.50× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 260.0 | 1.50× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 780.0 | 520.0 | 1.50× faster |
| random.seed | seed value | 1,427.0 | 951.0 | 1.50× faster |
| operator.divmod | 1,024 elements | 1,923.6 | 1,279.8 | 1.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 7,500.0 | 1.51× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 7,300.0 | 1.51× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 800.0 | 530.0 | 1.51× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 7,350.0 | 1.51× faster |
| Array method: astype | 1,024 elements | 455.8 | 301.6 | 1.51× faster |
| array | 3 elements | 219.9 | 145.5 | 1.51× faster |
| var | 1,024 elements | 5,611.5 | 3,712.5 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,825.0 | 3,850.0 | 1.51× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,200.0 | 7,400.0 | 1.51× faster |
| integer mod | 1,024 elements, int64 | 1,739.4 | 1,148.0 | 1.52× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,450.0 | 1.52× faster |
| logical not | 1,024 elements | 703.8 | 463.5 | 1.52× faster |
| float64 | scalar 3 | 123.0 | 81.0 | 1.52× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 7,300.0 | 1.52× faster |
| indices | 32 × 32 | 2,320.5 | 1,526.0 | 1.52× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,649.0 | 1,083.5 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 210.0 | 1.52× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 820.0 | 1.52× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,500.0 | 3,600.0 | 1.53× faster |
| radians | 3 elements | 213.9 | 140.0 | 1.53× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 7,850.0 | 1.53× faster |
| var | 3 elements | 4,861.0 | 3,179.0 | 1.53× faster |
| less equal | 1,024 elements | 401.8 | 262.7 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,350.0 | 1.53× faster |
| array split | 1,024 elements | 4,392.0 | 2,866.5 | 1.53× faster |
| bitwise or | 1,024 elements | 464.4 | 302.8 | 1.53× faster |
| float64 | scalar 1,024 | 123.5 | 80.5 | 1.53× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,150.0 | 1.53× faster |
| bincount | 3 elements | 241.0 | 157.0 | 1.54× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| Array method: copy | 1,024 elements | 319.2 | 207.7 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,735.8 | 1,129.2 | 1.54× faster |
| deg2rad | 3 elements | 215.1 | 139.9 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| integer greater equal | 1,024 elements, int64 | 423.4 | 275.2 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 416.1 | 270.1 | 1.54× faster |
| prod | 1,024 elements | 2,185.0 | 1,417.5 | 1.54× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 7,200.0 | 1.54× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,250.0 | 810.0 | 1.54× faster |
| Array method: flatten | 1,024 elements | 322.4 | 208.8 | 1.54× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,300.0 | 7,300.0 | 1.55× faster |
| integer greater | 1,024 elements, int64 | 406.8 | 262.5 | 1.55× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,100.0 | 2,000.0 | 1.55× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 2,000.0 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| less | 1,024 elements | 409.0 | 263.1 | 1.55× faster |
| integer operator.less equal | 1,024 elements, int64 | 428.0 | 275.2 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 7,700.0 | 1.56× faster |
| frombuffer.writable | 3 elements | 184.0 | 118.0 | 1.56× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,500.0 | 1.56× faster |
| integer equal | 1,024 elements, int64 | 407.6 | 261.2 | 1.56× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,800.0 | 8,200.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| greater equal | 1,024 elements | 409.6 | 261.6 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| integer divmod | 1,024 elements, int64 | 1,986.9 | 1,268.1 | 1.57× faster |
| Output reuse: right shift | 512 × 3, int64 | 815.0 | 520.0 | 1.57× faster |
| divmod | 1,024 elements | 5,653.0 | 3,605.8 | 1.57× faster |
| left shift | 1,024 elements | 501.6 | 319.3 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| rad2deg | 3 elements | 216.6 | 137.8 | 1.57× faster |
| pow | 3 elements | 270.2 | 171.9 | 1.57× faster |
| Output reuse: signbit | 512 × 3, float64 | 425.0 | 270.0 | 1.57× faster |
| frombuffer.writable | 1,024 elements | 185.0 | 117.5 | 1.57× faster |
| subtract | 3 elements | 255.7 | 162.4 | 1.57× faster |
| tan | 1,024 elements | 4,402.2 | 2,795.7 | 1.57× faster |
| integer operator.equal | 1,024 elements, int64 | 414.0 | 262.9 | 1.57× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,150.0 | 2,000.0 | 1.58× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,150.0 | 2,000.0 | 1.58× faster |
| column stack | 1,024 elements | 1,658.0 | 1,052.0 | 1.58× faster |
| Output reuse: log | 512 × 3, float64 | 5,630.0 | 3,570.0 | 1.58× faster |
| integer operator.greater | 1,024 elements, int64 | 423.9 | 268.7 | 1.58× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,900.0 | 1.58× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 500.0 | 1.58× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,280.0 | 3,340.0 | 1.58× faster |
| Output reuse: add | 512 × 3, float64 | 680.0 | 430.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 6,250.0 | 1.58× faster |
| floor divide | 1,024 elements | 4,996.3 | 3,151.6 | 1.59× faster |
| take | 1,024 elements | 1,318.5 | 831.0 | 1.59× faster |
| Arguments: empty like shape | 512 × 3, float64 | 365.0 | 230.0 | 1.59× faster |
| Array method: flatten | 3 elements | 175.7 | 110.7 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,400.0 | 7,800.0 | 1.59× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,500.0 | 6,600.0 | 1.59× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 490.0 | 1.59× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 6,100.0 | 3,830.0 | 1.59× faster |
| integer abs | 1,024 elements, int64 | 433.2 | 271.9 | 1.59× faster |
| round.decimals | 1,024 elements | 2,322.0 | 1,456.5 | 1.59× faster |
| Output reuse: exp | 512 × 3, float64 | 5,230.0 | 3,280.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,800.0 | 7,400.0 | 1.59× faster |
| iterable | 3 elements | 112.5 | 70.5 | 1.60× faster |
| bitwise xor | 1,024 elements | 465.7 | 291.2 | 1.60× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,600.0 | 1,000.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 443.5 | 276.7 | 1.60× faster |
| fromiter | 3 elements | 427.5 | 266.5 | 1.60× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,850.0 | 2,400.0 | 1.60× faster |
| invert | 1,024 elements | 442.5 | 275.6 | 1.61× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,150.0 | 6,300.0 | 1.61× faster |
| iterable | 1,024 elements | 112.0 | 69.5 | 1.61× faster |
| vecdot | 1,024 elements | 837.5 | 519.5 | 1.61× faster |
| bitwise not | 1,024 elements | 450.4 | 279.3 | 1.61× faster |
| power | 3 elements | 270.4 | 167.1 | 1.62× faster |
| integer operator.add | 1,024 elements, int64 | 478.8 | 295.8 | 1.62× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 8,400.0 | 1.62× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 210.0 | 1.62× faster |
| Output reuse: subtract | 512 × 3, float64 | 680.0 | 420.0 | 1.62× faster |
| greater | 1,024 elements | 424.1 | 261.9 | 1.62× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,700.0 | 2,900.0 | 1.62× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 3,180.0 | 1,960.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| integer operator.not equal | 1,024 elements, int64 | 460.6 | 283.4 | 1.63× faster |
| integer subtract | 1,024 elements, int64 | 474.5 | 291.7 | 1.63× faster |
| random.uniform | 1,024 elements | 4,845.5 | 2,972.5 | 1.63× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,250.0 | 6,900.0 | 1.63× faster |
| Output reuse: multiply | 512 × 3, float64 | 685.0 | 420.0 | 1.63× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 1,900.0 | 1.63× faster |
| arcsin | 1,024 elements | 4,096.0 | 2,510.0 | 1.63× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 6,800.0 | 1.63× faster |
| bitwise and | 1,024 elements | 470.3 | 287.6 | 1.64× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.7 | 161.8 | 1.64× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 550.0 | 1.64× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 660.0 | 1.64× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,230.0 | 750.0 | 1.64× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 8,100.0 | 1.64× faster |
| Array protocol: unpickle | 3 int64 elements | 2,675.5 | 1,629.3 | 1.64× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,755.0 | 10,200.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,450.0 | 2,100.0 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| mod | 1,024 elements | 5,152.0 | 3,135.0 | 1.64× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 5,100.0 | 3,100.0 | 1.65× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.9 | 160.4 | 1.65× faster |
| Array method: copy | 3 elements | 180.5 | 109.7 | 1.65× faster |
| sin out | 512 elements | 2,370.0 | 1,440.0 | 1.65× faster |
| Output reuse: log | 8 × 3, float64 | 395.0 | 240.0 | 1.65× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,750.0 | 6,500.0 | 1.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 2,900.0 | 1.66× faster |
| 3D vector addition | pre-existing rows | 265.4 | 160.3 | 1.66× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,200.0 | 1.66× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,750.0 | 4,070.0 | 1.66× faster |
| multiply | 3 elements | 269.7 | 162.6 | 1.66× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,610.0 | 970.0 | 1.66× faster |
| copysign | 3 elements | 256.5 | 154.5 | 1.66× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 508.8 | 305.3 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 4,000.0 | 2,400.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,500.0 | 1.67× faster |
| operator.left shift | 1,024 elements | 528.0 | 316.8 | 1.67× faster |
| integer absolute | 1,024 elements, int64 | 437.9 | 262.1 | 1.67× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 5,100.0 | 3,050.0 | 1.67× faster |
| add | 3 elements | 256.6 | 153.4 | 1.67× faster |
| trunc | 3 elements | 238.5 | 142.5 | 1.67× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| where(condition): 2d | 8 × 2 | 520.0 | 310.0 | 1.68× faster |
| fabs | 3 elements | 250.0 | 149.0 | 1.68× faster |
| integer not equal | 1,024 elements, int64 | 461.8 | 274.9 | 1.68× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,200.0 | 1.68× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,885.0 | 4,680.0 | 1.68× faster |
| integer add | 1,024 elements, int64 | 498.4 | 295.7 | 1.69× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,750.0 | 4,000.0 | 1.69× faster |
| Output reuse: sin | 512 × 3, float64 | 6,480.0 | 3,840.0 | 1.69× faster |
| remainder | 3 elements | 274.6 | 162.4 | 1.69× faster |
| sin | 1,024 elements | 3,951.2 | 2,335.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| bitwise invert | 1,024 elements | 449.7 | 265.6 | 1.69× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,050.0 | 1,800.0 | 1.69× faster |
| Array method: all | 1,024 elements | 828.3 | 488.5 | 1.70× faster |
| Output reuse: log2 | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,744.0 | 11,043.0 | 1.70× faster |
| integer minimum | 1,024 elements, int64 | 434.0 | 255.4 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| not equal | 1,024 elements | 443.1 | 260.4 | 1.70× faster |
| fmin | 3 elements | 265.5 | 156.0 | 1.70× faster |
| atleast 2d | 3 elements | 376.5 | 221.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,700.0 | 1.71× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,750.0 | 6,300.0 | 1.71× faster |
| atleast 2d | 1,024 elements | 382.5 | 224.0 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| square | 3 elements | 249.5 | 146.0 | 1.71× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,950.0 | 3,480.0 | 1.71× faster |
| 3D vector subtraction | pre-existing rows | 273.4 | 159.7 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 700.0 | 1.71× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 7,100.0 | 1.72× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 430.0 | 1.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,000.0 | 1.72× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,930.0 | 1,120.0 | 1.72× faster |
| remainder | 1,024 elements | 5,131.5 | 2,971.2 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 2,200.0 | 1.73× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,150.0 | 2,400.0 | 1.73× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,850.0 | 1.73× faster |
| integer operator.invert | 1,024 elements, int64 | 458.2 | 263.8 | 1.74× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 230.0 | 1.74× faster |
| Output reuse: arcsin | 8 × 3, float64 | 400.0 | 230.0 | 1.74× faster |
| operator.xor | 1,024 elements | 499.9 | 287.4 | 1.74× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,550.0 | 1.74× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 410.0 | 235.0 | 1.74× faster |
| integer operator.subtract | 1,024 elements, int64 | 490.8 | 281.1 | 1.75× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,750.0 | 1,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,200.0 | 1.75× faster |
| Output reuse: trunc | 8 × 3, float64 | 315.0 | 180.0 | 1.75× faster |
| 2D vector subtraction | pre-existing rows | 280.5 | 159.9 | 1.75× faster |
| integer operator.multiply | 1,024 elements, int64 | 636.8 | 363.0 | 1.75× faster |
| divide | 3 elements | 236.7 | 134.8 | 1.76× faster |
| 2D vector addition | pre-existing rows | 267.2 | 152.1 | 1.76× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 580.0 | 330.0 | 1.76× faster |
| logical or | 1,024 elements | 748.8 | 426.0 | 1.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 9,100.0 | 1.76× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 510.0 | 290.0 | 1.76× faster |
| log1p | 1,024 elements | 5,232.0 | 2,971.0 | 1.76× faster |
| fmax | 3 elements | 274.0 | 155.5 | 1.76× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,650.0 | 1,500.0 | 1.77× faster |
| integer maximum | 1,024 elements, int64 | 430.4 | 243.5 | 1.77× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 507.1 | 286.7 | 1.77× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,150.0 | 650.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| diagonal | 32 × 32 | 500.5 | 282.5 | 1.77× faster |
| integer multiply | 1,024 elements, int64 | 632.3 | 356.6 | 1.77× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 230.0 | 1.78× faster |
| diagonal | 1 × 3 | 506.0 | 283.5 | 1.78× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,524.2 | 2,534.1 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,250.0 | 700.0 | 1.79× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: remainder | 512 × 3, float64 | 8,000.0 | 4,469.9 | 1.79× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 555.0 | 310.0 | 1.79× faster |
| integer operator.absolute | 1,024 elements, int64 | 469.5 | 262.0 | 1.79× faster |
| Arguments: take wrap | 8 × 3, float64 | 825.0 | 460.0 | 1.79× faster |
| empty like | 3 elements | 203.0 | 113.0 | 1.80× faster |
| floor divide | 3 elements | 267.4 | 148.8 | 1.80× faster |
| cos | 1,024 elements | 4,189.4 | 2,329.7 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| logical xor | 3 elements | 243.1 | 134.2 | 1.81× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 3,800.0 | 1.82× faster |
| argmin | 1,024 elements | 1,055.0 | 581.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 220.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: greater equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 910.0 | 500.0 | 1.82× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| expm1 | 3 elements | 252.5 | 138.5 | 1.82× faster |
| sqrt out | 8 elements | 310.0 | 170.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| exp | 3 elements | 254.5 | 139.5 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 4,200.0 | 2,300.0 | 1.83× faster |
| true divide | 3 elements | 238.2 | 130.2 | 1.83× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,300.0 | 2,350.0 | 1.83× faster |
| logical or | 3 elements | 248.0 | 135.3 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.0 | 5,700.0 | 1.83× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| sin out | 8 elements | 330.0 | 180.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 240.0 | 1.83× faster |
| Output reuse: sign | 8 × 3, float64 | 330.0 | 180.0 | 1.83× faster |
| ndim | 3 elements | 161.0 | 87.5 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| log2 | 3 elements | 253.5 | 137.5 | 1.84× faster |
| ndim | 1,024 elements | 159.5 | 86.5 | 1.84× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 13,100.0 | 7,100.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 650.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 565.7 | 306.3 | 1.85× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,780.0 | 3,670.0 | 1.85× faster |
| Output reuse: less equal | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| Output reuse: greater | 512 × 3, float64 | 610.0 | 330.0 | 1.85× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,684.0 | 10,643.0 | 1.85× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 2,000.0 | 1.85× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 335.0 | 1.85× faster |
| log | 3 elements | 254.5 | 137.5 | 1.85× faster |
| split | 1,024 elements | 5,212.0 | 2,815.5 | 1.85× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,300.0 | 3,400.0 | 1.85× faster |
| Output reuse: sqrt | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| Output reuse: less | 512 × 3, float64 | 630.0 | 340.0 | 1.85× faster |
| signbit | 1,024 elements | 366.5 | 197.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 28,230.0 | 15,200.0 | 1.86× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,450.0 | 6,700.0 | 1.86× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,390.0 | 4,510.0 | 1.86× faster |
| arctan | 3 elements | 241.0 | 129.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 220.0 | 1.86× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 6,050.0 | 1.87× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,300.0 | 2,300.0 | 1.87× faster |
| integer divide | 1,024 elements, int64 | 1,268.6 | 677.2 | 1.87× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,750.0 | 6,800.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,500.0 | 5,600.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,250.0 | 2,800.0 | 1.88× faster |
| Arguments: tobytes order | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 160.0 | 1.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 6,500.0 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| log1p | 3 elements | 256.5 | 136.5 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,900.0 | 5,800.0 | 1.88× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,600.0 | 6,700.0 | 1.88× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,950.0 | 2,100.0 | 1.88× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: isnan | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| log10 | 3 elements | 257.0 | 136.5 | 1.88× faster |
| Array method: astype | 3 elements | 221.1 | 117.2 | 1.89× faster |
| copy | 1,024 elements | 444.0 | 235.0 | 1.89× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 6,400.0 | 1.89× faster |
| operator.divmod | 3 elements | 582.4 | 307.9 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,825.0 | 4,130.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,800.0 | 5,700.0 | 1.89× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 680.0 | 1.90× faster |
| arcsin | 3 elements | 243.0 | 128.0 | 1.90× faster |
| ceil | 3 elements | 217.6 | 114.6 | 1.90× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,800.0 | 2,000.0 | 1.90× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,850.0 | 1,500.0 | 1.90× faster |
| rint | 3 elements | 237.0 | 124.5 | 1.90× faster |
| unique: return counts | 512 elements | 7,635.0 | 4,010.0 | 1.90× faster |
| bitwise or | 3 elements | 244.3 | 128.2 | 1.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 3,300.0 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| in-place left shift | 1,024 elements | 1,050.0 | 550.0 | 1.91× faster |
| not equal | 3 elements | 248.1 | 129.7 | 1.91× faster |
| frombuffer | 3 elements | 221.0 | 115.5 | 1.91× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| frombuffer | 1,024 elements | 221.5 | 115.5 | 1.92× faster |
| where(condition): 1d | 512 elements | 1,190.0 | 620.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,250.0 | 1.92× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 260.0 | 1.92× faster |
| squeeze | 1 × 16 × 64 | 232.0 | 120.5 | 1.93× faster |
| integer power | 1,024 elements, int64 | 1,566.9 | 813.8 | 1.93× faster |
| integer not equal | 3 elements, int64 | 245.3 | 127.3 | 1.93× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,350.0 | 6,400.0 | 1.93× faster |
| signbit | 3 elements | 249.0 | 129.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,800.0 | 6,600.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 165.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,700.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| integer pow | 1,024 elements, int64 | 1,500.8 | 772.3 | 1.94× faster |
| linalg.norm | 1,024 elements | 1,177.9 | 605.7 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,850.0 | 1.95× faster |
| integer less | 3 elements, int64 | 242.1 | 124.3 | 1.95× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| arctan2 | 3 elements | 257.2 | 131.6 | 1.95× faster |
| integer true divide | 1,024 elements, int64 | 1,304.4 | 667.2 | 1.96× faster |
| sinh | 3 elements | 248.5 | 127.0 | 1.96× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,855.0 | 15,754.9 | 1.96× faster |
| fmin.different | 3 elements | 238.0 | 121.5 | 1.96× faster |
| minimum | 3 elements | 258.0 | 131.6 | 1.96× faster |
| cos | 3 elements | 219.6 | 112.0 | 1.96× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 260.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,500.0 | 2,800.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,500.0 | 2,800.0 | 1.96× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 280.0 | 1.96× faster |
| Output reuse: abs | 8 × 3, float64 | 315.0 | 160.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| hypot | 3 elements | 246.3 | 124.7 | 1.98× faster |
| integer floor divide | 3 elements, int64 | 251.0 | 127.0 | 1.98× faster |
| maximum | 3 elements | 245.6 | 124.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 5,700.0 | 1.98× faster |
| normalize | 1,024 elements | 1,852.7 | 934.2 | 1.98× faster |
| log10 | 1,024 elements | 5,553.0 | 2,800.0 | 1.98× faster |
| floor | 3 elements | 229.7 | 115.8 | 1.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,825.0 | 920.0 | 1.98× faster |
| arcsinh | 3 elements | 255.0 | 128.5 | 1.98× faster |
| equal | 3 elements | 252.2 | 126.6 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,200.0 | 600.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,020.0 | 510.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| integer power | 3 elements, int64 | 253.6 | 126.8 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 270.0 | 2.00× faster |
| expm1 | 1,024 elements | 4,038.5 | 2,018.5 | 2.00× faster |
| arange | 3 elements | 288.5 | 143.7 | 2.01× faster |
| greater | 3 elements | 257.0 | 128.0 | 2.01× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,540.0 | 1,260.0 | 2.02× faster |
| 2D vector component-wise division | pre-existing rows | 262.0 | 129.9 | 2.02× faster |
| integer operator.power | 3 elements, int64 | 260.3 | 129.0 | 2.02× faster |
| bitwise and | 3 elements | 244.2 | 121.0 | 2.02× faster |
| integer greater | 3 elements, int64 | 256.3 | 126.9 | 2.02× faster |
| integer operator.power | 1,024 elements, int64 | 1,567.2 | 773.9 | 2.03× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,750.0 | 5,800.0 | 2.03× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,740.0 | 15,160.0 | 2.03× faster |
| integer equal | 3 elements, int64 | 247.6 | 122.1 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| array split | 3 elements | 4,054.5 | 1,995.5 | 2.03× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,350.0 | 1,155.0 | 2.03× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 403.0 | 198.0 | 2.04× faster |
| Array protocol: pickle | 3 int64 elements | 4,091.9 | 2,008.3 | 2.04× faster |
| integer remainder | 3 elements, int64 | 253.0 | 124.1 | 2.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,385.0 | 15,375.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,900.0 | 2,400.0 | 2.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,950.0 | 8,300.0 | 2.04× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| right shift | 3 elements | 245.7 | 119.9 | 2.05× faster |
| integer mod | 3 elements, int64 | 253.9 | 123.8 | 2.05× faster |
| Output reuse: log1p | 512 × 3, float64 | 8,270.0 | 4,030.0 | 2.05× faster |
| less equal | 3 elements | 247.9 | 120.8 | 2.05× faster |
| logical and | 3 elements | 262.5 | 127.9 | 2.05× faster |
| left shift | 3 elements | 242.2 | 118.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,700.0 | 5,700.0 | 2.05× faster |
| integer greater equal | 3 elements, int64 | 263.3 | 128.1 | 2.06× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| integer pow | 3 elements, int64 | 251.8 | 122.4 | 2.06× faster |
| empty like | 1,024 elements | 231.5 | 112.5 | 2.06× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,505.0 | 3,160.0 | 2.06× faster |
| greater equal | 3 elements | 261.8 | 127.1 | 2.06× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 160.0 | 2.06× faster |
| isnan | 3 elements | 261.0 | 126.5 | 2.06× faster |
| tan | 3 elements | 217.5 | 105.3 | 2.07× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,306.4 | 632.2 | 2.07× faster |
| integer less equal | 3 elements, int64 | 253.2 | 122.5 | 2.07× faster |
| less | 3 elements | 252.6 | 122.1 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 8,400.0 | 2.07× faster |
| 3D vector component-wise division | pre-existing rows | 259.8 | 125.4 | 2.07× faster |
| interp.periodic | 1,024 elements | 26,048.5 | 12,562.5 | 2.07× faster |
| isinf | 3 elements | 257.0 | 123.5 | 2.08× faster |
| isfinite | 3 elements | 257.0 | 123.5 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,540.0 | 740.0 | 2.08× faster |
| sin | 3 elements | 220.2 | 105.8 | 2.08× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,250.0 | 600.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| logical not | 3 elements | 226.7 | 108.6 | 2.09× faster |
| integer multiply | 3 elements, int64 | 256.0 | 122.5 | 2.09× faster |
| integer subtract | 3 elements, int64 | 241.6 | 115.4 | 2.09× faster |
| integer minimum | 3 elements, int64 | 240.4 | 114.5 | 2.10× faster |
| in-place bitwise or | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| arccos | 3 elements | 219.4 | 104.4 | 2.10× faster |
| Output reuse: take | 512 × 3, float64 | 2,060.0 | 980.0 | 2.10× faster |
| bitwise xor | 3 elements | 252.6 | 119.8 | 2.11× faster |
| integer operator.bitwise or | 3 elements, int64 | 269.6 | 127.6 | 2.11× faster |
| split | 3 elements | 4,627.0 | 2,187.5 | 2.12× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,750.0 | 1,300.0 | 2.12× faster |
| integer operator.bitwise and | 3 elements, int64 | 278.2 | 131.5 | 2.12× faster |
| integer maximum | 3 elements, int64 | 239.5 | 113.2 | 2.12× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,250.0 | 7,200.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| where | 1,024 elements | 1,057.9 | 497.5 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,200.0 | 7,600.0 | 2.13× faster |
| isscalar | 1,024 elements | 532.5 | 249.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| integer operator.multiply | 3 elements, int64 | 262.3 | 122.4 | 2.14× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 6,900.0 | 2.14× faster |
| integer positive | 3 elements, int64 | 214.0 | 99.6 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 3,300.0 | 2.15× faster |
| isscalar | 3 elements | 531.5 | 247.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| integer add | 3 elements, int64 | 253.0 | 117.4 | 2.16× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 373.8 | 173.4 | 2.16× faster |
| integer operator.less | 3 elements, int64 | 278.0 | 128.6 | 2.16× faster |
| bitwise invert | 3 elements | 214.7 | 99.3 | 2.16× faster |
| invert | 3 elements | 214.9 | 99.3 | 2.16× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,105.0 | 510.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,600.0 | 1,200.0 | 2.17× faster |
| integer operator.greater equal | 3 elements, int64 | 265.1 | 122.2 | 2.17× faster |
| integer negative | 3 elements, int64 | 218.0 | 100.3 | 2.17× faster |
| bitwise not | 3 elements | 215.4 | 99.1 | 2.17× faster |
| integer operator.not equal | 3 elements, int64 | 265.0 | 121.9 | 2.17× faster |
| operator.floordiv | 3 elements | 276.7 | 127.2 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| integer operator.equal | 3 elements, int64 | 278.0 | 127.6 | 2.18× faster |
| positive | 3 elements | 215.8 | 98.9 | 2.18× faster |
| integer operator.greater | 3 elements, int64 | 276.5 | 126.6 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| size | 3 elements | 198.0 | 90.5 | 2.19× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,100.0 | 2.19× faster |
| operator.left shift | 3 elements | 270.8 | 123.5 | 2.19× faster |
| sign | 3 elements | 229.3 | 104.5 | 2.19× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 1,000.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| arccos | 1,024 elements | 4,278.6 | 1,944.4 | 2.20× faster |
| integer operator.remainder | 3 elements, int64 | 258.9 | 117.3 | 2.21× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,900.0 | 7,200.0 | 2.21× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 190.0 | 2.21× faster |
| size | 1,024 elements | 199.0 | 90.0 | 2.21× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,100.0 | 1,850.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,200.0 | 5,500.0 | 2.22× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,175.0 | 980.0 | 2.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 900.0 | 2.22× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| operator.right shift | 3 elements | 265.9 | 119.5 | 2.23× faster |
| integer abs | 3 elements, int64 | 225.0 | 101.1 | 2.23× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 490.0 | 220.0 | 2.23× faster |
| Output reuse: log10 | 512 × 3, float64 | 8,030.0 | 3,605.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,500.0 | 5,600.0 | 2.23× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,500.0 | 5,600.0 | 2.23× faster |
| operator.xor | 3 elements | 267.4 | 119.4 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,600.0 | 2,050.0 | 2.24× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| integer positive | 1,024 elements, int64 | 434.6 | 193.1 | 2.25× faster |
| Output reuse: stack | 512 × 3, float64 | 4,750.0 | 2,110.0 | 2.25× faster |
| copysign | 1,024 elements | 710.5 | 315.5 | 2.25× faster |
| sqrt | 3 elements | 211.6 | 93.9 | 2.25× faster |
| vstack | 1,024 elements | 1,600.0 | 710.0 | 2.25× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,570.0 | 695.0 | 2.26× faster |
| integer operator.less equal | 3 elements, int64 | 277.3 | 122.5 | 2.26× faster |
| 2D vector unary plus | pre-existing rows | 235.3 | 103.4 | 2.28× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,650.0 | 1,600.0 | 2.28× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,600.0 | 5,500.0 | 2.29× faster |
| integer operator.add | 3 elements, int64 | 265.1 | 115.7 | 2.29× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,200.0 | 2.29× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,700.0 | 2.29× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,930.0 | 840.0 | 2.30× faster |
| column stack | 3 elements | 1,132.0 | 492.5 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| Output reuse: vecdot | 8 × 3, float64 | 690.0 | 300.0 | 2.30× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,370.0 | 1,030.0 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 1,950.0 | 2.31× faster |
| integer operator.subtract | 3 elements, int64 | 278.6 | 120.7 | 2.31× faster |
| 3D vector absolute value | pre-existing rows | 215.9 | 93.5 | 2.31× faster |
| integer absolute | 3 elements, int64 | 225.4 | 97.2 | 2.32× faster |
| negative | 3 elements | 228.3 | 98.4 | 2.32× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,300.0 | 560.0 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 535.0 | 230.0 | 2.33× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,560.0 | 670.0 | 2.33× faster |
| integer operator.invert | 3 elements, int64 | 231.3 | 99.3 | 2.33× faster |
| 3D vector unary plus | pre-existing rows | 243.8 | 104.2 | 2.34× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,810.0 | 1,200.0 | 2.34× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 445.0 | 190.0 | 2.34× faster |
| unravel index | 3 elements | 504.0 | 215.0 | 2.34× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,150.0 | 2.35× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 200.0 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 216.7 | 92.0 | 2.36× faster |
| integer operator.positive | 3 elements, int64 | 242.3 | 102.6 | 2.36× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,100.0 | 2.36× faster |
| absolute | 3 elements | 228.8 | 96.8 | 2.36× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: divide | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,750.0 | 2,000.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 950.0 | 400.0 | 2.38× faster |
| Output reuse: round | 8 × 3, float64 | 760.0 | 320.0 | 2.38× faster |
| integer operator.positive | 1,024 elements, int64 | 458.7 | 192.6 | 2.38× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,550.0 | 4,000.0 | 2.39× faster |
| Arguments: tobytes order | 512 × 3, float64 | 800.0 | 335.0 | 2.39× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| integer operator.negative | 3 elements, int64 | 235.5 | 98.2 | 2.40× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| result type | 1,024 elements | 165.4 | 68.8 | 2.40× faster |
| result type | 3 elements | 174.4 | 72.3 | 2.41× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,810.0 | 750.0 | 2.41× faster |
| round.decimals | 3 elements | 1,558.5 | 644.5 | 2.42× faster |
| integer operator.absolute | 3 elements, int64 | 235.9 | 97.5 | 2.42× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 950.0 | 2.42× faster |
| Output reuse: subtract | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: maximum | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: minimum | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| searchsorted | 1,024 elements | 9,107.0 | 3,759.5 | 2.42× faster |
| 2D vector negation | pre-existing rows | 235.5 | 97.2 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,015.0 | 830.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 700.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,150.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 4,100.0 | 2.44× faster |
| vstack | 3 elements | 1,238.0 | 507.5 | 2.44× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,100.0 | 2.45× faster |
| Array method: prod | 3 elements | 431.0 | 175.5 | 2.46× faster |
| abs | 3 elements | 229.1 | 93.0 | 2.46× faster |
| array equal | 1,024 elements | 1,067.0 | 431.5 | 2.47× faster |
| Output reuse: multiply | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| arcsinh | 1,024 elements | 6,839.0 | 2,755.0 | 2.48× faster |
| nonzero | 3 elements | 416.5 | 167.5 | 2.49× faster |
| around.decimals | 3 elements | 1,627.0 | 654.0 | 2.49× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,595.0 | 640.0 | 2.49× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| array equiv | 1,024 elements | 1,277.0 | 510.5 | 2.50× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,415.0 | 2.51× faster |
| diag | 32 elements | 961.5 | 383.0 | 2.51× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,040.0 | 810.0 | 2.52× faster |
| 3D vector negation | pre-existing rows | 248.6 | 98.5 | 2.52× faster |
| reshape | 1,024 elements | 503.0 | 199.0 | 2.53× faster |
| Array method: min | 3 elements | 372.1 | 147.2 | 2.53× faster |
| full | 1,024 elements | 703.5 | 278.0 | 2.53× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,850.0 | 730.0 | 2.53× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: index range | 512 × 3, float64 | 18,285.0 | 7,180.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: copysign | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,100.0 | 3,950.0 | 2.56× faster |
| Array method: max | 3 elements | 377.1 | 147.1 | 2.56× faster |
| repeat | 1,024 elements | 1,945.5 | 757.0 | 2.57× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,250.0 | 3,210.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,055.0 | 410.0 | 2.57× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,300.0 | 2.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,225.0 | 860.0 | 2.59× faster |
| unravel index | 1,024 elements | 1,851.0 | 713.5 | 2.59× faster |
| where(condition): 2d | 512 × 2 | 4,360.0 | 1,680.0 | 2.60× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,900.0 | 1,500.0 | 2.60× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,145.0 | 440.0 | 2.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 830.0 | 2.60× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 480.0 | 2.60× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,150.0 | 2.61× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,800.0 | 2.61× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,150.0 | 440.0 | 2.61× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 700.0 | 2.61× faster |
| bool | scalar 1,024 | 184.5 | 70.5 | 2.62× faster |
| bool | scalar 3 | 186.5 | 71.0 | 2.63× faster |
| shape | 1,024 elements | 184.0 | 70.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,100.0 | 2.64× faster |
| squared distance | 1,024 elements | 1,255.6 | 475.6 | 2.64× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| diag | 3 elements | 762.5 | 288.0 | 2.65× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,220.0 | 460.0 | 2.65× faster |
| shape | 3 elements | 184.5 | 69.5 | 2.65× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 770.0 | 290.0 | 2.66× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,800.0 | 1,800.0 | 2.67× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,200.0 | 2.67× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 840.0 | 2.67× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 300.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 690.0 | 2.67× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,125.0 | 420.0 | 2.68× faster |
| full like | 1,024 elements | 831.0 | 310.0 | 2.68× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,180.0 | 440.0 | 2.68× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,150.0 | 800.0 | 2.69× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,150.0 | 2.70× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,700.0 | 1,000.0 | 2.70× faster |
| transpose | 1 × 3 | 312.0 | 115.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 700.0 | 2.71× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,500.0 | 4,600.0 | 2.72× faster |
| ones | 1,024 elements | 775.6 | 285.1 | 2.72× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,450.0 | 2.72× faster |
| eye | 2 × 2 | 732.0 | 268.5 | 2.73× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,100.0 | 2.73× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,100.0 | 2.73× faster |
| Array method: any | 3 elements | 754.5 | 276.0 | 2.73× faster |
| divmod | 3 elements | 551.0 | 201.3 | 2.74× faster |
| transpose | 16 × 64 | 313.5 | 114.5 | 2.74× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,500.0 | 2.76× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: less equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| Output reuse: greater equal | 8 × 3, float64 | 470.0 | 170.0 | 2.76× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 650.0 | 2.77× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,749.5 | 4,600.0 | 2.77× faster |
| clip | 1,024 elements | 1,627.2 | 586.4 | 2.77× faster |
| stack | 1,024 elements | 1,784.1 | 642.4 | 2.78× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 700.0 | 2.79× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| array equiv | 3 elements | 1,035.5 | 371.5 | 2.79× faster |
| eye | 32 × 32 | 1,022.5 | 366.5 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| outer | 1,024 elements | 6,714.0 | 2,400.0 | 2.80× faster |
| sinh | 1,024 elements | 6,400.5 | 2,287.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 297.0 | 105.5 | 2.82× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 600.0 | 2.82× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,100.0 | 2.82× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 850.0 | 2.82× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,885.0 | 3,850.0 | 2.83× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,555.0 | 550.0 | 2.83× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,200.0 | 2.83× faster |
| count nonzero | 3 elements | 217.5 | 76.5 | 2.84× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,850.0 | 1,000.0 | 2.85× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,850.0 | 1,000.0 | 2.85× faster |
| sort | 3 elements, non-monotonic | 557.5 | 195.5 | 2.85× faster |
| Arguments: interp period | 512 elements | 10,070.0 | 3,530.0 | 2.85× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| Arguments: unique equal nan | 512 elements | 7,960.0 | 2,780.0 | 2.86× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,100.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,900.0 | 4,500.0 | 2.87× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,400.0 | 2.88× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,500.0 | 2.88× faster |
| all | 1,024 elements | 1,334.7 | 463.4 | 2.88× faster |
| diff | 1,024 elements | 1,608.0 | 557.0 | 2.89× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,985.0 | 1,380.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,340.0 | 810.0 | 2.89× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 6,600.0 | 2.89× faster |
| nonzero | 1,024 elements | 2,290.0 | 790.0 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,200.0 | 2.92× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.0 | 490.0 | 2.92× faster |
| reshape | 3 elements | 527.5 | 180.5 | 2.92× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| nanmax | 1,024 elements, finite/NaN | 1,794.5 | 613.5 | 2.93× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| isneginf | 1,024 elements | 1,150.0 | 392.5 | 2.93× faster |
| Output reuse: sum | 512 × 3, float64 | 5,015.0 | 1,710.0 | 2.93× faster |
| nanmin | 1,024 elements, finite/NaN | 1,805.5 | 615.0 | 2.94× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,400.0 | 2,500.0 | 2.96× faster |
| trace | 32 × 32 | 753.5 | 254.5 | 2.96× faster |
| random.randint | 1,024 elements | 8,910.0 | 3,008.5 | 2.96× faster |
| stack | 3 elements | 1,302.1 | 439.3 | 2.96× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,550.0 | 2,200.0 | 2.98× faster |
| round | 1,024 elements | 821.6 | 275.8 | 2.98× faster |
| identity | 2 × 2 | 1,130.5 | 378.5 | 2.99× faster |
| intp | scalar 3 | 212.5 | 71.0 | 2.99× faster |
| trace | 1 × 3 | 750.0 | 250.5 | 2.99× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,400.0 | 3.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,100.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,050.0 | 350.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,120.0 | 700.0 | 3.03× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,438.5 | 7,075.9 | 3.03× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,910.0 | 630.0 | 3.03× faster |
| Array method: sum | 1,024 elements | 514.6 | 169.1 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,000.0 | 2,300.0 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,850.0 | 2,250.0 | 3.04× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,835.0 | 600.0 | 3.06× faster |
| fliplr | 3 elements | 275.5 | 90.0 | 3.06× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,665.0 | 5,115.0 | 3.06× faster |
| fliplr | 1,024 elements | 277.5 | 90.5 | 3.07× faster |
| flatnonzero | 1,024 elements | 2,621.0 | 854.0 | 3.07× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,150.0 | 700.0 | 3.07× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,120.0 | 690.0 | 3.07× faster |
| Array protocol: iter | 3 int64 elements | 465.1 | 151.2 | 3.08× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 650.0 | 3.08× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,700.0 | 2,500.0 | 3.08× faster |
| linspace: dtype=float64 | 512 samples | 3,520.0 | 1,140.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,100.0 | 3.09× faster |
| int64 | scalar 3 | 218.0 | 70.5 | 3.09× faster |
| intp | scalar 1,024 | 216.5 | 70.0 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,650.0 | 2,150.0 | 3.09× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 2,000.0 | 3.10× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,750.0 | 2,500.0 | 3.10× faster |
| Array protocol: iter | 1,024 int64 elements | 21,953.5 | 7,080.8 | 3.10× faster |
| int64 | scalar 1,024 | 217.5 | 70.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| Output reuse: std | 512 × 3, float64 | 15,125.0 | 4,860.0 | 3.11× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 6,200.0 | 3.11× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,550.0 | 2,100.0 | 3.12× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,500.0 | 4,950.0 | 3.13× faster |
| positive | 1,024 elements | 605.2 | 193.1 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,450.0 | 1,100.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 700.0 | 3.14× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,400.0 | 1,400.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 7,250.0 | 2,300.0 | 3.15× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,950.0 | 2,200.0 | 3.16× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,960.0 | 5,050.0 | 3.16× faster |
| array equal | 3 elements | 885.0 | 280.0 | 3.16× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,450.0 | 5,200.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,059.9 | 650.0 | 3.17× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,300.0 | 3.17× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,900.0 | 5,000.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,500.0 | 1,100.0 | 3.18× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,000.0 | 2,200.0 | 3.18× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| matmul | 3 elements | 463.2 | 145.4 | 3.19× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,040.0 | 640.0 | 3.19× faster |
| broadcast arrays | 1,024 elements | 967.0 | 303.0 | 3.19× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,430.0 | 760.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,770.0 | 3,360.0 | 3.21× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 500.6 | 156.1 | 3.21× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,575.0 | 490.0 | 3.21× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,400.0 | 2,300.0 | 3.22× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,100.0 | 5,000.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Array protocol: repr | 1,024 int64 elements | 18,530.0 | 5,741.5 | 3.23× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 660.0 | 3.24× faster |
| frombuffer.offset | 1,024 elements | 412.0 | 127.0 | 3.24× faster |
| flatnonzero | 3 elements | 738.5 | 227.5 | 3.25× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 507.6 | 156.3 | 3.25× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,250.0 | 1,000.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 240.0 | 3.25× faster |
| random.rand | 3 elements | 422.5 | 130.0 | 3.25× faster |
| around | 1,024 elements | 909.0 | 279.5 | 3.25× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 487.1 | 149.6 | 3.26× faster |
| broadcast arrays | 3 elements | 966.0 | 296.0 | 3.26× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,045.0 | 320.0 | 3.27× faster |
| matmul | 1,024 elements | 886.4 | 271.2 | 3.27× faster |
| frombuffer.offset | 3 elements | 417.0 | 127.5 | 3.27× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,445.0 | 745.0 | 3.28× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,400.0 | 1,950.0 | 3.28× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,450.0 | 1,050.0 | 3.29× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 850.0 | 3.29× faster |
| Arguments: std correction | 512 × 3, float64 | 16,535.0 | 5,000.0 | 3.31× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 521.0 | 157.5 | 3.31× faster |
| Arguments: index range | 8 × 3, float64 | 1,525.0 | 460.0 | 3.32× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,300.0 | 2,200.0 | 3.32× faster |
| linspace: dtype=int64 | 512 samples | 4,215.0 | 1,270.0 | 3.32× faster |
| cumprod | 1,024 elements | 4,600.8 | 1,385.4 | 3.32× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 535.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 6,200.0 | 3.34× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 527.5 | 157.6 | 3.35× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 505.2 | 150.7 | 3.35× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 509.2 | 150.9 | 3.37× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,400.0 | 1,300.0 | 3.38× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,800.0 | 2,000.0 | 3.40× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,100.0 | 6,200.0 | 3.40× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 526.5 | 154.7 | 3.40× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 600.0 | 3.42× faster |
| Array method: any | 1,024 elements | 933.5 | 273.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| distance | 1,024 elements | 1,730.1 | 505.2 | 3.42× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 506.7 | 147.8 | 3.43× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| moveaxis | 16 × 64 | 2,022.5 | 588.5 | 3.44× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 520.0 | 3.44× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 1,100.0 | 3.45× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 523.1 | 151.4 | 3.46× faster |
| Array method: sum | 3 elements | 363.8 | 105.2 | 3.46× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 250.0 | 3.48× faster |
| 3D vector addition | indexed row, tuple as right operand | 525.6 | 150.7 | 3.49× faster |
| linalg.det | 32 × 32 | 6,627.2 | 1,896.3 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,200.0 | 3.50× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,450.0 | 700.0 | 3.50× faster |
| ix  | 1,024 elements | 1,679.9 | 479.9 | 3.50× faster |
| diff | 3 elements | 1,390.5 | 397.0 | 3.50× faster |
| 2D vector addition | indexed row, tuple as right operand | 519.7 | 148.0 | 3.51× faster |
| integer divide | 3 elements, int64 | 516.6 | 147.0 | 3.51× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 546.5 | 155.3 | 3.52× faster |
| 2D vector addition | existing row, tuple as left operand | 427.2 | 120.7 | 3.54× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| ones like | 1,024 elements | 1,016.0 | 284.5 | 3.57× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 700.0 | 3.57× faster |
| moveaxis | 1 × 3 | 2,090.5 | 585.0 | 3.57× faster |
| determinant | 32 × 32 | 6,608.0 | 1,848.4 | 3.57× faster |
| 2D vector addition | indexed row, tuple as left operand | 537.4 | 150.2 | 3.58× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 539.2 | 150.5 | 3.58× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,150.0 | 600.0 | 3.58× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,150.0 | 600.0 | 3.58× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| vecdot | 3 elements | 410.5 | 114.5 | 3.59× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 865.0 | 240.0 | 3.60× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,705.0 | 470.0 | 3.63× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,110.0 | 580.0 | 3.64× faster |
| where | 3 elements | 483.3 | 132.8 | 3.64× faster |
| ravel multi index | 3 elements | 617.5 | 169.5 | 3.64× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,030.0 | 1,105.0 | 3.65× faster |
| hstack | 1,024 elements | 1,378.3 | 376.8 | 3.66× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 3D vector addition | indexed row, tuple as left operand | 554.8 | 151.2 | 3.67× faster |
| identity | 32 × 32 | 1,459.5 | 395.5 | 3.69× faster |
| linspace: dtype=bool | 512 samples | 3,805.0 | 1,030.0 | 3.69× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,845.0 | 770.0 | 3.69× faster |
| meshgrid | two 32-element vectors | 8,000.5 | 2,164.0 | 3.70× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 815.0 | 220.0 | 3.70× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 210.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,245.0 | 870.0 | 3.73× faster |
| rollaxis | 1 × 3 | 499.0 | 133.5 | 3.74× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,910.0 | 510.0 | 3.75× faster |
| rollaxis | 16 × 64 | 500.5 | 133.5 | 3.75× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,010.0 | 800.0 | 3.76× faster |
| operator.matmul | 1,024 elements | 871.5 | 231.5 | 3.76× faster |
| 2D vector subtraction | existing row, tuple as left operand | 429.4 | 113.8 | 3.77× faster |
| ix  | 3 elements | 1,738.3 | 460.0 | 3.78× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,765.0 | 1,260.0 | 3.78× faster |
| dot | 1,024 elements | 793.0 | 209.3 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,370.0 | 360.0 | 3.81× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,800.0 | 1,260.0 | 3.81× faster |
| isposinf | 1,024 elements | 1,495.5 | 392.5 | 3.81× faster |
| integer operator.true divide | 3 elements, int64 | 541.0 | 141.8 | 3.82× faster |
| Output reuse: mean | 512 × 3, float64 | 6,530.0 | 1,710.0 | 3.82× faster |
| 3D vector addition | existing row, tuple as left operand | 460.7 | 120.6 | 3.82× faster |
| take | 3 elements | 661.5 | 173.0 | 3.82× faster |
| integer true divide | 3 elements, int64 | 556.5 | 144.9 | 3.84× faster |
| radians | 1,024 elements | 1,182.0 | 307.7 | 3.84× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 437.4 | 113.8 | 3.84× faster |
| deg2rad | 1,024 elements | 1,184.7 | 307.6 | 3.85× faster |
| inner | 1,024 elements | 886.5 | 230.0 | 3.85× faster |
| 2D vector subtraction | existing row, tuple as right operand | 454.2 | 117.4 | 3.87× faster |
| 3D vector subtraction | existing row, tuple as left operand | 445.8 | 115.0 | 3.88× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,970.0 | 2,310.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 950.0 | 3.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,290.0 | 330.0 | 3.91× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 464.9 | 118.3 | 3.93× faster |
| Arguments: diff order axis | 512 × 3, float64 | 6,075.0 | 1,545.0 | 3.93× faster |
| Arguments: searchsorted right | 8 elements | 750.0 | 190.0 | 3.95× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 448.2 | 113.4 | 3.95× faster |
| Output reuse: radians | 512 × 3, float64 | 1,780.0 | 450.0 | 3.96× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,830.0 | 715.0 | 3.96× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,229.9 | 4,080.0 | 3.98× faster |
| 3D vector addition | existing row, tuple as right operand | 473.4 | 118.9 | 3.98× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,395.0 | 350.0 | 3.99× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 435.7 | 109.0 | 4.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 950.0 | 4.00× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,010.0 | 1,000.0 | 4.01× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,430.0 | 1,350.0 | 4.02× faster |
| integer operator.matmul | 3 elements, int64 | 526.0 | 130.1 | 4.04× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 466.0 | 115.1 | 4.05× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,510.0 | 1,360.0 | 4.05× faster |
| broadcast to | 3 elements | 2,367.5 | 584.0 | 4.05× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 473.6 | 116.6 | 4.06× faster |
| full like | 3 elements | 604.5 | 148.0 | 4.08× faster |
| expand dims | 3 elements | 1,189.5 | 290.5 | 4.09× faster |
| expand dims | 1,024 elements | 1,185.5 | 289.5 | 4.09× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,050.0 | 500.0 | 4.10× faster |
| squared length | 1,024 elements | 875.1 | 213.2 | 4.10× faster |
| Output reuse: var | 512 × 3, float64 | 14,325.0 | 3,485.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 466.9 | 113.5 | 4.11× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,015.0 | 7,025.0 | 4.13× faster |
| Output reuse: amax | 512 × 3, float64 | 8,975.0 | 2,160.0 | 4.16× faster |
| 2D vector addition | existing row, tuple as right operand | 466.7 | 112.3 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 472.0 | 113.2 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,190.0 | 6,980.0 | 4.18× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 680.0 | 4.19× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,300.0 | 1,500.0 | 4.20× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,200.0 | 1,000.0 | 4.20× faster |
| Arguments: var ddof | 512 × 3, float64 | 15,285.0 | 3,635.0 | 4.20× faster |
| unique: return index | 512 elements | 9,110.0 | 2,165.0 | 4.21× faster |
| 3D vector subtraction | existing row, tuple as right operand | 478.1 | 113.6 | 4.21× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,295.0 | 770.0 | 4.28× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,150.0 | 500.0 | 4.30× faster |
| broadcast shapes | 1,024 elements | 1,075.0 | 248.5 | 4.33× faster |
| Arguments: var correction | 512 × 3, float64 | 16,130.0 | 3,725.0 | 4.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| Array method: all | 3 elements | 659.8 | 152.2 | 4.34× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,320.0 | 535.0 | 4.34× faster |
| zeros like: dtype=bool | 8 elements | 870.0 | 200.0 | 4.35× faster |
| cumsum | 1,024 elements | 4,668.5 | 1,065.0 | 4.38× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,950.0 | 900.0 | 4.39× faster |
| operator.matmul | 3 elements | 435.0 | 98.5 | 4.42× faster |
| zeros like: dtype=int | 8 elements | 840.0 | 190.0 | 4.42× faster |
| full | 3 elements | 497.0 | 112.0 | 4.44× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,365.0 | 530.0 | 4.46× faster |
| std | 1,024 elements | 5,984.5 | 1,340.5 | 4.46× faster |
| linspace: endpoint=False | 512 samples | 3,020.0 | 670.0 | 4.51× faster |
| zeros like: dtype=bool | 512 elements | 905.0 | 200.0 | 4.53× faster |
| zeros like: dtype=float | 8 elements | 860.0 | 190.0 | 4.53× faster |
| meshgrid | two 3-element vectors | 7,253.0 | 1,582.5 | 4.58× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,315.0 | 3,330.0 | 4.60× faster |
| degrees | 1,024 elements | 1,188.2 | 257.0 | 4.62× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,795.0 | 6,010.0 | 4.62× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| interp | 3 elements | 548.0 | 118.0 | 4.64× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 29,395.0 | 6,320.0 | 4.65× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,700.0 | 2,500.0 | 4.68× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,700.0 | 2,500.0 | 4.68× faster |
| argwhere | 1,024 elements | 3,447.7 | 735.8 | 4.69× faster |
| 2D vector cross product | pre-existing rows | 339.4 | 72.4 | 4.69× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,690.0 | 360.0 | 4.69× faster |
| repeat | 3 elements | 687.5 | 146.0 | 4.71× faster |
| rad2deg | 1,024 elements | 1,180.8 | 250.4 | 4.72× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,565.0 | 330.0 | 4.74× faster |
| Output reuse: prod | 512 × 3, float64 | 4,620.0 | 960.0 | 4.81× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,670.0 | 970.0 | 4.81× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,785.0 | 370.0 | 4.82× faster |
| inner | 3 elements | 447.0 | 92.5 | 4.83× faster |
| array | 1,024 elements | 18,576.0 | 3,822.1 | 4.86× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 800.0 | 4.88× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 8,115.0 | 1,655.0 | 4.90× faster |
| zeros like: dtype=int | 512 elements | 1,030.0 | 210.0 | 4.90× faster |
| Arguments: prod dtype | 512 × 3, float64 | 5,315.0 | 1,080.0 | 4.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,320.0 | 5,545.0 | 4.93× faster |
| dot | 3 elements | 361.5 | 73.1 | 4.95× faster |
| zeros like: dtype=float | 512 elements | 1,045.0 | 210.0 | 4.98× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,765.0 | 350.0 | 5.04× faster |
| broadcast to | 1,024 elements | 2,064.0 | 408.5 | 5.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 170.0 | 5.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,680.0 | 925.0 | 5.06× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,930.0 | 5,520.0 | 5.06× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,889.9 | 5,500.0 | 5.07× faster |
| Array method: mean | 1,024 elements | 1,602.0 | 315.5 | 5.08× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,604.9 | 5,040.0 | 5.08× faster |
| cross | 1,024 × 3 | 16,979.0 | 3,336.7 | 5.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,265.0 | 640.0 | 5.10× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 25,715.0 | 5,040.0 | 5.10× faster |
| 3D vector dot product | pre-existing rows | 377.4 | 73.8 | 5.11× faster |
| interp.unordered | 3 elements | 618.5 | 120.0 | 5.15× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,680.0 | 5,560.0 | 5.16× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 5,060.0 | 980.0 | 5.16× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,815.0 | 350.0 | 5.19× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,090.0 | 210.0 | 5.19× faster |
| 2D vector dot product | pre-existing rows | 379.0 | 72.9 | 5.20× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,145.0 | 600.0 | 5.24× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,050.0 | 200.0 | 5.25× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,705.0 | 510.0 | 5.30× faster |
| sum function: out | 512 × 4 × 3, float64 | 28,055.0 | 5,265.0 | 5.33× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,585.0 | 480.0 | 5.39× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,215.0 | 1,710.0 | 5.39× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,700.0 | 500.0 | 5.40× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,080.0 | 200.0 | 5.40× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,300.0 | 240.0 | 5.42× faster |
| squared length | 3 elements | 398.6 | 73.3 | 5.44× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,815.0 | 5,290.0 | 5.45× faster |
| hstack | 3 elements | 906.3 | 166.0 | 5.46× faster |
| Output reuse: vecdot | 512 × 3, float64 | 9,510.0 | 1,720.0 | 5.53× faster |
| diagflat | 32 elements | 2,546.0 | 451.5 | 5.64× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 230.0 | 5.70× faster |
| Output reuse: amin | 512 × 3, float64 | 8,960.0 | 1,570.0 | 5.71× faster |
| 3D vector squared length | pre-existing rows | 401.7 | 70.2 | 5.72× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,890.0 | 2,945.0 | 5.74× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,090.0 | 190.0 | 5.74× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 14,175.0 | 2,470.0 | 5.74× faster |
| Array protocol: contains | 1,024 int64 elements | 1,234.0 | 214.7 | 5.75× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| Array method: mean | 3 elements | 1,480.5 | 255.5 | 5.79× faster |
| ravel multi index | 1,024 elements | 3,738.5 | 641.5 | 5.83× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,085.0 | 1,730.0 | 5.83× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,320.0 | 1,765.0 | 5.85× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,055.0 | 180.0 | 5.86× faster |
| isclose | 1,024 elements | 10,558.0 | 1,782.0 | 5.92× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,475.0 | 1,260.0 | 5.93× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,205.0 | 1,720.0 | 5.93× faster |
| 2D vector squared length | pre-existing rows | 412.9 | 69.1 | 5.98× faster |
| around | 3 elements | 718.0 | 119.5 | 6.01× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,925.0 | 320.0 | 6.02× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 230.0 | 6.04× faster |
| Output reuse: any | 8 × 3, float64 | 1,330.0 | 220.0 | 6.05× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 280.0 | 6.07× faster |
| ones | 3 elements | 573.3 | 93.4 | 6.14× faster |
| zeros like | 1,024 elements | 916.5 | 149.2 | 6.14× faster |
| nansum | 1,024 elements, finite/NaN | 4,707.0 | 762.0 | 6.18× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 210.0 | 6.19× faster |
| argmax | 3 elements | 760.0 | 121.5 | 6.26× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| Arguments: unique options | 512 elements | 18,415.0 | 2,920.0 | 6.31× faster |
| unique: return index | 8 elements | 2,965.0 | 470.0 | 6.31× faster |
| linspace: dtype=int64 | 8 samples | 3,495.0 | 550.0 | 6.35× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| argmin | 3 elements | 778.0 | 121.5 | 6.40× faster |
| linspace: dtype=float64 | 8 samples | 3,020.0 | 470.0 | 6.43× faster |
| Output reuse: prod | 8 × 3, float64 | 1,420.0 | 220.0 | 6.45× faster |
| outer | 3 elements | 1,092.0 | 168.5 | 6.48× faster |
| random.uniform | 3 elements | 1,135.0 | 174.0 | 6.52× faster |
| ones like | 3 elements | 791.5 | 121.0 | 6.54× faster |
| sum | 1,024 elements | 1,134.9 | 172.6 | 6.58× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,300.0 | 500.0 | 6.60× faster |
| linspace | 1,024 elements | 3,152.0 | 475.6 | 6.63× faster |
| searchsorted | 3 elements | 643.0 | 97.0 | 6.63× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,100.0 | 6.64× faster |
| diagflat | 3 elements | 2,338.0 | 348.5 | 6.71× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,279.9 | 190.0 | 6.74× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 1,000.0 | 6.80× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| argsort | 3 elements, non-monotonic | 907.0 | 133.0 | 6.82× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,850.0 | 1,000.0 | 6.85× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,110.0 | 160.0 | 6.94× faster |
| round | 3 elements | 661.0 | 94.6 | 6.99× faster |
| allclose | 1,024 elements | 11,533.5 | 1,650.0 | 6.99× faster |
| isneginf | 3 elements | 876.0 | 125.0 | 7.01× faster |
| zeros like | 3 elements | 681.5 | 97.1 | 7.02× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,340.0 | 190.0 | 7.05× faster |
| linspace: dtype=bool | 8 samples | 3,250.0 | 460.0 | 7.07× faster |
| linspace: retstep=True | 8 samples | 2,780.0 | 390.0 | 7.13× faster |
| Arguments: interp period | 8 elements | 5,800.0 | 810.0 | 7.16× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,905.0 | 1,800.0 | 7.17× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,900.0 | 1,100.0 | 7.18× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 240.0 | 7.25× faster |
| tile | 1,024 elements | 2,444.5 | 336.5 | 7.26× faster |
| fabs | 1,024 elements | 2,226.0 | 304.5 | 7.31× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,990.0 | 815.0 | 7.35× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,765.0 | 240.0 | 7.35× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,400.0 | 1,000.0 | 7.40× faster |
| linspace: endpoint=False | 8 samples | 2,590.0 | 350.0 | 7.40× faster |
| cumsum | 3 elements | 1,082.5 | 143.5 | 7.54× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| prod | 3 elements | 948.0 | 124.0 | 7.65× faster |
| interp.unordered | 1,024 elements | 44,731.0 | 5,809.5 | 7.70× faster |
| any | 3 elements | 1,274.0 | 163.5 | 7.79× faster |
| cumprod | 3 elements | 947.1 | 120.7 | 7.85× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,250.0 | 400.0 | 8.12× faster |
| amax | 3 elements | 898.8 | 109.4 | 8.22× faster |
| indices | 2 × 2 | 1,703.5 | 207.0 | 8.23× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,310.0 | 280.0 | 8.25× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 900.0 | 8.33× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,840.0 | 220.0 | 8.36× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,550.0 | 185.0 | 8.38× faster |
| ptp | 3 elements | 1,585.5 | 188.5 | 8.41× faster |
| any | 1,024 elements | 1,388.5 | 164.0 | 8.47× faster |
| broadcast shapes | 3 elements | 2,093.0 | 247.0 | 8.47× faster |
| amin | 3 elements | 915.4 | 107.2 | 8.54× faster |
| mean | 1,024 elements | 1,890.5 | 221.0 | 8.55× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 800.0 | 8.62× faster |
| squared distance | 3 elements | 622.5 | 72.1 | 8.63× faster |
| interp.periodic | 3 elements | 5,968.0 | 691.0 | 8.64× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| 3D vector squared distance | pre-existing rows | 661.8 | 75.6 | 8.75× faster |
| isposinf | 3 elements | 1,098.0 | 125.0 | 8.78× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,855.0 | 210.0 | 8.83× faster |
| 2D vector squared distance | pre-existing rows | 647.5 | 72.9 | 8.88× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,420.0 | 270.0 | 8.96× faster |
| sum | 3 elements | 994.5 | 109.3 | 9.10× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 800.0 | 9.12× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 700.0 | 9.14× faster |
| roll | 1,024 elements | 4,768.5 | 521.0 | 9.15× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,450.0 | 800.0 | 9.31× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,450.0 | 800.0 | 9.31× faster |
| clip | 3 elements | 1,329.1 | 142.7 | 9.31× faster |
| linalg.norm | 3 elements | 744.4 | 79.3 | 9.39× faster |
| 2D vector distance | pre-existing rows | 1,043.6 | 109.0 | 9.57× faster |
| 3D vector length (norm) | pre-existing rows | 765.1 | 79.2 | 9.66× faster |
| all | 3 elements | 1,160.4 | 118.0 | 9.83× faster |
| linalg.det | 3 × 3 | 1,570.6 | 159.6 | 9.84× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,960.0 | 910.0 | 9.85× faster |
| 3D vector distance | pre-existing rows | 1,070.8 | 108.3 | 9.89× faster |
| Output reuse: any | 512 × 3, float64 | 5,160.0 | 520.0 | 9.92× faster |
| determinant | 3 × 3 | 1,590.2 | 159.4 | 9.98× faster |
| 2D vector length (norm) | pre-existing rows | 794.8 | 79.4 | 10.01× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,100.0 | 700.0 | 10.14× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,100.0 | 600.0 | 10.17× faster |
| Output reuse: mean | 8 × 3, float64 | 2,440.0 | 240.0 | 10.17× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,200.0 | 700.0 | 10.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,700.0 | 650.0 | 10.31× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,760.0 | 170.0 | 10.35× faster |
| nansum | 3 elements, finite/NaN | 2,465.0 | 236.0 | 10.44× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,350.0 | 600.0 | 10.58× faster |
| distance | 3 elements | 1,095.8 | 103.1 | 10.63× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,070.0 | 190.0 | 10.89× faster |
| mean | 3 elements | 1,696.5 | 155.0 | 10.95× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,200.0 | 650.0 | 11.08× faster |
| Output reuse: all | 512 × 3, float64 | 5,330.0 | 480.0 | 11.10× faster |
| Output reuse: var | 8 × 3, float64 | 5,260.0 | 440.0 | 11.95× faster |
| random.randint | 3 elements | 2,761.0 | 228.0 | 12.11× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,790.0 | 230.0 | 12.13× faster |
| linspace | 3 elements | 2,426.1 | 198.1 | 12.25× faster |
| unique: return counts | 8 elements | 5,370.0 | 430.0 | 12.49× faster |
| normalize | 3 elements | 1,147.6 | 91.4 | 12.56× faster |
| unique: axis=0, return counts | 512 × 2 | 147,074.9 | 11,620.0 | 12.66× faster |
| unique: axis=0, return index | 512 × 2 | 140,475.0 | 10,890.0 | 12.90× faster |
| 2D vector normalization | pre-existing rows | 1,171.7 | 90.7 | 12.92× faster |
| Arguments: unique equal nan | 8 elements | 5,045.0 | 390.0 | 12.94× faster |
| argwhere | 3 elements | 1,528.3 | 115.8 | 13.20× faster |
| Output reuse: std | 8 × 3, float64 | 6,090.0 | 450.0 | 13.53× faster |
| roll | 3 elements | 4,562.5 | 337.0 | 13.54× faster |
| 3D vector normalization | pre-existing rows | 1,243.5 | 91.7 | 13.56× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 161,540.0 | 11,910.0 | 13.56× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,380.0 | 610.0 | 13.74× faster |
| tile | 3 elements | 2,067.0 | 146.0 | 14.16× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,725.0 | 380.0 | 15.07× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,370.0 | 620.0 | 15.11× faster |
| Arguments: unique options | 8 elements | 9,040.0 | 595.0 | 15.19× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,480.0 | 360.0 | 15.22× faster |
| nanmax | 3 elements, finite/NaN | 1,707.5 | 111.5 | 15.31× faster |
| Array protocol: contains | 3 int64 elements | 1,005.2 | 65.3 | 15.39× faster |
| Arguments: var correction | 8 × 3, float64 | 5,405.0 | 340.0 | 15.90× faster |
| nanmin | 3 elements, finite/NaN | 1,756.5 | 106.5 | 16.49× faster |
| Arguments: std correction | 8 × 3, float64 | 6,155.0 | 350.0 | 17.59× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 215,220.0 | 12,090.0 | 17.80× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,930.0 | 330.0 | 17.97× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,275.0 | 340.0 | 18.46× faster |
| unique | 3 elements | 4,600.0 | 231.8 | 19.84× faster |
| std | 3 elements | 5,207.5 | 217.5 | 23.94× faster |
| unique: axis=0, return index | 8 × 2 | 16,035.0 | 510.0 | 31.44× faster |
| isclose | 3 elements | 8,543.0 | 270.0 | 31.64× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,525.0 | 730.0 | 32.23× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 22,320.0 | 675.0 | 33.07× faster |
| unique: axis=0, return counts | 8 × 2 | 19,235.0 | 550.0 | 34.97× faster |
| allclose | 3 elements | 9,618.0 | 150.5 | 63.91× faster |
| 3D vector cross product | pre-existing rows | 10,993.5 | 98.9 | 111.16× faster |
| cross | 3 elements | 11,090.0 | 94.1 | 117.85× faster |
| Array protocol: repr | 3 int64 elements | 13,758.0 | 113.3 | 121.43× faster |
| coplanar | 4 points | 13,456.5 | 51.5 | 261.29× faster |
| coplanar | 1,024 points | 712,128.9 | 978.5 | 727.78× faster |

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
