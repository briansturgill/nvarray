# nvarray full benchmark (aarch64, linux)

**2026-12-14 18:43 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1988/1997**
Median nvarray vs NumPy: **2.20× faster** · Average nvarray vs NumPy: **3.82× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| float64 **NumPy wins** | scalar 1,024 | 130.0 | 226.0 | 1.74× slower |
| Array method: tolistoftuples **NumPy wins** | 1,024 × 3 float64 | 71,398.0 | 84,459.0 | 1.18× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.0 | 69.0 | 1.05× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 68.0 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 68.0 | 1.03× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.5 | 54.9 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.5 | 68.5 | 1.01× slower |
| Array protocol: len | 3 int64 elements | 53.4 | 53.4 | same speed |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tolist.rows | 1,024 × 3 float64 | 86,756.5 | 86,132.5 | 1.01× faster |
| Array method: tolist | 3 elements | 128.6 | 127.2 | 1.01× faster |
| Array method: tobytes | 1,024 elements | 221.9 | 212.9 | 1.04× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 76,058.5 | 72,228.0 | 1.05× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tolist | 1,024 elements | 16,657.5 | 15,414.0 | 1.08× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 60,701.5 | 55,960.0 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,210.9 | 1,111.2 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.7 | 87.4 | 1.11× faster |
| Arguments: asarray copy | 8 × 3, float64 | 145.0 | 130.0 | 1.12× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,374.4 | 1,225.5 | 1.12× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 800.0 | 1.12× faster |
| Array protocol: reversed | 3 int64 elements | 284.0 | 251.0 | 1.13× faster |
| Output reuse: sqrt | 512 × 3, float64 | 800.0 | 705.0 | 1.13× faster |
| Array method: tolist.rows | 3 × 3 float64 | 223.0 | 194.5 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 6,000.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 2,500.0 | 1.16× faster |
| interp | 1,024 elements | 3,262.0 | 2,806.0 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,550.0 | 1.18× faster |
| Array method: transpose | 1,024 elements | 202.5 | 170.5 | 1.19× faster |
| Array method: transpose | 3 elements | 204.5 | 170.5 | 1.20× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 4,700.0 | 3,900.0 | 1.21× faster |
| fromiter | 1,024 elements | 13,752.5 | 11,338.0 | 1.21× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.5 | 120.5 | 1.22× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 830.0 | 1.22× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 900.0 | 1.22× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,090.0 | 10,709.9 | 1.22× faster |
| zeros | 1,024 elements | 203.3 | 165.5 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,900.0 | 1.23× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 130.0 | 1.23× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,800.0 | 1.24× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 990.0 | 800.0 | 1.24× faster |
| integer remainder | 1,024 elements, int64 | 1,617.1 | 1,295.3 | 1.25× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 3,800.0 | 1.25× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 500.0 | 400.0 | 1.25× faster |
| in-place power | 3 elements | 500.0 | 400.0 | 1.25× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,230.0 | 10,574.9 | 1.25× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 1,020.0 | 1.25× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,005.0 | 800.0 | 1.26× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 12,990.0 | 10,310.0 | 1.26× faster |
| Array method: reshape | 1,024 elements | 168.1 | 133.0 | 1.26× faster |
| Output reuse: isinf | 512 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| multiply | 1,024 elements | 427.0 | 334.7 | 1.28× faster |
| concatenate | 3 elements | 378.5 | 296.0 | 1.28× faster |
| Array method: prod | 1,024 elements | 1,736.0 | 1,356.5 | 1.28× faster |
| Array method: ravel | 1,024 elements | 113.5 | 88.3 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| in-place power | 1,024 elements | 900.0 | 700.0 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 480.0 | 370.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| hypot | 1,024 elements | 4,222.8 | 3,234.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,600.0 | 1.31× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,600.0 | 1.31× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,205.0 | 4,740.0 | 1.31× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 610.0 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| integer mod | 1,024 elements, int64 | 1,710.9 | 1,296.0 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,411.6 | 1,068.9 | 1.32× faster |
| nvarray | 3 elements | 134.6 | 101.6 | 1.32× faster |
| unique | 1,024 elements | 8,277.5 | 6,245.2 | 1.33× faster |
| log | 1,024 elements | 3,595.5 | 2,700.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 900.0 | 1.33× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 750.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| empty | 1,024 elements | 155.1 | 115.7 | 1.34× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,740.2 | 1,297.8 | 1.34× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,585.0 | 2,670.0 | 1.34× faster |
| arange | 1,024 elements | 621.2 | 461.9 | 1.34× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,440.0 | 5,520.0 | 1.35× faster |
| arctan | 1,024 elements | 3,470.0 | 2,571.0 | 1.35× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,910.0 | 1.35× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 510.0 | 1.35× faster |
| Output reuse: log | 512 × 3, float64 | 5,285.0 | 3,900.0 | 1.36× faster |
| divide | 1,024 elements | 456.7 | 336.8 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| log2 | 1,024 elements | 3,604.5 | 2,647.0 | 1.36× faster |
| true divide | 1,024 elements | 458.5 | 336.3 | 1.36× faster |
| add | 1,024 elements | 458.5 | 334.7 | 1.37× faster |
| sign | 1,024 elements | 739.5 | 539.5 | 1.37× faster |
| squeeze | 1 × 3 | 239.5 | 174.5 | 1.37× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| subtract | 1,024 elements | 435.7 | 316.7 | 1.38× faster |
| Array method: ravel | 3 elements | 120.2 | 87.1 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,800.0 | 7,100.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 900.0 | 650.0 | 1.38× faster |
| maximum | 1,024 elements | 457.9 | 327.6 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,500.0 | 1.40× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 1,000.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| count nonzero | 1,024 elements | 506.5 | 361.5 | 1.40× faster |
| flip | 1,024 elements | 350.0 | 249.5 | 1.40× faster |
| flip | 3 elements | 350.5 | 249.5 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 10,000.0 | 7,100.0 | 1.41× faster |
| sqrt out | 512 elements | 480.0 | 340.0 | 1.41× faster |
| atleast 1d | 1,024 elements | 205.0 | 145.0 | 1.41× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,860.0 | 2,020.0 | 1.42× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 355.0 | 250.0 | 1.42× faster |
| sqrt | 1,024 elements | 614.7 | 432.7 | 1.42× faster |
| Output reuse: logical not | 8 × 3, float64 | 320.0 | 225.0 | 1.42× faster |
| concatenate | 1,024 elements | 684.0 | 480.5 | 1.42× faster |
| Arguments: bincount weights | 8 elements | 385.0 | 270.0 | 1.43× faster |
| atleast 1d | 3 elements | 203.5 | 142.5 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 700.0 | 1.43× faster |
| minimum | 1,024 elements | 459.3 | 321.0 | 1.43× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 9,500.0 | 1.43× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,430.0 | 4,490.0 | 1.43× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,550.0 | 1.43× faster |
| Output reuse: radians | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 230.0 | 1.43× faster |
| empty | 3 elements | 124.3 | 86.6 | 1.44× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 550.0 | 1.44× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,150.0 | 800.0 | 1.44× faster |
| zeros | 3 elements | 128.7 | 89.5 | 1.44× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,500.0 | 1.44× faster |
| integer floor divide | 1,024 elements, int64 | 1,245.9 | 865.1 | 1.44× faster |
| array | 3 elements | 218.3 | 151.4 | 1.44× faster |
| nvarray | 1,024 elements | 206.4 | 143.1 | 1.44× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 395.0 | 1.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 900.0 | 1.44× faster |
| logical xor | 1,024 elements | 860.2 | 594.7 | 1.45× faster |
| random.seed | seed value | 1,377.5 | 951.0 | 1.45× faster |
| Arguments: take clip | 512 × 3, float64 | 1,870.0 | 1,290.0 | 1.45× faster |
| var | 3 elements | 4,836.0 | 3,332.0 | 1.45× faster |
| Output reuse: square | 512 × 3, float64 | 495.0 | 340.0 | 1.46× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 650.0 | 1.46× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 540.0 | 1.46× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,250.0 | 1.47× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,670.0 | 1,820.0 | 1.47× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.0 | 620.0 | 1.47× faster |
| arcsin | 1,024 elements | 4,107.0 | 2,796.0 | 1.47× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,500.0 | 1,700.0 | 1.47× faster |
| integer greater | 1,024 elements, int64 | 403.0 | 273.5 | 1.47× faster |
| where(condition): 1d | 8 elements | 310.0 | 210.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| less equal | 1,024 elements | 401.9 | 271.0 | 1.48× faster |
| Output reuse: round | 512 × 3, float64 | 950.0 | 640.0 | 1.48× faster |
| Output reuse: multiply | 512 × 3, float64 | 670.0 | 450.0 | 1.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,510.0 | 1.49× faster |
| operator.floordiv | 1,024 elements | 1,244.2 | 834.2 | 1.49× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 315.0 | 1.49× faster |
| Output reuse: trunc | 512 × 3, float64 | 500.0 | 335.0 | 1.49× faster |
| Arguments: astype dtype | 512 × 3, float64 | 560.0 | 375.0 | 1.49× faster |
| arctan2 | 1,024 elements | 8,389.7 | 5,615.7 | 1.49× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,300.0 | 870.0 | 1.49× faster |
| equal | 1,024 elements | 409.6 | 274.0 | 1.49× faster |
| operator.divmod | 1,024 elements | 1,909.0 | 1,275.2 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 750.0 | 500.0 | 1.50× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 1,000.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: log2 | 8 × 3, float64 | 360.0 | 240.0 | 1.50× faster |
| Output reuse: subtract | 512 × 3, float64 | 675.0 | 450.0 | 1.50× faster |
| integer operator.equal | 1,024 elements, int64 | 414.3 | 275.4 | 1.50× faster |
| isinf | 1,024 elements | 363.5 | 241.5 | 1.51× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 285.0 | 1.51× faster |
| integer divmod | 1,024 elements, int64 | 2,000.6 | 1,325.5 | 1.51× faster |
| iterable | 1,024 elements | 111.0 | 73.5 | 1.51× faster |
| isnan | 1,024 elements | 363.5 | 240.5 | 1.51× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,805.0 | 3,835.0 | 1.51× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,100.0 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Array protocol: unpickle | 3 int64 elements | 2,439.3 | 1,608.6 | 1.52× faster |
| integer less | 1,024 elements, int64 | 397.3 | 262.0 | 1.52× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 455.0 | 1.52× faster |
| Array method: reshape | 3 elements | 172.8 | 113.9 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,800.0 | 2,500.0 | 1.52× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,500.0 | 2,300.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,859.9 | 3,850.0 | 1.52× faster |
| float64 | scalar 3 | 129.5 | 85.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,450.0 | 950.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| integer greater equal | 1,024 elements, int64 | 399.4 | 261.1 | 1.53× faster |
| frombuffer.writable | 3 elements | 184.5 | 120.5 | 1.53× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 320.0 | 1.53× faster |
| var | 1,024 elements | 5,790.5 | 3,781.5 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,840.7 | 1,853.2 | 1.53× faster |
| frombuffer.writable | 1,024 elements | 185.5 | 121.0 | 1.53× faster |
| bincount | 3 elements | 241.0 | 157.0 | 1.54× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 280.0 | 1.54× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,400.0 | 8,700.0 | 1.54× faster |
| integer less equal | 1,024 elements, int64 | 402.4 | 261.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,550.0 | 2,300.0 | 1.54× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 710.0 | 460.0 | 1.54× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 850.0 | 550.0 | 1.55× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,400.0 | 2,200.0 | 1.55× faster |
| Arguments: empty like shape | 8 × 3, float64 | 340.0 | 220.0 | 1.55× faster |
| random.rand | 1,024 elements | 3,866.0 | 2,497.5 | 1.55× faster |
| vecdot | 1,024 elements | 844.5 | 545.0 | 1.55× faster |
| Output reuse: square | 8 × 3, float64 | 310.0 | 200.0 | 1.55× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,000.0 | 5,800.0 | 1.55× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,290.0 | 830.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 360.0 | 1.56× faster |
| less | 1,024 elements | 405.5 | 260.1 | 1.56× faster |
| deg2rad | 3 elements | 214.9 | 137.8 | 1.56× faster |
| Array method: astype | 1,024 elements | 453.9 | 291.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| divmod | 1,024 elements | 5,505.7 | 3,520.8 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,300.0 | 830.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,800.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 700.0 | 1.57× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| power | 3 elements | 263.5 | 167.4 | 1.57× faster |
| greater | 1,024 elements | 408.9 | 259.7 | 1.57× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,265.0 | 3,340.0 | 1.58× faster |
| indices | 32 × 32 | 2,331.0 | 1,477.5 | 1.58× faster |
| radians | 3 elements | 215.9 | 136.8 | 1.58× faster |
| Output reuse: take | 8 × 3, float64 | 1,090.0 | 690.0 | 1.58× faster |
| Output reuse: rint | 512 × 3, float64 | 490.0 | 310.0 | 1.58× faster |
| rad2deg | 3 elements | 215.2 | 136.1 | 1.58× faster |
| integer operator.greater equal | 1,024 elements, int64 | 414.5 | 261.8 | 1.58× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,800.0 | 1.59× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,800.0 | 6,800.0 | 1.59× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| greater equal | 1,024 elements | 410.3 | 258.3 | 1.59× faster |
| degrees | 3 elements | 228.9 | 143.9 | 1.59× faster |
| Output reuse: power | 512 × 3, float64 | 10,670.0 | 6,690.0 | 1.59× faster |
| integer equal | 1,024 elements, int64 | 415.8 | 260.5 | 1.60× faster |
| fmax | 1,024 elements | 443.5 | 277.5 | 1.60× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 7,000.0 | 1.60× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,500.0 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| sin out | 512 elements | 2,240.0 | 1,400.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,520.0 | 4,700.0 | 1.60× faster |
| integer operator.less | 1,024 elements, int64 | 415.9 | 259.9 | 1.60× faster |
| floor divide | 1,024 elements | 4,825.4 | 3,015.3 | 1.60× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,610.0 | 7,245.0 | 1.60× faster |
| remainder | 3 elements | 254.2 | 158.6 | 1.60× faster |
| Array method: copy | 3 elements | 170.1 | 106.1 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 6,050.0 | 1.60× faster |
| subtract | 3 elements | 242.6 | 151.3 | 1.60× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 580.0 | 1.60× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,185.0 | 4,470.0 | 1.61× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,270.0 | 790.0 | 1.61× faster |
| Output reuse: divide | 512 × 3, float64 | 740.0 | 460.0 | 1.61× faster |
| integer operator.less equal | 1,024 elements, int64 | 439.8 | 273.3 | 1.61× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 6,700.0 | 1.61× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,200.0 | 1.61× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,150.0 | 6,900.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,400.0 | 2,100.0 | 1.62× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,250.0 | 2,000.0 | 1.62× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,600.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 240.0 | 1.62× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| Output reuse: arcsin | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| around.decimals | 1,024 elements | 2,250.5 | 1,383.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,500.0 | 2,150.0 | 1.63× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,350.0 | 1.63× faster |
| Array method: flatten | 3 elements | 175.0 | 107.1 | 1.63× faster |
| add | 3 elements | 245.3 | 150.1 | 1.63× faster |
| fromiter | 3 elements | 431.5 | 264.0 | 1.63× faster |
| round.decimals | 1,024 elements | 2,275.5 | 1,391.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,650.0 | 1.64× faster |
| Arguments: empty like shape | 512 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| pow | 1,024 elements | 6,810.4 | 4,154.2 | 1.64× faster |
| Array method: flatten | 1,024 elements | 321.4 | 196.0 | 1.64× faster |
| Array method: all | 1,024 elements | 788.5 | 480.5 | 1.64× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,400.0 | 1.64× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 395.0 | 240.0 | 1.65× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,700.0 | 1.65× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,600.0 | 3,400.0 | 1.65× faster |
| multiply | 3 elements | 243.9 | 148.0 | 1.65× faster |
| Arguments: take clip | 8 × 3, float64 | 800.0 | 485.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 2,000.0 | 1.65× faster |
| pow | 3 elements | 264.2 | 160.0 | 1.65× faster |
| fmin | 1,024 elements | 453.5 | 274.5 | 1.65× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,329.9 | 4,435.0 | 1.65× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 290.0 | 1.66× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,050.0 | 1.66× faster |
| integer not equal | 1,024 elements, int64 | 437.2 | 262.7 | 1.66× faster |
| log1p | 1,024 elements | 4,980.5 | 2,992.0 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,500.0 | 1.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 5,700.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 300.0 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,100.0 | 7,250.0 | 1.67× faster |
| mod | 3 elements | 268.3 | 160.7 | 1.67× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,200.0 | 7,300.0 | 1.67× faster |
| integer operator.greater | 1,024 elements, int64 | 440.9 | 263.8 | 1.67× faster |
| mod | 1,024 elements | 4,890.6 | 2,923.4 | 1.67× faster |
| operator.left shift | 1,024 elements | 527.6 | 315.3 | 1.67× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 340.0 | 1.68× faster |
| Output reuse: logical not | 512 × 3, float64 | 990.0 | 590.0 | 1.68× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,350.0 | 1,400.0 | 1.68× faster |
| Output reuse: log10 | 8 × 3, float64 | 420.0 | 250.0 | 1.68× faster |
| bitwise xor | 1,024 elements | 484.9 | 288.5 | 1.68× faster |
| iterable | 3 elements | 116.0 | 69.0 | 1.68× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 370.0 | 220.0 | 1.68× faster |
| 3D vector component-wise multiplication | pre-existing rows | 264.3 | 157.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,600.0 | 5,700.0 | 1.68× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 480.6 | 284.8 | 1.69× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 481.9 | 285.5 | 1.69× faster |
| copysign | 3 elements | 258.5 | 153.0 | 1.69× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,555.0 | 920.0 | 1.69× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 650.0 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 880.0 | 520.0 | 1.69× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 6,900.0 | 1.70× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| not equal | 1,024 elements | 441.1 | 259.7 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 850.0 | 500.0 | 1.70× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,700.0 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 5,700.0 | 1.70× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 630.0 | 370.0 | 1.70× faster |
| Array method: copy | 1,024 elements | 335.0 | 196.7 | 1.70× faster |
| Output reuse: negative | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 170.0 | 1.71× faster |
| remainder | 1,024 elements | 5,053.5 | 2,959.1 | 1.71× faster |
| bitwise or | 1,024 elements | 511.6 | 299.5 | 1.71× faster |
| Output reuse: log1p | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| power | 1,024 elements | 7,175.7 | 4,193.4 | 1.71× faster |
| trunc | 3 elements | 240.5 | 140.5 | 1.71× faster |
| integer subtract | 1,024 elements, int64 | 477.4 | 278.7 | 1.71× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 700.0 | 1.71× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,940.0 | 1,130.0 | 1.72× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 10,850.0 | 6,300.0 | 1.72× faster |
| sin out | 8 elements | 310.0 | 180.0 | 1.72× faster |
| array split | 1,024 elements | 4,456.5 | 2,585.0 | 1.72× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 2,900.0 | 1.72× faster |
| fabs | 3 elements | 239.0 | 138.5 | 1.73× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| operator.xor | 1,024 elements | 491.1 | 284.3 | 1.73× faster |
| fmin.different | 1,024 elements | 419.0 | 242.5 | 1.73× faster |
| integer multiply | 1,024 elements, int64 | 618.6 | 357.7 | 1.73× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,900.0 | 6,300.0 | 1.73× faster |
| prod | 1,024 elements | 2,365.0 | 1,366.0 | 1.73× faster |
| integer operator.not equal | 1,024 elements, int64 | 453.5 | 261.8 | 1.73× faster |
| 2D vector component-wise multiplication | pre-existing rows | 263.7 | 152.0 | 1.73× faster |
| integer operator.subtract | 1,024 elements, int64 | 485.7 | 279.8 | 1.74× faster |
| signbit | 1,024 elements | 332.0 | 191.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 6,500.0 | 1.74× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 12,000.0 | 6,900.0 | 1.74× faster |
| ceil | 1,024 elements | 374.1 | 215.1 | 1.74× faster |
| 2D vector subtraction | pre-existing rows | 263.4 | 151.3 | 1.74× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 540.0 | 310.0 | 1.74× faster |
| take | 1,024 elements | 1,377.5 | 790.5 | 1.74× faster |
| Output reuse: maximum | 512 × 3, float64 | 890.0 | 510.0 | 1.75× faster |
| logical xor | 3 elements | 248.1 | 141.8 | 1.75× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| sqrt out | 8 elements | 280.0 | 160.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,200.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| right shift | 1,024 elements | 550.5 | 314.5 | 1.75× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 5,300.0 | 1.75× faster |
| square | 3 elements | 240.5 | 137.0 | 1.76× faster |
| bitwise and | 1,024 elements | 515.0 | 293.1 | 1.76× faster |
| left shift | 1,024 elements | 526.0 | 298.8 | 1.76× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 3,310.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,700.0 | 2,100.0 | 1.76× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,700.0 | 2,100.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| isfinite | 1,024 elements | 362.0 | 205.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 3D vector subtraction | pre-existing rows | 263.7 | 149.2 | 1.77× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,900.0 | 5,600.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 16,260.0 | 9,190.0 | 1.77× faster |
| Output reuse: less | 512 × 3, float64 | 620.0 | 350.0 | 1.77× faster |
| fmin | 3 elements | 265.0 | 149.5 | 1.77× faster |
| 3D vector addition | pre-existing rows | 265.6 | 149.8 | 1.77× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,400.0 | 5,300.0 | 1.77× faster |
| Output reuse: tan | 512 × 3, float64 | 5,805.0 | 3,270.0 | 1.78× faster |
| integer equal | 3 elements, int64 | 246.5 | 138.8 | 1.78× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,340.0 | 4,130.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| Output reuse: trunc | 8 × 3, float64 | 320.0 | 180.0 | 1.78× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 315.0 | 1.78× faster |
| integer minimum | 1,024 elements, int64 | 451.6 | 253.8 | 1.78× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 6,800.0 | 1.78× faster |
| atleast 2d | 1,024 elements | 383.5 | 215.0 | 1.78× faster |
| square | 1,024 elements | 390.0 | 218.5 | 1.78× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 5,600.0 | 1.79× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,250.0 | 700.0 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 635.1 | 355.5 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| Output reuse: clip | 512 × 3, float64 | 1,855.0 | 1,035.0 | 1.79× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 5,300.0 | 1.79× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 224.2 | 125.0 | 1.79× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,199.9 | 2,340.5 | 1.79× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,800.0 | 5,450.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,800.0 | 1,000.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,500.0 | 1.80× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 450.0 | 1.80× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,050.0 | 2,800.0 | 1.80× faster |
| floor divide | 3 elements | 267.5 | 148.2 | 1.80× faster |
| rint | 1,024 elements | 378.5 | 209.5 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| exp | 1,024 elements | 3,205.0 | 1,769.5 | 1.81× faster |
| arctan | 3 elements | 236.0 | 130.0 | 1.82× faster |
| operator.right shift | 1,024 elements | 603.7 | 332.1 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| trunc | 1,024 elements | 417.0 | 229.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| Output reuse: sign | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| Output reuse: greater | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| Output reuse: greater equal | 512 × 3, float64 | 640.0 | 350.0 | 1.83× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 3,010.0 | 1.83× faster |
| 2D vector addition | pre-existing rows | 277.7 | 151.7 | 1.83× faster |
| integer pow | 1,024 elements, int64 | 1,487.9 | 812.1 | 1.83× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,100.0 | 600.0 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,300.0 | 1,800.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| Output reuse: sin | 8 × 3, float64 | 385.0 | 210.0 | 1.83× faster |
| Output reuse: floor divide | 8 × 3, float64 | 550.0 | 300.0 | 1.83× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 900.0 | 490.0 | 1.84× faster |
| floor | 1,024 elements | 372.9 | 202.9 | 1.84× faster |
| integer maximum | 1,024 elements, int64 | 440.4 | 239.6 | 1.84× faster |
| fmax | 3 elements | 284.0 | 154.5 | 1.84× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 310.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,250.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D where with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, reversed | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| unique: return counts | 512 elements | 7,185.0 | 3,890.0 | 1.85× faster |
| true divide | 3 elements | 248.3 | 134.4 | 1.85× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 465.0 | 1.85× faster |
| linalg.norm | 1,024 elements | 1,179.4 | 637.6 | 1.85× faster |
| ndim | 3 elements | 161.0 | 87.0 | 1.85× faster |
| integer divmod | 3 elements, int64 | 565.8 | 305.7 | 1.85× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,700.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,150.0 | 1,700.0 | 1.85× faster |
| diagonal | 1 × 3 | 525.0 | 283.0 | 1.86× faster |
| ndim | 1,024 elements | 160.5 | 86.5 | 1.86× faster |
| integer negative | 1,024 elements, int64 | 368.9 | 198.7 | 1.86× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| Arguments: astype dtype | 8 × 3, float64 | 260.0 | 140.0 | 1.86× faster |
| diagonal | 32 × 32 | 522.5 | 280.5 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| divide | 3 elements | 237.0 | 127.1 | 1.86× faster |
| log10 | 3 elements | 241.5 | 129.5 | 1.86× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 750.0 | 1.87× faster |
| expm1 | 3 elements | 245.5 | 131.5 | 1.87× faster |
| arange | 3 elements | 269.1 | 144.1 | 1.87× faster |
| logical and | 1,024 elements | 794.8 | 425.4 | 1.87× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 3,130.0 | 1.87× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 460.0 | 1.87× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,970.0 | 16,030.0 | 1.87× faster |
| exp | 3 elements | 241.5 | 129.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,600.0 | 5,650.0 | 1.88× faster |
| log | 3 elements | 245.0 | 130.5 | 1.88× faster |
| Output reuse: signbit | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| Output reuse: power | 8 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| log2 | 3 elements | 241.5 | 128.5 | 1.88× faster |
| array split | 3 elements | 3,817.5 | 2,030.5 | 1.88× faster |
| split | 1,024 elements | 4,975.5 | 2,645.0 | 1.88× faster |
| frombuffer | 3 elements | 222.0 | 118.0 | 1.88× faster |
| frombuffer | 1,024 elements | 222.0 | 118.0 | 1.88× faster |
| log10 | 1,024 elements | 5,256.0 | 2,793.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 330.0 | 175.0 | 1.89× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,000.0 | 5,300.0 | 1.89× faster |
| empty like | 3 elements | 208.5 | 110.5 | 1.89× faster |
| in-place floor divide | 1,024 elements | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 270.0 | 1.89× faster |
| Output reuse: right shift | 8 × 3, int64 | 510.0 | 270.0 | 1.89× faster |
| arcsin | 3 elements | 242.0 | 128.0 | 1.89× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 7,000.0 | 3,700.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,550.0 | 1.89× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,300.0 | 2,800.0 | 1.89× faster |
| rint | 3 elements | 235.0 | 124.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,000.0 | 5,800.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,000.0 | 5,800.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,150.0 | 5,350.0 | 1.90× faster |
| bincount | 1,024 elements | 1,244.5 | 654.0 | 1.90× faster |
| Output reuse: tan | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| random.uniform | 1,024 elements | 4,839.5 | 2,539.5 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| atleast 2d | 3 elements | 401.0 | 210.0 | 1.91× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,280.0 | 670.0 | 1.91× faster |
| log1p | 3 elements | 245.5 | 128.5 | 1.91× faster |
| integer true divide | 1,024 elements, int64 | 1,212.4 | 634.5 | 1.91× faster |
| logical or | 1,024 elements | 798.6 | 417.5 | 1.91× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 5,800.0 | 1.91× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,580.0 | 3,960.0 | 1.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,650.0 | 6,600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D operator addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| logical or | 3 elements | 250.4 | 130.2 | 1.92× faster |
| integer power | 1,024 elements, int64 | 1,485.1 | 771.9 | 1.92× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,230.0 | 15,180.0 | 1.93× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 410.0 | 1.93× faster |
| integer operator.negative | 1,024 elements, int64 | 379.2 | 196.7 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,400.0 | 2,800.0 | 1.93× faster |
| Output reuse: arccos | 8 × 3, float64 | 405.0 | 210.0 | 1.93× faster |
| Output reuse: remainder | 8 × 3, float64 | 540.0 | 280.0 | 1.93× faster |
| integer power | 3 elements, int64 | 239.6 | 124.2 | 1.93× faster |
| 2D vector component-wise division | pre-existing rows | 257.7 | 133.5 | 1.93× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 5,900.0 | 1.93× faster |
| operator.divmod | 3 elements | 598.6 | 309.7 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: floor | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: ceil | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: rint | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isnan | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| interp.periodic | 1,024 elements | 24,666.0 | 12,721.5 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,225.2 | 631.7 | 1.94× faster |
| Array method: astype | 3 elements | 222.3 | 114.6 | 1.94× faster |
| integer operator.add | 1,024 elements, int64 | 487.3 | 251.0 | 1.94× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 381.5 | 196.5 | 1.94× faster |
| expm1 | 1,024 elements | 3,822.0 | 1,968.0 | 1.94× faster |
| abs | 1,024 elements | 367.2 | 188.8 | 1.94× faster |
| right shift | 3 elements | 241.9 | 124.3 | 1.95× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 11,100.0 | 5,700.0 | 1.95× faster |
| Output reuse: cos | 8 × 3, float64 | 390.0 | 200.0 | 1.95× faster |
| logical not | 1,024 elements | 672.7 | 344.3 | 1.95× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,900.0 | 6,600.0 | 1.95× faster |
| copy | 1,024 elements | 465.0 | 237.5 | 1.96× faster |
| integer operator.power | 1,024 elements, int64 | 1,511.0 | 771.2 | 1.96× faster |
| hypot | 3 elements | 244.2 | 124.6 | 1.96× faster |
| 3D vector component-wise division | pre-existing rows | 259.9 | 132.5 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,600.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 119.0 | 1.96× faster |
| logical and | 3 elements | 263.1 | 134.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,800.0 | 5,500.0 | 1.96× faster |
| column stack | 1,024 elements | 1,648.5 | 838.5 | 1.97× faster |
| integer divide | 1,024 elements, int64 | 1,287.3 | 654.6 | 1.97× faster |
| integer floor divide | 3 elements, int64 | 238.2 | 121.0 | 1.97× faster |
| sinh | 3 elements | 251.0 | 127.5 | 1.97× faster |
| normalize | 1,024 elements | 1,846.9 | 934.7 | 1.98× faster |
| maximum | 3 elements | 257.1 | 130.0 | 1.98× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,920.0 | 970.0 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,360.0 | 4,220.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 580.0 | 1.98× faster |
| bitwise or | 3 elements | 241.0 | 121.4 | 1.99× faster |
| Array method: min | 1,024 elements | 486.5 | 244.5 | 1.99× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,800.0 | 900.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,350.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,900.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,450.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 400.0 | 2.00× faster |
| minimum | 3 elements | 261.0 | 130.5 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: fmax | 512 × 3, float64 | 880.0 | 440.0 | 2.00× faster |
| integer pow | 3 elements, int64 | 240.3 | 120.1 | 2.00× faster |
| arctan2 | 3 elements | 256.7 | 128.2 | 2.00× faster |
| ceil | 3 elements | 218.4 | 109.0 | 2.00× faster |
| signbit | 3 elements | 236.0 | 117.5 | 2.01× faster |
| arcsinh | 3 elements | 258.5 | 128.5 | 2.01× faster |
| negative | 1,024 elements | 399.3 | 198.4 | 2.01× faster |
| integer greater | 3 elements, int64 | 242.2 | 120.2 | 2.01× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,900.0 | 5,900.0 | 2.02× faster |
| Array method: max | 1,024 elements | 492.8 | 244.3 | 2.02× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,030.0 | 510.0 | 2.02× faster |
| floor | 3 elements | 218.4 | 108.1 | 2.02× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,425.0 | 1,200.0 | 2.02× faster |
| Output reuse: fmin | 512 × 3, float64 | 890.0 | 440.0 | 2.02× faster |
| Output reuse: take | 512 × 3, float64 | 2,065.0 | 1,020.0 | 2.02× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,250.0 | 1,600.0 | 2.03× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 650.0 | 320.0 | 2.03× faster |
| integer less | 3 elements, int64 | 244.2 | 120.2 | 2.03× faster |
| isinf | 3 elements | 241.0 | 118.5 | 2.03× faster |
| isnan | 3 elements | 242.5 | 119.0 | 2.04× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,020.0 | 15,220.0 | 2.04× faster |
| fmin.different | 3 elements | 240.5 | 118.0 | 2.04× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,490.0 | 730.0 | 2.04× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,250.0 | 2.04× faster |
| less | 3 elements | 254.0 | 124.2 | 2.05× faster |
| integer not equal | 3 elements, int64 | 244.9 | 119.7 | 2.05× faster |
| copy | 3 elements | 305.0 | 149.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,300.0 | 2,100.0 | 2.05× faster |
| integer subtract | 3 elements, int64 | 243.7 | 118.8 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,900.0 | 1,900.0 | 2.05× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,600.0 | 5,650.0 | 2.05× faster |
| less equal | 3 elements | 249.5 | 121.3 | 2.06× faster |
| not equal | 3 elements | 260.5 | 126.5 | 2.06× faster |
| integer greater equal | 3 elements, int64 | 246.1 | 119.5 | 2.06× faster |
| left shift | 3 elements | 257.1 | 124.8 | 2.06× faster |
| Output reuse: not equal | 512 × 3, float64 | 680.0 | 330.0 | 2.06× faster |
| equal | 3 elements | 252.7 | 122.6 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 3,813.6 | 1,849.8 | 2.06× faster |
| integer add | 3 elements, int64 | 241.1 | 116.9 | 2.06× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,600.0 | 2.06× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,300.0 | 1,600.0 | 2.06× faster |
| arccos | 3 elements | 220.6 | 106.9 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,500.0 | 2.07× faster |
| integer mod | 3 elements, int64 | 241.4 | 116.7 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,800.0 | 2.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,800.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 5,600.0 | 2.07× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,220.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,700.0 | 1,300.0 | 2.08× faster |
| integer less equal | 3 elements, int64 | 249.7 | 120.0 | 2.08× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,530.0 | 735.0 | 2.08× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,250.0 | 600.0 | 2.08× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 5,600.0 | 2.09× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| absolute | 1,024 elements | 391.5 | 187.2 | 2.09× faster |
| integer add | 1,024 elements, int64 | 497.0 | 237.5 | 2.09× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,350.0 | 1,600.0 | 2.09× faster |
| isfinite | 3 elements | 248.5 | 118.5 | 2.10× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,050.0 | 500.0 | 2.10× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 420.0 | 200.0 | 2.10× faster |
| cos | 3 elements | 230.6 | 109.5 | 2.11× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,800.0 | 2.11× faster |
| integer minimum | 3 elements, int64 | 245.1 | 116.2 | 2.11× faster |
| sqrt | 3 elements | 212.5 | 100.7 | 2.11× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 350.0 | 2.11× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,700.0 | 2.12× faster |
| sin | 3 elements | 220.1 | 103.8 | 2.12× faster |
| bitwise xor | 3 elements | 253.1 | 119.3 | 2.12× faster |
| bitwise and | 3 elements | 253.6 | 119.5 | 2.12× faster |
| sign | 3 elements | 220.3 | 103.8 | 2.12× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 1,600.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,600.0 | 2.12× faster |
| empty like | 1,024 elements | 236.0 | 111.0 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,550.0 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,700.0 | 2,200.0 | 2.14× faster |
| integer operator.less | 3 elements, int64 | 269.2 | 125.7 | 2.14× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| Output reuse: subtract | 8 × 3, float64 | 450.0 | 210.0 | 2.14× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,115.0 | 520.0 | 2.14× faster |
| positive | 3 elements | 223.0 | 104.0 | 2.14× faster |
| Output reuse: stack | 512 × 3, float64 | 4,740.0 | 2,210.0 | 2.14× faster |
| split | 3 elements | 4,492.5 | 2,089.0 | 2.15× faster |
| integer remainder | 3 elements, int64 | 254.5 | 118.3 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 410.0 | 190.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,250.0 | 2.16× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,250.0 | 2.16× faster |
| isscalar | 3 elements | 539.0 | 249.5 | 2.16× faster |
| integer multiply | 3 elements, int64 | 243.4 | 112.5 | 2.16× faster |
| tan | 1,024 elements | 4,419.1 | 2,040.8 | 2.17× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,200.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| integer operator.greater equal | 3 elements, int64 | 265.6 | 122.2 | 2.17× faster |
| bitwise invert | 3 elements | 215.4 | 99.1 | 2.17× faster |
| bitwise not | 3 elements | 215.4 | 99.1 | 2.17× faster |
| 2D vector absolute value | pre-existing rows | 217.0 | 99.8 | 2.17× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 5,700.0 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,800.0 | 4,500.0 | 2.18× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,200.0 | 550.0 | 2.18× faster |
| logical not | 3 elements | 218.8 | 100.1 | 2.19× faster |
| integer operator.equal | 3 elements, int64 | 263.4 | 120.3 | 2.19× faster |
| Output reuse: divide | 8 × 3, float64 | 460.0 | 210.0 | 2.19× faster |
| isscalar | 1,024 elements | 537.5 | 245.0 | 2.19× faster |
| integer positive | 3 elements, int64 | 228.7 | 104.2 | 2.19× faster |
| size | 3 elements | 201.0 | 91.5 | 2.20× faster |
| integer maximum | 3 elements, int64 | 244.4 | 111.2 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| greater equal | 3 elements | 270.4 | 122.8 | 2.20× faster |
| operator.floordiv | 3 elements | 276.7 | 125.6 | 2.20× faster |
| integer negative | 3 elements, int64 | 218.4 | 98.9 | 2.21× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,150.0 | 5,500.0 | 2.21× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,790.0 | 1,260.0 | 2.21× faster |
| absolute | 3 elements | 218.4 | 98.3 | 2.22× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 450.0 | 2.22× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,700.0 | 5,700.0 | 2.23× faster |
| integer operator.power | 3 elements, int64 | 278.2 | 124.8 | 2.23× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 5,450.0 | 2.23× faster |
| integer operator.less equal | 3 elements, int64 | 266.9 | 119.7 | 2.23× faster |
| invert | 3 elements | 221.5 | 99.3 | 2.23× faster |
| operator.right shift | 3 elements | 278.4 | 124.8 | 2.23× faster |
| tan | 3 elements | 230.5 | 103.3 | 2.23× faster |
| integer abs | 3 elements, int64 | 215.7 | 96.6 | 2.23× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,200.0 | 2.24× faster |
| Output reuse: add | 8 × 3, float64 | 470.0 | 210.0 | 2.24× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 34,029.9 | 15,180.0 | 2.24× faster |
| Output reuse: multiply | 8 × 3, float64 | 460.0 | 205.0 | 2.24× faster |
| copysign | 1,024 elements | 698.0 | 311.0 | 2.24× faster |
| operator.left shift | 3 elements | 268.8 | 119.5 | 2.25× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,700.0 | 5,200.0 | 2.25× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| Output reuse: minimum | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,750.0 | 5,200.0 | 2.26× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,500.0 | 2.27× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,400.0 | 1,500.0 | 2.27× faster |
| integer operator.greater | 3 elements, int64 | 276.8 | 122.1 | 2.27× faster |
| integer abs | 1,024 elements, int64 | 456.7 | 201.3 | 2.27× faster |
| integer operator.bitwise or | 3 elements, int64 | 270.7 | 119.3 | 2.27× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,100.0 | 2.27× faster |
| integer operator.subtract | 3 elements, int64 | 265.4 | 116.7 | 2.27× faster |
| integer operator.remainder | 3 elements, int64 | 275.7 | 121.0 | 2.28× faster |
| integer operator.add | 3 elements, int64 | 263.0 | 115.1 | 2.28× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,200.0 | 1,400.0 | 2.29× faster |
| in-place bitwise xor | 3 elements | 800.0 | 350.0 | 2.29× faster |
| vstack | 1,024 elements | 1,609.5 | 701.0 | 2.30× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,350.0 | 2.30× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,240.0 | 540.0 | 2.30× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,080.0 | 470.0 | 2.30× faster |
| integer absolute | 3 elements, int64 | 219.4 | 95.4 | 2.30× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 1,000.0 | 2.30× faster |
| column stack | 3 elements | 1,129.0 | 490.0 | 2.30× faster |
| Output reuse: hypot | 8 × 3, float64 | 530.0 | 230.0 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,150.0 | 4,400.0 | 2.31× faster |
| greater | 3 elements | 283.8 | 122.7 | 2.31× faster |
| abs | 3 elements | 218.9 | 94.5 | 2.32× faster |
| integer positive | 1,024 elements, int64 | 460.3 | 198.7 | 2.32× faster |
| negative | 3 elements | 228.5 | 98.5 | 2.32× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,550.0 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 465.0 | 200.0 | 2.33× faster |
| integer operator.multiply | 3 elements, int64 | 264.9 | 113.8 | 2.33× faster |
| integer operator.negative | 3 elements, int64 | 237.6 | 102.0 | 2.33× faster |
| integer operator.not equal | 3 elements, int64 | 279.8 | 120.0 | 2.33× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| unravel index | 3 elements | 501.0 | 214.5 | 2.34× faster |
| 2D vector unary plus | pre-existing rows | 234.6 | 100.4 | 2.34× faster |
| integer operator.absolute | 3 elements, int64 | 232.8 | 99.5 | 2.34× faster |
| operator.xor | 3 elements | 284.6 | 121.3 | 2.35× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,700.0 | 2,000.0 | 2.35× faster |
| bitwise invert | 1,024 elements | 444.1 | 188.8 | 2.35× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,200.0 | 2.36× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,650.0 | 700.0 | 2.36× faster |
| integer absolute | 1,024 elements, int64 | 446.5 | 189.3 | 2.36× faster |
| Output reuse: fmin | 8 × 3, float64 | 460.0 | 195.0 | 2.36× faster |
| invert | 1,024 elements | 445.7 | 188.5 | 2.36× faster |
| bitwise not | 1,024 elements | 468.2 | 197.9 | 2.37× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,900.0 | 2.37× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,540.0 | 1,490.0 | 2.38× faster |
| result type | 1,024 elements | 164.8 | 69.1 | 2.38× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,670.0 | 3,215.0 | 2.39× faster |
| integer operator.bitwise and | 3 elements, int64 | 281.6 | 117.8 | 2.39× faster |
| integer operator.positive | 3 elements, int64 | 244.9 | 102.4 | 2.39× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| integer operator.invert | 3 elements, int64 | 235.6 | 98.1 | 2.40× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,000.0 | 830.0 | 2.41× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,390.0 | 990.0 | 2.41× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,200.0 | 2.42× faster |
| result type | 3 elements | 167.1 | 69.1 | 2.42× faster |
| Output reuse: fmax | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| Output reuse: copysign | 8 × 3, float64 | 460.0 | 190.0 | 2.42× faster |
| 3D vector absolute value | pre-existing rows | 229.7 | 94.8 | 2.42× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,700.0 | 700.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| integer operator.positive | 1,024 elements, int64 | 456.0 | 187.6 | 2.43× faster |
| sin | 1,024 elements | 4,128.9 | 1,697.8 | 2.43× faster |
| searchsorted | 1,024 elements | 9,147.5 | 3,754.0 | 2.44× faster |
| full | 1,024 elements | 710.5 | 291.5 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,400.0 | 1,800.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,100.0 | 450.0 | 2.44× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,540.0 | 630.0 | 2.44× faster |
| repeat | 1,024 elements | 1,856.0 | 758.0 | 2.45× faster |
| Array method: prod | 3 elements | 450.0 | 183.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,100.0 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,155.0 | 470.0 | 2.46× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,300.0 | 2.46× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 490.0 | 2.47× faster |
| Output reuse: not equal | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| Output reuse: greater | 8 × 3, float64 | 470.0 | 190.0 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| unravel index | 1,024 elements | 1,794.5 | 724.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,150.0 | 4,900.0 | 2.48× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| integer operator.absolute | 1,024 elements, int64 | 457.1 | 184.0 | 2.48× faster |
| Array method: max | 3 elements | 367.0 | 147.7 | 2.48× faster |
| 3D vector unary plus | pre-existing rows | 244.7 | 98.4 | 2.49× faster |
| array equiv | 1,024 elements | 1,265.0 | 507.5 | 2.49× faster |
| arcsinh | 1,024 elements | 6,853.5 | 2,743.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,250.0 | 900.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,600.0 | 640.0 | 2.50× faster |
| Arguments: unique equal nan | 512 elements | 6,940.0 | 2,775.0 | 2.50× faster |
| nonzero | 3 elements | 411.5 | 164.5 | 2.50× faster |
| diag | 32 elements | 953.5 | 381.0 | 2.50× faster |
| 2D vector negation | pre-existing rows | 246.9 | 98.3 | 2.51× faster |
| integer operator.invert | 1,024 elements, int64 | 470.7 | 186.9 | 2.52× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,350.0 | 4,900.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,600.0 | 4,200.0 | 2.52× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,600.0 | 3,800.0 | 2.53× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,600.0 | 3,800.0 | 2.53× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 480.0 | 190.0 | 2.53× faster |
| Array method: min | 3 elements | 377.7 | 149.2 | 2.53× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 11,900.0 | 4,700.0 | 2.53× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 300.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 330.0 | 2.55× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,110.0 | 435.0 | 2.55× faster |
| vstack | 3 elements | 1,261.5 | 494.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| Output reuse: less | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: less equal | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| Output reuse: greater equal | 8 × 3, float64 | 460.0 | 180.0 | 2.56× faster |
| cos | 1,024 elements | 4,194.8 | 1,640.6 | 2.56× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,150.0 | 4,750.0 | 2.56× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,100.0 | 430.0 | 2.56× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,580.0 | 1,395.0 | 2.57× faster |
| bool | scalar 1,024 | 185.0 | 72.0 | 2.57× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 755.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,940.0 | 1,530.0 | 2.58× faster |
| where(condition): 2d | 512 × 2 | 4,130.0 | 1,600.0 | 2.58× faster |
| round.decimals | 3 elements | 1,681.0 | 651.0 | 2.58× faster |
| diag | 3 elements | 753.0 | 291.5 | 2.58× faster |
| variable-count repeat | 512 elements, float64, reversed | 11,150.0 | 4,300.0 | 2.59× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,600.0 | 1,000.0 | 2.60× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,160.0 | 830.0 | 2.60× faster |
| around.decimals | 3 elements | 1,712.5 | 658.0 | 2.60× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,700.0 | 4,100.0 | 2.61× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 4,100.0 | 2.61× faster |
| Output reuse: equal | 8 × 3, float64 | 470.0 | 180.0 | 2.61× faster |
| bool | scalar 3 | 185.5 | 71.0 | 2.61× faster |
| array equal | 1,024 elements | 1,089.0 | 416.5 | 2.61× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| ones | 1,024 elements | 785.9 | 300.2 | 2.62× faster |
| shape | 1,024 elements | 182.0 | 69.5 | 2.62× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,255.0 | 860.0 | 2.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,200.0 | 1,600.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| reshape | 1,024 elements | 507.5 | 193.0 | 2.63× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,800.0 | 4,100.0 | 2.63× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 3 elements | 182.0 | 69.0 | 2.64× faster |
| variable-count repeat | 512 elements, int64, reversed | 11,100.0 | 4,200.0 | 2.64× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,200.0 | 2.64× faster |
| Output reuse: positive | 512 × 3, float64 | 820.0 | 310.0 | 2.65× faster |
| 3D vector negation | pre-existing rows | 248.0 | 93.7 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,100.0 | 2,300.0 | 2.65× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,830.0 | 690.0 | 2.65× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,175.0 | 820.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,450.0 | 1,300.0 | 2.65× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,115.0 | 420.0 | 2.65× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,845.0 | 690.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 5,900.0 | 2,200.0 | 2.68× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 630.0 | 2.68× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 4,200.0 | 2.69× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| arccos | 1,024 elements | 4,280.9 | 1,577.1 | 2.71× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 4,050.0 | 2.74× faster |
| divmod | 3 elements | 541.1 | 197.6 | 2.74× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,550.0 | 2.74× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: reshape copy | 8 × 3, float64 | 800.0 | 290.0 | 2.76× faster |
| Output reuse: sum | 512 × 3, float64 | 4,970.0 | 1,800.0 | 2.76× faster |
| outer | 1,024 elements | 6,457.5 | 2,337.0 | 2.76× faster |
| transpose | 16 × 64 | 330.5 | 119.5 | 2.77× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 13,000.0 | 4,700.0 | 2.77× faster |
| sinh | 1,024 elements | 6,439.5 | 2,327.0 | 2.77× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 307.5 | 111.0 | 2.77× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 4,000.0 | 2.77× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,950.0 | 700.0 | 2.79× faster |
| eye | 2 × 2 | 793.0 | 283.5 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,000.0 | 2.80× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,000.0 | 2.80× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,530.0 | 545.0 | 2.81× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 5,500.0 | 2.82× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,170.0 | 415.0 | 2.82× faster |
| array equiv | 3 elements | 1,051.5 | 372.5 | 2.82× faster |
| Arguments: index range | 512 × 3, float64 | 17,925.0 | 6,350.0 | 2.82× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,550.0 | 900.0 | 2.83× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,190.0 | 420.0 | 2.83× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,350.0 | 2.84× faster |
| Output reuse: clip | 8 × 3, float64 | 1,450.0 | 510.0 | 2.84× faster |
| Array method: any | 3 elements | 782.5 | 274.5 | 2.85× faster |
| Arguments: interp period | 512 elements | 9,495.0 | 3,325.0 | 2.86× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 4,000.0 | 1,400.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,100.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,200.0 | 2.86× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,000.0 | 700.0 | 2.86× faster |
| all | 1,024 elements | 1,291.2 | 450.9 | 2.86× faster |
| count nonzero | 3 elements | 222.0 | 77.5 | 2.86× faster |
| sort | 3 elements, non-monotonic | 559.5 | 195.0 | 2.87× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 780.0 | 2.87× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,300.0 | 800.0 | 2.88× faster |
| stack | 1,024 elements | 1,853.8 | 644.4 | 2.88× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,200.0 | 2,500.0 | 2.88× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,450.0 | 850.0 | 2.88× faster |
| eye | 32 × 32 | 1,064.5 | 369.0 | 2.88× faster |
| full like | 1,024 elements | 915.0 | 317.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| diff | 1,024 elements | 1,617.0 | 558.5 | 2.90× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,000.0 | 2.90× faster |
| nonzero | 1,024 elements | 2,284.5 | 785.5 | 2.91× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,200.0 | 2.91× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 5,500.0 | 2.91× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,000.0 | 5,150.0 | 2.91× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,700.0 | 2,300.0 | 2.91× faster |
| Output reuse: std | 512 × 3, float64 | 14,975.0 | 5,140.0 | 2.91× faster |
| nanmax | 1,024 elements, finite/NaN | 1,795.5 | 615.0 | 2.92× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,000.0 | 6,500.0 | 2.92× faster |
| nanmin | 1,024 elements, finite/NaN | 1,800.0 | 615.5 | 2.92× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,050.0 | 700.0 | 2.93× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,300.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,800.0 | 5,000.0 | 2.96× faster |
| Array protocol: iter | 3 int64 elements | 442.0 | 148.7 | 2.97× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 392.3 | 131.5 | 2.98× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,850.0 | 950.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,300.0 | 2,100.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| squared distance | 1,024 elements | 1,317.4 | 435.7 | 3.02× faster |
| array equal | 3 elements | 851.5 | 281.5 | 3.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,820.0 | 600.0 | 3.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,260.0 | 3,380.0 | 3.04× faster |
| int64 | scalar 1,024 | 225.0 | 74.0 | 3.04× faster |
| trace | 1 × 3 | 744.5 | 244.5 | 3.04× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,400.0 | 2,100.0 | 3.05× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,400.0 | 2,100.0 | 3.05× faster |
| trace | 32 × 32 | 776.5 | 254.5 | 3.05× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,659.5 | 7,093.0 | 3.05× faster |
| Array protocol: repr | 1,024 int64 elements | 17,573.5 | 5,734.7 | 3.06× faster |
| Array method: sum | 1,024 elements | 519.9 | 169.3 | 3.07× faster |
| intp | scalar 3 | 224.5 | 73.0 | 3.08× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 20,300.0 | 6,600.0 | 3.08× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,200.0 | 3.09× faster |
| int64 | scalar 3 | 218.0 | 70.5 | 3.09× faster |
| intp | scalar 1,024 | 215.0 | 69.5 | 3.09× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,100.0 | 1,000.0 | 3.10× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,140.0 | 690.0 | 3.10× faster |
| flatnonzero | 1,024 elements | 2,656.0 | 855.0 | 3.11× faster |
| Array protocol: iter | 1,024 int64 elements | 21,757.5 | 7,003.1 | 3.11× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,050.0 | 1,300.0 | 3.12× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| isneginf | 1,024 elements | 1,105.5 | 353.0 | 3.13× faster |
| frombuffer.offset | 1,024 elements | 410.5 | 131.0 | 3.13× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 1,050.0 | 3.14× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,300.0 | 3.15× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,900.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 4,800.0 | 3.19× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,000.0 | 4,700.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| cumprod | 1,024 elements | 4,411.4 | 1,376.7 | 3.20× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,400.0 | 4,800.0 | 3.21× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,900.0 | 3.21× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,500.0 | 1,400.0 | 3.21× faster |
| fliplr | 3 elements | 284.5 | 88.5 | 3.21× faster |
| linspace: dtype=float64 | 512 samples | 3,250.0 | 1,010.0 | 3.22× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 900.0 | 3.22× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,900.0 | 900.0 | 3.22× faster |
| Arguments: std ddof | 512 × 3, float64 | 15,279.9 | 4,740.0 | 3.22× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,450.0 | 2,000.0 | 3.23× faster |
| positive | 1,024 elements | 646.0 | 200.2 | 3.23× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,100.0 | 2,200.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 650.0 | 3.23× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 600.0 | 3.23× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,070.0 | 640.0 | 3.23× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,600.0 | 3.24× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,140.0 | 660.0 | 3.24× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,200.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,900.0 | 3.26× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,700.0 | 2,050.0 | 3.27× faster |
| argmax | 1,024 elements | 1,042.0 | 318.5 | 3.27× faster |
| broadcast arrays | 3 elements | 907.0 | 276.5 | 3.28× faster |
| linspace: dtype=int64 | 512 samples | 3,915.0 | 1,190.0 | 3.29× faster |
| broadcast arrays | 1,024 elements | 917.0 | 278.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,090.0 | 330.0 | 3.30× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 520.3 | 157.3 | 3.31× faster |
| fliplr | 1,024 elements | 294.5 | 89.0 | 3.31× faster |
| frombuffer.offset | 3 elements | 429.0 | 129.5 | 3.31× faster |
| matmul | 3 elements | 482.7 | 145.6 | 3.32× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,260.0 | 380.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,100.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 900.0 | 3.33× faster |
| flatnonzero | 3 elements | 754.0 | 226.0 | 3.34× faster |
| Arguments: index range | 8 × 3, float64 | 1,535.0 | 460.0 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,350.0 | 2,200.0 | 3.34× faster |
| Array method: any | 1,024 elements | 911.5 | 272.5 | 3.34× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 495.8 | 148.0 | 3.35× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,810.0 | 540.0 | 3.35× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,900.0 | 4,734.9 | 3.36× faster |
| Arguments: std correction | 512 × 3, float64 | 15,855.0 | 4,720.0 | 3.36× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 610.0 | 3.36× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 2,050.0 | 3.37× faster |
| random.randint | 1,024 elements | 9,330.5 | 2,769.0 | 3.37× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,790.0 | 530.0 | 3.38× faster |
| random.rand | 3 elements | 429.5 | 127.0 | 3.38× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,450.0 | 2,200.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,050.0 | 900.0 | 3.39× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| Output reuse: argmax | 8 × 3, float64 | 780.0 | 230.0 | 3.39× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,000.0 | 3.40× faster |
| stack | 3 elements | 1,385.3 | 407.3 | 3.40× faster |
| Array method: sum | 3 elements | 363.0 | 106.7 | 3.40× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 522.1 | 153.4 | 3.40× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,090.0 | 320.0 | 3.41× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,750.0 | 1,100.0 | 3.41× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 22,200.0 | 6,500.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,590.0 | 1,635.0 | 3.42× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 506.5 | 147.9 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,400.0 | 700.0 | 3.43× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,250.0 | 3.44× faster |
| Arguments: full like shape | 8 × 3, float64 | 860.0 | 250.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 550.0 | 3.45× faster |
| Output reuse: argmin | 8 × 3, float64 | 795.0 | 230.0 | 3.46× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 21,800.0 | 6,300.0 | 3.46× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 516.3 | 149.2 | 3.46× faster |
| meshgrid | two 32-element vectors | 7,695.5 | 2,222.5 | 3.46× faster |
| moveaxis | 1 × 3 | 2,049.5 | 590.0 | 3.47× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 610.0 | 3.48× faster |
| moveaxis | 16 × 64 | 2,054.5 | 590.0 | 3.48× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,815.0 | 520.0 | 3.49× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,800.0 | 800.0 | 3.50× faster |
| diff | 3 elements | 1,378.5 | 393.5 | 3.50× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 534.9 | 152.6 | 3.51× faster |
| ix  | 1,024 elements | 1,658.0 | 472.7 | 3.51× faster |
| Output reuse: mean | 512 × 3, float64 | 6,350.0 | 1,810.0 | 3.51× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 810.0 | 230.0 | 3.52× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 525.7 | 148.9 | 3.53× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 516.7 | 145.8 | 3.54× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 220.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,200.0 | 900.0 | 3.56× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,200.0 | 900.0 | 3.56× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,815.0 | 510.0 | 3.56× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 800.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,750.0 | 1,330.0 | 3.57× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 860.0 | 240.0 | 3.58× faster |
| identity | 32 × 32 | 1,396.5 | 389.5 | 3.59× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,870.0 | 800.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,700.0 | 3.59× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 1,320.0 | 3.59× faster |
| integer operator.matmul | 3 elements, int64 | 451.3 | 125.5 | 3.60× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 524.4 | 145.8 | 3.60× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 530.5 | 147.2 | 3.60× faster |
| vecdot | 3 elements | 405.5 | 112.5 | 3.60× faster |
| ones like | 1,024 elements | 1,013.5 | 281.0 | 3.61× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 490.0 | 3.61× faster |
| Arguments: ones like shape | 8 × 3, float64 | 870.0 | 240.0 | 3.62× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 850.0 | 3.65× faster |
| 2D vector addition | indexed row, tuple as left operand | 534.6 | 146.5 | 3.65× faster |
| ix  | 3 elements | 1,652.7 | 452.3 | 3.65× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,125.0 | 580.0 | 3.66× faster |
| where | 3 elements | 482.8 | 131.3 | 3.68× faster |
| reshape | 3 elements | 635.0 | 172.5 | 3.68× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,440.0 | 3.68× faster |
| ravel multi index | 3 elements | 619.0 | 168.0 | 3.68× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 426.1 | 115.5 | 3.69× faster |
| 2D vector addition | indexed row, tuple as right operand | 536.8 | 145.3 | 3.69× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| linspace: dtype=bool | 512 samples | 3,600.0 | 970.0 | 3.71× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,380.0 | 370.0 | 3.73× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 533.9 | 143.1 | 3.73× faster |
| linspace: retstep=True | 512 samples | 3,060.0 | 820.0 | 3.73× faster |
| 3D vector addition | indexed row, tuple as left operand | 558.2 | 149.5 | 3.73× faster |
| broadcast shapes | 3 elements | 886.5 | 236.5 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,390.0 | 370.0 | 3.76× faster |
| integer divide | 3 elements, int64 | 515.1 | 136.6 | 3.77× faster |
| broadcast shapes | 1,024 elements | 880.5 | 233.5 | 3.77× faster |
| size | 1,024 elements | 358.0 | 94.5 | 3.79× faster |
| 3D vector addition | indexed row, tuple as right operand | 557.0 | 146.6 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,800.0 | 1,000.0 | 3.80× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 547.9 | 144.0 | 3.80× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,050.0 | 800.0 | 3.81× faster |
| 2D vector subtraction | existing row, tuple as left operand | 426.6 | 111.8 | 3.82× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 550.0 | 3.82× faster |
| integer true divide | 3 elements, int64 | 527.2 | 137.5 | 3.83× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 427.5 | 111.3 | 3.84× faster |
| rollaxis | 16 × 64 | 505.5 | 131.0 | 3.86× faster |
| identity | 2 × 2 | 1,124.5 | 290.0 | 3.88× faster |
| where | 1,024 elements | 1,121.1 | 289.0 | 3.88× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: searchsorted right | 8 elements | 740.0 | 190.0 | 3.89× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,755.0 | 450.0 | 3.90× faster |
| deg2rad | 1,024 elements | 1,181.9 | 302.4 | 3.91× faster |
| rollaxis | 1 × 3 | 513.0 | 131.0 | 3.92× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,275.0 | 580.0 | 3.92× faster |
| matmul | 1,024 elements | 885.5 | 225.7 | 3.92× faster |
| Output reuse: var | 512 × 3, float64 | 14,445.0 | 3,680.0 | 3.93× faster |
| radians | 1,024 elements | 1,185.9 | 302.0 | 3.93× faster |
| take | 3 elements | 683.5 | 174.0 | 3.93× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 430.2 | 109.0 | 3.95× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,950.0 | 1,000.0 | 3.95× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,410.0 | 610.0 | 3.95× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,000.0 | 3.97× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,330.0 | 1,340.0 | 3.98× faster |
| 2D vector subtraction | existing row, tuple as right operand | 433.6 | 108.8 | 3.99× faster |
| 3D vector addition | existing row, tuple as left operand | 443.4 | 111.0 | 3.99× faster |
| 3D vector subtraction | existing row, tuple as left operand | 446.4 | 111.6 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 425.9 | 106.2 | 4.01× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,380.0 | 1,340.0 | 4.01× faster |
| Output reuse: amax | 512 × 3, float64 | 8,500.0 | 2,114.9 | 4.02× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,980.0 | 990.0 | 4.02× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,000.0 | 4.03× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,695.0 | 420.0 | 4.04× faster |
| Array method: all | 3 elements | 612.5 | 151.6 | 4.04× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,200.0 | 4,000.0 | 4.05× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 370.0 | 4.05× faster |
| distance | 1,024 elements | 1,820.6 | 449.0 | 4.05× faster |
| hstack | 1,024 elements | 1,422.2 | 350.7 | 4.06× faster |
| Arguments: array split axis | 8 × 3, float64 | 3,985.0 | 980.0 | 4.07× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 16,500.0 | 4,050.0 | 4.07× faster |
| 3D vector addition | existing row, tuple as right operand | 445.3 | 109.1 | 4.08× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,050.0 | 500.0 | 4.10× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 690.0 | 4.10× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 445.7 | 108.6 | 4.10× faster |
| expand dims | 1,024 elements | 1,192.5 | 290.5 | 4.10× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,900.0 | 950.0 | 4.11× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| integer operator.true divide | 3 elements, int64 | 546.8 | 133.0 | 4.11× faster |
| 3D vector subtraction | existing row, tuple as right operand | 451.6 | 109.7 | 4.12× faster |
| broadcast to | 3 elements | 1,588.5 | 385.0 | 4.13× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,869.9 | 6,985.0 | 4.13× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 750.0 | 4.13× faster |
| 2D vector addition | existing row, tuple as left operand | 457.7 | 110.7 | 4.13× faster |
| expand dims | 3 elements | 1,201.5 | 290.5 | 4.14× faster |
| 2D vector addition | existing row, tuple as right operand | 450.4 | 108.6 | 4.15× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| broadcast to | 1,024 elements | 1,612.5 | 384.5 | 4.19× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 463.3 | 110.4 | 4.20× faster |
| isposinf | 1,024 elements | 1,473.0 | 351.0 | 4.20× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,270.0 | 540.0 | 4.20× faster |
| zeros like: dtype=bool | 8 elements | 800.0 | 190.0 | 4.21× faster |
| ptp | 1,024 elements | 1,640.0 | 389.5 | 4.21× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,310.0 | 6,960.0 | 4.21× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 470.2 | 111.6 | 4.21× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,390.0 | 1,030.0 | 4.26× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 470.3 | 110.1 | 4.27× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| full like | 3 elements | 636.5 | 148.5 | 4.29× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,380.0 | 320.0 | 4.31× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,655.0 | 3,390.0 | 4.32× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| unique: return index | 512 elements | 8,580.0 | 1,980.0 | 4.33× faster |
| 2D vector cross product | pre-existing rows | 328.4 | 75.7 | 4.34× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,525.0 | 810.0 | 4.35× faster |
| full | 3 elements | 483.5 | 111.0 | 4.36× faster |
| clip | 1,024 elements | 1,636.2 | 374.4 | 4.37× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,950.0 | 900.0 | 4.39× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,670.0 | 380.0 | 4.39× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 27,690.0 | 6,300.0 | 4.40× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,060.0 | 240.0 | 4.42× faster |
| cumsum | 1,024 elements | 4,731.0 | 1,070.5 | 4.42× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| around | 1,024 elements | 901.5 | 203.5 | 4.43× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| linspace: endpoint=False | 512 samples | 2,850.0 | 640.0 | 4.45× faster |
| operator.matmul | 3 elements | 435.0 | 97.5 | 4.46× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,830.0 | 410.0 | 4.46× faster |
| Output reuse: prod | 512 × 3, float64 | 4,515.0 | 1,010.0 | 4.47× faster |
| zeros like: dtype=float | 8 elements | 805.0 | 180.0 | 4.47× faster |
| Arguments: var correction | 512 × 3, float64 | 15,359.9 | 3,420.0 | 4.49× faster |
| Output reuse: logical and | 8 × 3, float64 | 990.0 | 220.0 | 4.50× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 390.0 | 4.54× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,120.0 | 5,960.0 | 4.55× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,420.0 | 1,630.0 | 4.55× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,260.0 | 3,350.0 | 4.56× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 900.0 | 4.56× faster |
| transpose | 1 × 3 | 512.5 | 112.0 | 4.58× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,730.0 | 1,030.0 | 4.59× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,150.0 | 900.0 | 4.61× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| repeat | 3 elements | 643.5 | 139.0 | 4.63× faster |
| round | 1,024 elements | 850.0 | 183.6 | 4.63× faster |
| meshgrid | two 3-element vectors | 7,324.5 | 1,580.0 | 4.64× faster |
| Output reuse: logical xor | 8 × 3, float64 | 1,020.0 | 220.0 | 4.64× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,600.0 | 2,500.0 | 4.64× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,650.0 | 2,500.0 | 4.66× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,330.0 | 500.0 | 4.66× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,440.0 | 520.0 | 4.69× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 180.0 | 4.72× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,800.0 | 800.0 | 4.75× faster |
| rad2deg | 1,024 elements | 1,184.5 | 248.2 | 4.77× faster |
| interp.unordered | 3 elements | 560.0 | 117.0 | 4.79× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,300.0 | 480.0 | 4.79× faster |
| degrees | 1,024 elements | 1,187.2 | 247.7 | 4.79× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,940.0 | 1,030.0 | 4.80× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,895.0 | 390.0 | 4.86× faster |
| operator.matmul | 1,024 elements | 867.5 | 178.0 | 4.87× faster |
| 3D vector dot product | pre-existing rows | 361.4 | 73.8 | 4.90× faster |
| Array method: mean | 1,024 elements | 1,659.5 | 338.5 | 4.90× faster |
| dot | 3 elements | 359.4 | 73.3 | 4.90× faster |
| argwhere | 1,024 elements | 3,632.5 | 735.6 | 4.94× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 210.0 | 4.95× faster |
| interp | 3 elements | 560.5 | 113.0 | 4.96× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,820.0 | 970.0 | 4.97× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,640.0 | 330.0 | 4.97× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 170.0 | 5.00× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,000.0 | 1,800.0 | 5.00× faster |
| inner | 1,024 elements | 888.5 | 176.5 | 5.03× faster |
| inner | 3 elements | 456.5 | 90.5 | 5.04× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,230.0 | 640.0 | 5.05× faster |
| zeros like: dtype=int | 512 elements | 960.0 | 190.0 | 5.05× faster |
| zeros like: dtype=float | 512 elements | 960.0 | 190.0 | 5.05× faster |
| dot | 1,024 elements | 836.0 | 165.4 | 5.05× faster |
| 2D vector dot product | pre-existing rows | 373.6 | 73.1 | 5.11× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,370.0 | 1,400.0 | 5.26× faster |
| std | 1,024 elements | 6,055.0 | 1,150.0 | 5.27× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,024.9 | 1,330.0 | 5.28× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,270.0 | 240.0 | 5.29× faster |
| squared length | 3 elements | 391.9 | 73.9 | 5.30× faster |
| amin | 1,024 elements | 1,025.3 | 193.2 | 5.31× faster |
| 2D vector squared length | pre-existing rows | 388.0 | 73.1 | 5.31× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,655.0 | 500.0 | 5.31× faster |
| amax | 1,024 elements | 1,029.1 | 193.1 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,750.0 | 700.0 | 5.36× faster |
| Array method: mean | 3 elements | 1,460.5 | 272.0 | 5.37× faster |
| array | 1,024 elements | 20,415.0 | 3,780.7 | 5.40× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,570.0 | 475.0 | 5.41× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,900.0 | 350.0 | 5.43× faster |
| squared length | 1,024 elements | 863.6 | 158.0 | 5.47× faster |
| linalg.det | 32 × 32 | 6,664.7 | 1,217.2 | 5.48× faster |
| 3D vector squared length | pre-existing rows | 409.2 | 74.3 | 5.51× faster |
| hstack | 3 elements | 961.3 | 174.2 | 5.52× faster |
| Output reuse: sum | 8 × 3, float64 | 1,400.0 | 250.0 | 5.60× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,925.0 | 340.0 | 5.66× faster |
| Output reuse: amin | 512 × 3, float64 | 8,484.9 | 1,490.0 | 5.69× faster |
| diagflat | 32 elements | 2,567.5 | 450.5 | 5.70× faster |
| Output reuse: any | 8 × 3, float64 | 1,320.0 | 230.0 | 5.74× faster |
| Arguments: unique options | 512 elements | 16,535.0 | 2,880.0 | 5.74× faster |
| determinant | 32 × 32 | 6,858.5 | 1,187.4 | 5.78× faster |
| Array protocol: contains | 1,024 int64 elements | 1,180.3 | 204.3 | 5.78× faster |
| Output reuse: prod | 8 × 3, float64 | 1,330.0 | 230.0 | 5.78× faster |
| isclose | 1,024 elements | 10,263.5 | 1,762.5 | 5.82× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,340.0 | 1,770.0 | 5.84× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,060.0 | 1,720.0 | 5.85× faster |
| Output reuse: amax | 8 × 3, float64 | 1,465.0 | 250.0 | 5.86× faster |
| ravel multi index | 1,024 elements | 3,747.5 | 639.0 | 5.86× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,100.0 | 1,720.0 | 5.87× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,465.0 | 590.0 | 5.87× faster |
| ones | 3 elements | 542.1 | 92.1 | 5.89× faster |
| argmin | 1,024 elements | 1,099.0 | 186.0 | 5.91× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,810.0 | 475.0 | 5.92× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,070.0 | 180.0 | 5.94× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,265.0 | 2,900.0 | 5.95× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 450.0 | 5.96× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 500.0 | 6.00× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,700.0 | 280.0 | 6.07× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,735.0 | 450.0 | 6.08× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,190.0 | 850.0 | 6.11× faster |
| Output reuse: all | 8 × 3, float64 | 1,380.0 | 225.0 | 6.13× faster |
| linspace: dtype=int64 | 8 samples | 3,260.0 | 530.0 | 6.15× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,450.0 | 2,170.0 | 6.20× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 170.0 | 6.24× faster |
| zeros like | 1,024 elements | 917.9 | 147.1 | 6.24× faster |
| Output reuse: amin | 8 × 3, float64 | 1,500.0 | 240.0 | 6.25× faster |
| argmax | 3 elements | 760.5 | 121.5 | 6.26× faster |
| around | 3 elements | 734.5 | 117.0 | 6.28× faster |
| unique: return index | 8 elements | 2,770.0 | 440.0 | 6.30× faster |
| linspace | 1,024 elements | 3,143.3 | 497.7 | 6.32× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,025.0 | 320.0 | 6.33× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,280.0 | 200.0 | 6.40× faster |
| argmin | 3 elements | 774.5 | 121.0 | 6.40× faster |
| searchsorted | 3 elements | 629.5 | 97.0 | 6.49× faster |
| sum | 1,024 elements | 1,115.8 | 171.6 | 6.50× faster |
| ones like | 3 elements | 768.5 | 118.0 | 6.51× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,305.0 | 200.0 | 6.53× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,050.0 | 160.0 | 6.56× faster |
| allclose | 1,024 elements | 12,714.5 | 1,918.5 | 6.63× faster |
| linspace: dtype=float64 | 8 samples | 2,850.0 | 430.0 | 6.63× faster |
| diagflat | 3 elements | 2,347.0 | 350.5 | 6.70× faster |
| random.uniform | 3 elements | 1,150.0 | 171.5 | 6.71× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,750.0 | 260.0 | 6.73× faster |
| outer | 3 elements | 1,121.0 | 166.5 | 6.73× faster |
| ptp | 3 elements | 1,429.5 | 211.5 | 6.76× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 1,000.0 | 6.80× faster |
| argsort | 3 elements, non-monotonic | 916.5 | 133.0 | 6.89× faster |
| linspace: retstep=True | 8 samples | 2,620.0 | 380.0 | 6.89× faster |
| linspace: dtype=bool | 8 samples | 3,065.0 | 440.0 | 6.97× faster |
| tile | 1,024 elements | 2,271.5 | 326.0 | 6.97× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,760.0 | 250.0 | 7.04× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,050.0 | 1,000.0 | 7.05× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| linspace: endpoint=False | 8 samples | 2,420.0 | 340.0 | 7.12× faster |
| Arguments: interp period | 8 elements | 5,790.0 | 810.0 | 7.15× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 950.0 | 7.16× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,290.0 | 180.0 | 7.17× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,355.0 | 1,710.0 | 7.23× faster |
| isneginf | 3 elements | 840.0 | 115.0 | 7.30× faster |
| zeros like | 3 elements | 676.2 | 92.2 | 7.33× faster |
| round | 3 elements | 706.1 | 96.1 | 7.35× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 26,465.0 | 3,595.0 | 7.36× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,630.0 | 3,470.0 | 7.39× faster |
| any | 3 elements | 1,222.0 | 164.0 | 7.45× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,500.0 | 1,000.0 | 7.50× faster |
| cumsum | 3 elements | 1,065.0 | 142.0 | 7.50× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,889.9 | 3,630.0 | 7.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 950.0 | 7.68× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,100.0 | 3,500.0 | 7.74× faster |
| prod | 3 elements | 964.0 | 124.0 | 7.77× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,400.0 | 180.0 | 7.78× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,185.0 | 3,480.0 | 7.81× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 27,040.0 | 3,450.0 | 7.84× faster |
| nansum | 1,024 elements, finite/NaN | 4,648.0 | 590.0 | 7.88× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,450.0 | 3,470.0 | 7.91× faster |
| amax | 3 elements | 914.7 | 114.5 | 7.99× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 800.0 | 8.00× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 800.0 | 8.00× faster |
| 3D vector squared distance | pre-existing rows | 612.5 | 76.5 | 8.01× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 27,625.0 | 3,440.0 | 8.03× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,250.0 | 900.0 | 8.06× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,500.0 | 800.0 | 8.12× faster |
| 2D vector squared distance | pre-existing rows | 605.7 | 74.0 | 8.19× faster |
| roll | 1,024 elements | 4,925.0 | 600.5 | 8.20× faster |
| indices | 2 × 2 | 1,678.5 | 204.5 | 8.21× faster |
| any | 1,024 elements | 1,353.5 | 163.5 | 8.28× faster |
| squared distance | 3 elements | 614.8 | 73.5 | 8.36× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,699.5 | 800.0 | 8.37× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,890.0 | 225.0 | 8.40× faster |
| cumprod | 3 elements | 972.5 | 115.7 | 8.41× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,850.0 | 220.0 | 8.41× faster |
| amin | 3 elements | 903.9 | 107.3 | 8.42× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| interp.unordered | 1,024 elements | 48,222.0 | 5,567.0 | 8.66× faster |
| mean | 1,024 elements | 1,893.0 | 216.5 | 8.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,000.0 | 800.0 | 8.75× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,930.0 | 220.0 | 8.77× faster |
| isposinf | 3 elements | 1,025.5 | 116.5 | 8.80× faster |
| Output reuse: any | 512 × 3, float64 | 4,884.9 | 550.0 | 8.88× faster |
| interp.periodic | 3 elements | 5,845.0 | 655.5 | 8.92× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 700.0 | 9.00× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,400.0 | 700.0 | 9.14× faster |
| sum | 3 elements | 1,000.8 | 109.4 | 9.15× faster |
| clip | 3 elements | 1,334.5 | 144.6 | 9.23× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,330.0 | 250.0 | 9.32× faster |
| cross | 1,024 × 3 | 17,730.5 | 1,895.1 | 9.36× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,600.0 | 700.0 | 9.43× faster |
| 2D vector length (norm) | pre-existing rows | 754.5 | 79.5 | 9.49× faster |
| 3D vector length (norm) | pre-existing rows | 757.0 | 79.7 | 9.50× faster |
| linalg.norm | 3 elements | 758.9 | 79.5 | 9.55× faster |
| fabs | 1,024 elements | 2,182.5 | 227.5 | 9.59× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,750.0 | 700.0 | 9.64× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,650.0 | 170.0 | 9.71× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 5,900.0 | 600.0 | 9.83× faster |
| Output reuse: mean | 8 × 3, float64 | 2,460.0 | 250.0 | 9.84× faster |
| all | 3 elements | 1,121.9 | 113.8 | 9.86× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,500.0 | 860.0 | 9.88× faster |
| 2D vector distance | pre-existing rows | 1,040.9 | 104.6 | 9.95× faster |
| 3D vector distance | pre-existing rows | 1,043.6 | 104.7 | 9.97× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| Output reuse: all | 512 × 3, float64 | 5,010.0 | 500.0 | 10.02× faster |
| distance | 3 elements | 1,046.5 | 104.2 | 10.04× faster |
| unique with inverse indices | 8 elements, float64, reversed | 7,050.0 | 700.0 | 10.07× faster |
| nansum | 3 elements, finite/NaN | 2,434.5 | 236.5 | 10.29× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,700.0 | 650.0 | 10.31× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 310.0 | 10.42× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 7,500.0 | 700.0 | 10.71× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 20,203.0 | 1,843.0 | 10.96× faster |
| mean | 3 elements | 1,694.0 | 154.5 | 10.96× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,700.5 | 1,674.0 | 11.17× faster |
| linalg.det | 3 × 3 | 1,556.9 | 136.9 | 11.37× faster |
| determinant | 3 × 3 | 1,483.5 | 130.3 | 11.39× faster |
| Output reuse: var | 8 × 3, float64 | 5,220.0 | 450.0 | 11.60× faster |
| Output reuse: std | 8 × 3, float64 | 5,490.0 | 470.0 | 11.68× faster |
| random.randint | 3 elements | 2,721.5 | 226.5 | 12.02× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,890.0 | 240.0 | 12.04× faster |
| linspace | 3 elements | 2,425.0 | 198.4 | 12.22× faster |
| 3D vector normalization | pre-existing rows | 1,180.3 | 95.7 | 12.33× faster |
| unique: return counts | 8 elements | 5,080.0 | 400.0 | 12.70× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,815.0 | 2,185.0 | 12.73× faster |
| normalize | 3 elements | 1,157.1 | 90.7 | 12.76× faster |
| 2D vector normalization | pre-existing rows | 1,178.4 | 91.2 | 12.92× faster |
| argwhere | 3 elements | 1,581.8 | 122.4 | 12.92× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,455.0 | 2,110.0 | 13.01× faster |
| Arguments: unique equal nan | 8 elements | 4,960.0 | 380.0 | 13.05× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,560.0 | 2,100.0 | 13.12× faster |
| roll | 3 elements | 4,474.5 | 335.0 | 13.36× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,810.0 | 2,070.0 | 13.43× faster |
| linspace: array endpoints, axis=1 | 8 samples | 7,865.0 | 570.0 | 13.80× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,820.0 | 620.0 | 14.23× faster |
| tile | 3 elements | 2,011.5 | 139.0 | 14.47× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,380.0 | 370.0 | 14.54× faster |
| Arguments: unique options | 8 elements | 8,790.0 | 580.0 | 15.16× faster |
| nanmax | 3 elements, finite/NaN | 1,670.0 | 109.5 | 15.25× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,660.0 | 370.0 | 15.30× faster |
| Arguments: var correction | 8 × 3, float64 | 5,640.0 | 360.0 | 15.67× faster |
| Array protocol: contains | 3 int64 elements | 1,017.2 | 64.7 | 15.72× faster |
| nanmin | 3 elements, finite/NaN | 1,654.0 | 105.0 | 15.75× faster |
| sum method: out | 512 × 4 × 3, float64 | 27,124.9 | 1,690.0 | 16.05× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 27,224.9 | 1,690.0 | 16.11× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,585.0 | 1,585.0 | 16.77× faster |
| Arguments: std correction | 8 × 3, float64 | 5,970.0 | 350.0 | 17.06× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,490.0 | 1,550.0 | 17.09× faster |
| Arguments: std dtype | 8 × 3, float64 | 6,500.0 | 350.0 | 18.57× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,925.0 | 310.0 | 19.11× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,255.0 | 850.0 | 19.12× faster |
| unique | 3 elements | 4,900.0 | 222.2 | 22.05× faster |
| std | 3 elements | 5,218.5 | 217.0 | 24.05× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,455.0 | 675.0 | 28.82× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 22,150.0 | 725.0 | 30.55× faster |
| unique: axis=0, return index | 8 × 2 | 15,925.0 | 510.0 | 31.23× faster |
| unique: axis=0, return counts | 512 × 2 | 135,699.9 | 4,250.0 | 31.93× faster |
| isclose | 3 elements | 8,434.0 | 263.5 | 32.01× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 148,745.0 | 4,570.0 | 32.55× faster |
| unique: axis=0, return counts | 8 × 2 | 17,925.0 | 520.0 | 34.47× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 192,614.9 | 5,310.0 | 36.27× faster |
| unique: axis=0, return index | 512 × 2 | 140,554.9 | 3,870.0 | 36.32× faster |
| allclose | 3 elements | 9,581.5 | 152.5 | 62.83× faster |
| cross | 3 elements | 11,212.0 | 98.9 | 113.37× faster |
| 3D vector cross product | pre-existing rows | 11,027.0 | 94.5 | 116.69× faster |
| Array protocol: repr | 3 int64 elements | 12,877.0 | 106.4 | 121.02× faster |
| coplanar | 4 points | 13,615.0 | 50.0 | 272.30× faster |
| coplanar | 1,024 points | 712,638.2 | 1,026.0 | 694.58× faster |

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
