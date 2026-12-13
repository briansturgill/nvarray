# nvarray full benchmark (aarch64, linux)

**2026-12-12 21:12 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1991/1997**
Median nvarray vs NumPy: **2.27× faster** · Average nvarray vs NumPy: **3.97× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| ascontiguousarray **NumPy wins** | 1,024 elements | 66.5 | 69.0 | 1.04× slower |
| asarray **NumPy wins** | 1,024 elements | 66.0 | 68.0 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 67.0 | 1.02× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,759.0 | 69,591.0 | 1.03× faster |
| Array method: tolist | 3 elements | 129.9 | 123.8 | 1.05× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 87,141.0 | 82,198.5 | 1.06× faster |
| Arguments: array copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Array method: tobytes | 1,024 elements | 216.2 | 200.7 | 1.08× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 73,039.5 | 67,618.5 | 1.08× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,383.6 | 1,275.2 | 1.09× faster |
| Array method: tobytes | 3 elements | 96.6 | 87.6 | 1.10× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,219.1 | 1,104.1 | 1.10× faster |
| Array method: tolist | 1,024 elements | 16,638.0 | 14,947.0 | 1.11× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 58,959.0 | 52,916.0 | 1.11× faster |
| Array method: tolist.rows | 3 × 3 float64 | 234.0 | 205.0 | 1.14× faster |
| Arguments: array copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,500.0 | 1.16× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: transpose | 1,024 elements | 189.0 | 161.5 | 1.17× faster |
| Array protocol: reversed | 3 int64 elements | 270.8 | 230.2 | 1.18× faster |
| interp | 1,024 elements | 3,325.0 | 2,803.0 | 1.19× faster |
| Output reuse: sqrt | 512 × 3, float64 | 795.0 | 670.0 | 1.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,500.0 | 1.20× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 600.0 | 500.0 | 1.20× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,260.0 | 11,025.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 148.0 | 122.5 | 1.21× faster |
| fromiter | 1,024 elements | 13,470.5 | 11,095.5 | 1.21× faster |
| Arguments: astype copy | 8 × 3, float64 | 170.0 | 140.0 | 1.21× faster |
| Array method: transpose | 3 elements | 192.0 | 157.0 | 1.22× faster |
| Output reuse: sign | 512 × 3, float64 | 970.0 | 790.0 | 1.23× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 2,400.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 500.0 | 400.0 | 1.25× faster |
| Array method: prod | 1,024 elements | 1,695.0 | 1,352.0 | 1.25× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,775.0 | 10,950.0 | 1.26× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,815.0 | 10,950.0 | 1.26× faster |
| zeros | 1,024 elements | 200.6 | 158.2 | 1.27× faster |
| Output reuse: isinf | 512 × 3, float64 | 445.0 | 350.0 | 1.27× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,700.0 | 2,100.0 | 1.29× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 990.0 | 770.0 | 1.29× faster |
| Output reuse: isnan | 512 × 3, float64 | 450.0 | 350.0 | 1.29× faster |
| squeeze | 1 × 3 | 227.5 | 176.0 | 1.29× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 650.0 | 500.0 | 1.30× faster |
| Arguments: astype copy | 512 × 3, float64 | 170.0 | 130.0 | 1.31× faster |
| Array method: reshape | 1,024 elements | 167.1 | 127.1 | 1.31× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,200.0 | 1.32× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,500.0 | 1.32× faster |
| arctan | 1,024 elements | 3,437.5 | 2,583.0 | 1.33× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,348.0 | 1,011.8 | 1.33× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| Array method: ravel | 3 elements | 113.4 | 84.2 | 1.35× faster |
| Output reuse: degrees | 8 × 3, float64 | 310.0 | 230.0 | 1.35× faster |
| Array method: ravel | 1,024 elements | 113.8 | 84.2 | 1.35× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 11,300.0 | 8,350.0 | 1.35× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 950.0 | 700.0 | 1.36× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| Output reuse: radians | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| Output reuse: logical not | 8 × 3, float64 | 300.0 | 220.0 | 1.36× faster |
| sign | 1,024 elements | 714.0 | 522.6 | 1.37× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,210.0 | 4,535.0 | 1.37× faster |
| unique | 1,024 elements | 8,610.0 | 6,279.1 | 1.37× faster |
| maximum | 1,024 elements | 437.7 | 318.5 | 1.37× faster |
| concatenate | 3 elements | 411.0 | 299.0 | 1.37× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,750.0 | 2,000.0 | 1.38× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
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
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,900.0 | 2,100.0 | 1.38× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,100.0 | 1.38× faster |
| arange | 1,024 elements | 624.1 | 451.0 | 1.38× faster |
| sqrt | 1,024 elements | 581.3 | 419.9 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 650.0 | 1.38× faster |
| add | 1,024 elements | 426.9 | 308.3 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,300.0 | 6,700.0 | 1.39× faster |
| integer floor divide | 1,024 elements, int64 | 1,182.3 | 850.4 | 1.39× faster |
| atleast 1d | 3 elements | 205.0 | 147.0 | 1.39× faster |
| count nonzero | 1,024 elements | 505.0 | 362.0 | 1.40× faster |
| minimum | 1,024 elements | 434.4 | 310.8 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| atleast 1d | 1,024 elements | 204.0 | 145.5 | 1.40× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,750.0 | 1.41× faster |
| flip | 3 elements | 347.0 | 246.0 | 1.41× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 600.0 | 1.42× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| subtract | 1,024 elements | 428.4 | 302.3 | 1.42× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,900.0 | 1.42× faster |
| flip | 1,024 elements | 351.0 | 247.0 | 1.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 7,800.0 | 1.42× faster |
| Output reuse: trunc | 512 × 3, float64 | 470.0 | 330.0 | 1.42× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| in-place power | 1,024 elements | 1,000.0 | 700.0 | 1.43× faster |
| divide | 1,024 elements | 480.8 | 335.5 | 1.43× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,300.0 | 1.43× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,350.0 | 940.0 | 1.44× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 690.0 | 480.0 | 1.44× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,500.0 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 4,825.0 | 1.44× faster |
| multiply | 1,024 elements | 436.8 | 303.1 | 1.44× faster |
| hypot | 1,024 elements | 4,443.2 | 3,078.6 | 1.44× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 650.0 | 450.0 | 1.44× faster |
| random.rand | 1,024 elements | 3,868.5 | 2,675.5 | 1.45× faster |
| Output reuse: square | 8 × 3, float64 | 290.0 | 200.0 | 1.45× faster |
| random.seed | seed value | 1,381.5 | 952.0 | 1.45× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,045.0 | 720.0 | 1.45× faster |
| where(condition): 1d | 8 elements | 305.0 | 210.0 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Output reuse: divmod | 8 × 3, float64 | 800.0 | 550.0 | 1.45× faster |
| sqrt out | 512 elements | 510.0 | 350.0 | 1.46× faster |
| true divide | 1,024 elements | 464.7 | 318.5 | 1.46× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,695.0 | 2,530.0 | 1.46× faster |
| nvarray | 3 elements | 129.8 | 88.7 | 1.46× faster |
| log | 1,024 elements | 3,709.0 | 2,529.5 | 1.47× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 750.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,700.0 | 3,200.0 | 1.47× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,149.5 | 3,500.0 | 1.47× faster |
| logical xor | 1,024 elements | 855.0 | 580.7 | 1.47× faster |
| var | 3 elements | 4,800.0 | 3,260.0 | 1.47× faster |
| arcsin | 1,024 elements | 4,101.5 | 2,783.5 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| log2 | 1,024 elements | 3,703.5 | 2,510.5 | 1.48× faster |
| sin out | 512 elements | 2,360.0 | 1,590.0 | 1.48× faster |
| fromiter | 3 elements | 433.0 | 291.0 | 1.49× faster |
| var | 1,024 elements | 5,678.5 | 3,806.0 | 1.49× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,245.0 | 1.49× faster |
| nvarray | 1,024 elements | 201.4 | 134.7 | 1.50× faster |
| Output reuse: log | 512 × 3, float64 | 5,280.0 | 3,530.0 | 1.50× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,340.0 | 1.50× faster |
| divmod | 1,024 elements | 5,189.0 | 3,462.3 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 7,400.0 | 1.50× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,600.0 | 2,400.0 | 1.50× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,350.0 | 900.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| in-place power | 3 elements | 600.0 | 400.0 | 1.50× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 690.0 | 460.0 | 1.50× faster |
| Arguments: astype dtype | 512 × 3, float64 | 570.0 | 380.0 | 1.50× faster |
| Arguments: transpose axes | 512 × 3, float64 | 420.0 | 280.0 | 1.50× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,280.0 | 3,520.0 | 1.50× faster |
| Output reuse: arctan | 512 × 3, float64 | 4,960.0 | 3,300.0 | 1.50× faster |
| empty | 1,024 elements | 149.3 | 99.1 | 1.51× faster |
| concatenate | 1,024 elements | 737.0 | 488.5 | 1.51× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,420.0 | 4,255.0 | 1.51× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,840.0 | 5,190.0 | 1.51× faster |
| operator.floordiv | 1,024 elements | 1,222.9 | 808.1 | 1.51× faster |
| Output reuse: floor | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Output reuse: square | 512 × 3, float64 | 470.0 | 310.0 | 1.52× faster |
| Output reuse: isfinite | 512 × 3, float64 | 440.0 | 290.0 | 1.52× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,845.0 | 3,850.0 | 1.52× faster |
| Output reuse: signbit | 512 × 3, float64 | 410.0 | 270.0 | 1.52× faster |
| Array method: reshape | 3 elements | 166.8 | 109.8 | 1.52× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 2,300.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,200.0 | 2,100.0 | 1.52× faster |
| float64 | scalar 1,024 | 123.5 | 81.0 | 1.52× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 11,300.0 | 7,400.0 | 1.53× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 825.0 | 540.0 | 1.53× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 850.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| integer greater | 1,024 elements, int64 | 405.7 | 264.8 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,750.0 | 3,100.0 | 1.53× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,860.0 | 3,820.0 | 1.53× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,748.2 | 1,790.0 | 1.54× faster |
| integer remainder | 1,024 elements, int64 | 1,696.9 | 1,104.7 | 1.54× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,160.0 | 4,660.0 | 1.54× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| less equal | 1,024 elements | 404.2 | 262.3 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,700.0 | 2,400.0 | 1.54× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 6,000.0 | 1.54× faster |
| Output reuse: log | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| Output reuse: log2 | 8 × 3, float64 | 370.0 | 240.0 | 1.54× faster |
| float64 | scalar 3 | 123.5 | 80.0 | 1.54× faster |
| empty | 3 elements | 124.6 | 80.6 | 1.55× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,040.0 | 7,140.0 | 1.55× faster |
| Output reuse: subtract | 512 × 3, float64 | 650.0 | 420.0 | 1.55× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,800.0 | 3,100.0 | 1.55× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,550.0 | 1.55× faster |
| Output reuse: ceil | 512 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,920.0 | 1,885.0 | 1.55× faster |
| integer divmod | 1,024 elements, int64 | 1,909.6 | 1,229.4 | 1.55× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,350.0 | 1.56× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,350.0 | 6,000.0 | 1.56× faster |
| Output reuse: log1p | 8 × 3, float64 | 390.0 | 250.0 | 1.56× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,500.0 | 8,650.0 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| frombuffer.writable | 1,024 elements | 186.0 | 119.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| zeros | 3 elements | 129.6 | 82.8 | 1.57× faster |
| Output reuse: arctan | 8 × 3, float64 | 360.0 | 230.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 300.0 | 1.57× faster |
| iterable | 3 elements | 110.5 | 70.5 | 1.57× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,731.4 | 1,102.9 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Arguments: empty like shape | 8 × 3, float64 | 330.0 | 210.0 | 1.57× faster |
| Output reuse: add | 512 × 3, float64 | 660.0 | 420.0 | 1.57× faster |
| Output reuse: multiply | 512 × 3, float64 | 660.0 | 420.0 | 1.57× faster |
| arctan2 | 1,024 elements | 8,835.2 | 5,616.1 | 1.57× faster |
| integer operator.less | 1,024 elements, int64 | 413.7 | 262.6 | 1.58× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 950.0 | 1.58× faster |
| Output reuse: trunc | 8 × 3, float64 | 300.0 | 190.0 | 1.58× faster |
| integer maximum | 1,024 elements, int64 | 425.7 | 269.4 | 1.58× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,800.0 | 2,400.0 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 360.0 | 1.58× faster |
| frombuffer.writable | 3 elements | 188.5 | 119.0 | 1.58× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,070.0 | 4,460.0 | 1.59× faster |
| Array protocol: unpickle | 3 int64 elements | 2,474.1 | 1,560.1 | 1.59× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,190.0 | 750.0 | 1.59× faster |
| integer minimum | 1,024 elements, int64 | 423.0 | 265.8 | 1.59× faster |
| indices | 32 × 32 | 2,369.5 | 1,486.5 | 1.59× faster |
| integer less | 1,024 elements, int64 | 416.3 | 261.0 | 1.60× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,650.0 | 6,050.0 | 1.60× faster |
| array | 3 elements | 218.0 | 136.6 | 1.60× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 830.0 | 520.0 | 1.60× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,220.0 | 1,390.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 800.0 | 500.0 | 1.60× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,200.0 | 750.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: power | 512 × 3, float64 | 10,675.0 | 6,670.0 | 1.60× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 8,300.0 | 1.60× faster |
| Arguments: bincount weights | 512 elements | 930.0 | 580.0 | 1.60× faster |
| Output reuse: maximum | 512 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| Output reuse: minimum | 512 × 3, float64 | 850.0 | 530.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,450.0 | 2,150.0 | 1.60× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,450.0 | 2,150.0 | 1.60× faster |
| iterable | 1,024 elements | 111.0 | 69.0 | 1.61× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 950.0 | 590.0 | 1.61× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,200.0 | 5,700.0 | 1.61× faster |
| vecdot | 1,024 elements | 845.5 | 523.5 | 1.62× faster |
| integer mod | 1,024 elements, int64 | 1,705.9 | 1,056.0 | 1.62× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,310.0 | 810.0 | 1.62× faster |
| Output reuse: rint | 512 × 3, float64 | 470.0 | 290.0 | 1.62× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 835.0 | 515.0 | 1.62× faster |
| greater equal | 1,024 elements | 424.0 | 261.1 | 1.62× faster |
| integer less equal | 1,024 elements, int64 | 408.2 | 251.3 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,900.0 | 2,400.0 | 1.62× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 390.0 | 240.0 | 1.62× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,150.0 | 1.63× faster |
| around.decimals | 1,024 elements | 2,236.0 | 1,373.5 | 1.63× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,700.0 | 1.63× faster |
| operator.divmod | 1,024 elements | 2,050.8 | 1,256.5 | 1.63× faster |
| isinf | 1,024 elements | 396.5 | 242.5 | 1.64× faster |
| greater | 1,024 elements | 404.2 | 247.2 | 1.64× faster |
| equal | 1,024 elements | 423.9 | 259.2 | 1.64× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,325.0 | 810.0 | 1.64× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,200.0 | 1.64× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,650.0 | 1.64× faster |
| Output reuse: exp | 8 × 3, float64 | 360.0 | 220.0 | 1.64× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 590.0 | 360.0 | 1.64× faster |
| integer greater equal | 1,024 elements, int64 | 422.5 | 257.4 | 1.64× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,150.0 | 700.0 | 1.64× faster |
| less | 1,024 elements | 410.7 | 249.7 | 1.64× faster |
| Array method: astype | 1,024 elements | 478.0 | 290.4 | 1.65× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,700.0 | 1.65× faster |
| Array method: copy | 3 elements | 171.0 | 103.8 | 1.65× faster |
| bincount | 3 elements | 257.0 | 156.0 | 1.65× faster |
| power | 1,024 elements | 6,808.0 | 4,132.1 | 1.65× faster |
| Output reuse: expm1 | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: arcsin | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,830.0 | 1,710.0 | 1.65× faster |
| isnan | 1,024 elements | 401.5 | 242.5 | 1.66× faster |
| pow | 1,024 elements | 6,807.7 | 4,106.6 | 1.66× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,310.0 | 790.0 | 1.66× faster |
| Output reuse: logical not | 512 × 3, float64 | 930.0 | 560.0 | 1.66× faster |
| integer operator.greater | 1,024 elements, int64 | 418.0 | 251.3 | 1.66× faster |
| remainder | 1,024 elements | 4,930.5 | 2,963.9 | 1.66× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 5,700.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,200.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,000.0 | 3,000.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| Arguments: transpose axes | 8 × 3, float64 | 450.0 | 270.0 | 1.67× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,350.0 | 6,800.0 | 1.67× faster |
| round.decimals | 1,024 elements | 2,237.5 | 1,334.5 | 1.68× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 2,200.0 | 1.68× faster |
| rad2deg | 3 elements | 219.9 | 130.7 | 1.68× faster |
| prod | 1,024 elements | 2,221.5 | 1,318.5 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| integer operator.less equal | 1,024 elements, int64 | 417.9 | 247.7 | 1.69× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| integer equal | 1,024 elements, int64 | 416.6 | 246.8 | 1.69× faster |
| Array method: flatten | 1,024 elements | 335.0 | 198.3 | 1.69× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,550.0 | 2,100.0 | 1.69× faster |
| Output reuse: divide | 512 × 3, float64 | 710.0 | 420.0 | 1.69× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| mod | 1,024 elements | 5,158.8 | 3,045.8 | 1.69× faster |
| fmin | 3 elements | 268.5 | 158.5 | 1.69× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 3,900.0 | 2,300.0 | 1.70× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 7,150.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 12,250.0 | 7,200.0 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 5,700.0 | 1.70× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 493.3 | 289.3 | 1.71× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| Output reuse: round | 512 × 3, float64 | 990.0 | 580.0 | 1.71× faster |
| Arguments: bincount weights | 8 elements | 410.0 | 240.0 | 1.71× faster |
| Output reuse: log10 | 8 × 3, float64 | 410.0 | 240.0 | 1.71× faster |
| add | 3 elements | 257.4 | 150.6 | 1.71× faster |
| integer operator.greater equal | 1,024 elements, int64 | 445.3 | 260.4 | 1.71× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,660.0 | 970.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| fabs | 3 elements | 234.0 | 136.5 | 1.71× faster |
| copysign | 3 elements | 259.0 | 151.0 | 1.72× faster |
| radians | 3 elements | 218.2 | 127.2 | 1.72× faster |
| array split | 1,024 elements | 4,377.0 | 2,548.0 | 1.72× faster |
| floor divide | 1,024 elements | 5,100.5 | 2,965.3 | 1.72× faster |
| Array method: copy | 1,024 elements | 327.2 | 190.1 | 1.72× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 15,500.0 | 9,000.0 | 1.72× faster |
| Array method: flatten | 3 elements | 175.0 | 101.6 | 1.72× faster |
| fmax | 3 elements | 267.0 | 155.0 | 1.72× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,410.0 | 8,940.0 | 1.72× faster |
| Output reuse: negative | 512 × 3, float64 | 500.0 | 290.0 | 1.72× faster |
| deg2rad | 3 elements | 219.5 | 127.3 | 1.72× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,450.0 | 2,000.0 | 1.72× faster |
| trunc | 3 elements | 241.5 | 140.0 | 1.72× faster |
| Array method: all | 1,024 elements | 817.4 | 473.4 | 1.73× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,800.0 | 2,200.0 | 1.73× faster |
| Output reuse: tan | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| power | 3 elements | 258.1 | 149.2 | 1.73× faster |
| fmax | 1,024 elements | 484.0 | 279.5 | 1.73× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 750.0 | 1.73× faster |
| subtract | 3 elements | 248.7 | 143.3 | 1.74× faster |
| log1p | 1,024 elements | 4,984.5 | 2,863.5 | 1.74× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 506.2 | 290.7 | 1.74× faster |
| pow | 3 elements | 259.3 | 148.8 | 1.74× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 510.0 | 1.75× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,311.7 | 2,469.3 | 1.75× faster |
| fmin | 1,024 elements | 485.5 | 278.0 | 1.75× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 400.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,800.0 | 1,600.0 | 1.75× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 400.0 | 1.75× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 400.0 | 1.75× faster |
| Arguments: tobytes order | 8 × 3, float64 | 280.0 | 160.0 | 1.75× faster |
| Arguments: empty like shape | 512 × 3, float64 | 350.0 | 200.0 | 1.75× faster |
| square | 3 elements | 240.0 | 137.0 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 433.3 | 246.5 | 1.76× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 16,000.0 | 9,100.0 | 1.76× faster |
| take | 1,024 elements | 1,386.0 | 787.0 | 1.76× faster |
| integer operator.equal | 1,024 elements, int64 | 440.9 | 250.3 | 1.76× faster |
| sqrt out | 8 elements | 300.0 | 170.0 | 1.76× faster |
| Output reuse: abs | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: negative | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: positive | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: sqrt | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: floor | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: ceil | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: isfinite | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: signbit | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,300.0 | 1,300.0 | 1.77× faster |
| atleast 2d | 1,024 elements | 381.5 | 215.5 | 1.77× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,050.0 | 6,800.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,900.0 | 2,200.0 | 1.77× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 2,040.0 | 1,150.0 | 1.77× faster |
| Arguments: sort descending | 512 × 3, float64 | 7,300.0 | 4,110.0 | 1.78× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,350.0 | 1.78× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| degrees | 3 elements | 232.6 | 130.5 | 1.78× faster |
| integer multiply | 1,024 elements, int64 | 615.6 | 345.1 | 1.78× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,000.0 | 2,800.0 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 280.0 | 1.79× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 6,600.0 | 1.79× faster |
| Output reuse: greater | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| Output reuse: greater equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 950.0 | 1.79× faster |
| sin out | 8 elements | 340.0 | 190.0 | 1.79× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,400.0 | 1,900.0 | 1.79× faster |
| integer operator.multiply | 1,024 elements, int64 | 643.0 | 359.3 | 1.79× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,500.0 | 5,300.0 | 1.79× faster |
| diagonal | 1 × 3 | 506.5 | 282.0 | 1.80× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,700.0 | 5,400.0 | 1.80× faster |
| multiply | 3 elements | 258.7 | 143.8 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| bitwise and | 1,024 elements | 502.1 | 278.7 | 1.80× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 595.0 | 330.0 | 1.80× faster |
| operator.xor | 1,024 elements | 497.3 | 275.6 | 1.80× faster |
| log | 3 elements | 242.0 | 134.0 | 1.81× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,550.0 | 1.81× faster |
| Output reuse: concatenate | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Output reuse: sin | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: cos | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,600.0 | 5,300.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,300.0 | 1.81× faster |
| Output reuse: invert | 8 × 3, int64 | 290.0 | 160.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,900.0 | 6,000.0 | 1.82× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 10,000.0 | 5,500.0 | 1.82× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,000.0 | 1,100.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,000.0 | 1,100.0 | 1.82× faster |
| Output reuse: equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| integer subtract | 1,024 elements, int64 | 495.5 | 272.5 | 1.82× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,650.0 | 5,300.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 2,800.0 | 1.82× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 280.0 | 1.82× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,100.0 | 1,700.0 | 1.82× faster |
| bitwise or | 1,024 elements | 529.4 | 290.2 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,200.0 | 2,300.0 | 1.83× faster |
| right shift | 1,024 elements | 583.3 | 319.3 | 1.83× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,330.0 | 4,010.0 | 1.83× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,250.0 | 6,150.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 476.9 | 260.4 | 1.83× faster |
| mod | 3 elements | 252.2 | 137.7 | 1.83× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 4,950.0 | 2,700.0 | 1.83× faster |
| in-place bitwise and | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| in-place bitwise xor | 1,024 elements | 1,100.0 | 600.0 | 1.83× faster |
| left shift | 1,024 elements | 528.3 | 287.3 | 1.84× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,850.0 | 5,900.0 | 1.84× faster |
| split | 1,024 elements | 4,863.0 | 2,642.5 | 1.84× faster |
| atleast 2d | 3 elements | 404.0 | 219.5 | 1.84× faster |
| expm1 | 3 elements | 237.5 | 129.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| log10 | 3 elements | 242.5 | 131.5 | 1.84× faster |
| Output reuse: expm1 | 512 × 3, float64 | 5,830.0 | 3,160.0 | 1.84× faster |
| logical and | 1,024 elements | 758.4 | 410.9 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 650.0 | 1.85× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| where(condition): 2d | 8 × 2 | 480.0 | 260.0 | 1.85× faster |
| empty like | 3 elements | 205.0 | 111.0 | 1.85× faster |
| unique: return counts | 512 elements | 7,500.0 | 4,060.0 | 1.85× faster |
| exp | 1,024 elements | 3,266.5 | 1,767.5 | 1.85× faster |
| bitwise xor | 1,024 elements | 510.7 | 276.3 | 1.85× faster |
| random.uniform | 1,024 elements | 5,053.5 | 2,734.0 | 1.85× faster |
| operator.left shift | 1,024 elements | 536.9 | 290.4 | 1.85× faster |
| ceil | 1,024 elements | 382.6 | 206.9 | 1.85× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,000.0 | 1.85× faster |
| log2 | 3 elements | 241.0 | 130.0 | 1.85× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 280.0 | 1.86× faster |
| Output reuse: tan | 512 × 3, float64 | 5,800.0 | 3,120.0 | 1.86× faster |
| logical or | 1,024 elements | 754.4 | 405.7 | 1.86× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 4,000.0 | 2,150.0 | 1.86× faster |
| ndim | 3 elements | 160.0 | 86.0 | 1.86× faster |
| exp | 3 elements | 235.5 | 126.5 | 1.86× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 580.0 | 1.86× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,050.0 | 1,100.0 | 1.86× faster |
| remainder | 3 elements | 256.2 | 137.4 | 1.86× faster |
| Output reuse: cos | 512 × 3, float64 | 5,510.0 | 2,955.0 | 1.86× faster |
| diagonal | 32 × 32 | 529.0 | 283.5 | 1.87× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,500.0 | 1.87× faster |
| operator.right shift | 1,024 elements | 595.7 | 318.6 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,550.0 | 1.87× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 29,230.0 | 15,620.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,250.0 | 1,200.0 | 1.88× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 400.0 | 1.88× faster |
| not equal | 1,024 elements | 462.0 | 245.8 | 1.88× faster |
| 2D vector component-wise multiplication | pre-existing rows | 264.5 | 140.6 | 1.88× faster |
| floor | 1,024 elements | 370.3 | 196.8 | 1.88× faster |
| ndim | 1,024 elements | 159.0 | 84.5 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| fmin.different | 1,024 elements | 456.5 | 242.5 | 1.88× faster |
| frombuffer | 3 elements | 218.5 | 116.0 | 1.88× faster |
| linalg.norm | 1,024 elements | 1,178.2 | 625.4 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,700.0 | 6,200.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 270.0 | 1.89× faster |
| 2D vector addition | pre-existing rows | 265.6 | 140.4 | 1.89× faster |
| Arguments: take clip | 8 × 3, float64 | 835.0 | 440.0 | 1.90× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 950.0 | 500.0 | 1.90× faster |
| trunc | 1,024 elements | 437.5 | 230.0 | 1.90× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 310.0 | 1.90× faster |
| rint | 3 elements | 236.0 | 124.0 | 1.90× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 400.0 | 210.0 | 1.90× faster |
| Output reuse: arccos | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,100.0 | 5,300.0 | 1.91× faster |
| signbit | 1,024 elements | 367.0 | 192.5 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,500.0 | 5,500.0 | 1.91× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: fmin | 512 × 3, float64 | 840.0 | 440.0 | 1.91× faster |
| copy | 3 elements | 302.0 | 158.0 | 1.91× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 11,950.0 | 6,250.0 | 1.91× faster |
| integer pow | 1,024 elements, int64 | 1,528.8 | 799.3 | 1.91× faster |
| Output reuse: sinh | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,050.0 | 5,250.0 | 1.91× faster |
| integer true divide | 1,024 elements, int64 | 1,208.2 | 631.1 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 11,300.0 | 5,900.0 | 1.92× faster |
| Array protocol: pickle | 3 int64 elements | 3,798.1 | 1,982.7 | 1.92× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,150.0 | 600.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 3D vector component-wise multiplication | pre-existing rows | 269.9 | 140.7 | 1.92× faster |
| array split | 3 elements | 3,850.0 | 2,006.5 | 1.92× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,900.0 | 6,200.0 | 1.92× faster |
| 3D vector addition | pre-existing rows | 272.5 | 141.9 | 1.92× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,100.0 | 6,300.0 | 1.92× faster |
| arcsin | 3 elements | 245.0 | 127.5 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,300.0 | 1.92× faster |
| expm1 | 1,024 elements | 3,902.0 | 2,029.0 | 1.92× faster |
| interp.periodic | 1,024 elements | 24,983.5 | 12,978.5 | 1.92× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,750.0 | 1.93× faster |
| isfinite | 1,024 elements | 397.5 | 206.0 | 1.93× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 30,025.0 | 15,550.0 | 1.93× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 290.0 | 1.93× faster |
| 3D vector subtraction | pre-existing rows | 272.3 | 141.0 | 1.93× faster |
| integer operator.subtract | 1,024 elements, int64 | 517.1 | 267.7 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 225.0 | 116.4 | 1.93× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| bincount | 1,024 elements | 1,258.0 | 649.5 | 1.94× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,650.0 | 1.94× faster |
| divide | 3 elements | 248.4 | 128.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,300.0 | 1,700.0 | 1.94× faster |
| integer divide | 1,024 elements, int64 | 1,209.6 | 622.8 | 1.94× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 16,900.0 | 8,700.0 | 1.94× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,900.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 5,800.0 | 1.95× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,800.0 | 1.95× faster |
| square | 1,024 elements | 434.0 | 222.5 | 1.95× faster |
| log1p | 3 elements | 249.0 | 127.5 | 1.95× faster |
| true divide | 3 elements | 237.2 | 121.4 | 1.95× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 10,950.0 | 5,600.0 | 1.96× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,950.0 | 5,600.0 | 1.96× faster |
| rint | 1,024 elements | 419.0 | 214.0 | 1.96× faster |
| log10 | 1,024 elements | 5,303.5 | 2,708.5 | 1.96× faster |
| integer power | 1,024 elements, int64 | 1,486.3 | 758.9 | 1.96× faster |
| Output reuse: right shift | 8 × 3, int64 | 490.0 | 250.0 | 1.96× faster |
| Output reuse: sin | 512 × 3, float64 | 5,850.0 | 2,980.0 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,400.0 | 2,750.0 | 1.96× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 380.0 | 193.5 | 1.96× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,500.0 | 1.97× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,810.0 | 920.0 | 1.97× faster |
| Output reuse: not equal | 512 × 3, float64 | 650.0 | 330.0 | 1.97× faster |
| arctan | 3 elements | 249.0 | 126.0 | 1.98× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,305.0 | 4,200.0 | 1.98× faster |
| squeeze | 1 × 16 × 64 | 233.5 | 118.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,700.0 | 5,400.0 | 1.98× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,700.0 | 5,400.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,700.0 | 6,400.0 | 1.98× faster |
| sinh | 3 elements | 249.5 | 125.5 | 1.99× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 855.0 | 430.0 | 1.99× faster |
| fmin.different | 3 elements | 240.0 | 120.5 | 1.99× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,236.4 | 618.3 | 2.00× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,000.0 | 500.0 | 2.00× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 2,000.0 | 2.00× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,200.0 | 2,600.0 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,300.0 | 1,650.0 | 2.00× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,800.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,100.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place right shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 860.0 | 430.0 | 2.00× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 460.0 | 230.0 | 2.00× faster |
| Output reuse: left shift | 8 × 3, int64 | 500.0 | 250.0 | 2.00× faster |
| integer divmod | 3 elements, int64 | 551.7 | 275.7 | 2.00× faster |
| integer operator.power | 1,024 elements, int64 | 1,601.4 | 800.2 | 2.00× faster |
| 2D vector subtraction | pre-existing rows | 279.6 | 139.6 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,050.0 | 5,500.0 | 2.01× faster |
| logical xor | 3 elements | 256.4 | 127.4 | 2.01× faster |
| column stack | 1,024 elements | 1,693.0 | 840.5 | 2.01× faster |
| abs | 1,024 elements | 391.0 | 194.1 | 2.01× faster |
| operator.divmod | 3 elements | 595.4 | 295.4 | 2.02× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 32,255.0 | 16,000.0 | 2.02× faster |
| Output reuse: clip | 512 × 3, float64 | 1,880.0 | 930.0 | 2.02× faster |
| Array method: astype | 3 elements | 218.5 | 107.5 | 2.03× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,050.0 | 1,500.0 | 2.03× faster |
| frombuffer | 1,024 elements | 235.0 | 115.5 | 2.03× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,850.0 | 1,400.0 | 2.04× faster |
| integer negative | 1,024 elements, int64 | 370.5 | 180.7 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,900.0 | 1,900.0 | 2.05× faster |
| negative | 1,024 elements | 369.9 | 180.1 | 2.05× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,300.0 | 8,400.0 | 2.06× faster |
| arcsinh | 3 elements | 258.5 | 125.5 | 2.06× faster |
| copy | 1,024 elements | 485.5 | 235.5 | 2.06× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 640.0 | 310.0 | 2.06× faster |
| floor | 3 elements | 220.7 | 106.9 | 2.06× faster |
| integer pow | 3 elements, int64 | 241.2 | 116.8 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 31,295.0 | 15,140.0 | 2.07× faster |
| signbit | 3 elements | 243.0 | 117.5 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,450.0 | 2.07× faster |
| where(condition): 1d | 512 elements | 1,200.0 | 580.0 | 2.07× faster |
| Output reuse: invert | 512 × 3, int64 | 600.0 | 290.0 | 2.07× faster |
| arctan2 | 3 elements | 260.3 | 125.7 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 580.0 | 280.0 | 2.07× faster |
| arange | 3 elements | 284.8 | 137.4 | 2.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,570.0 | 3,650.0 | 2.07× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 1,350.0 | 2.07× faster |
| isfinite | 3 elements | 245.0 | 118.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| absolute | 1,024 elements | 373.7 | 179.8 | 2.08× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,250.0 | 600.0 | 2.08× faster |
| Output reuse: hypot | 8 × 3, float64 | 500.0 | 240.0 | 2.08× faster |
| integer add | 1,024 elements, int64 | 477.6 | 229.1 | 2.08× faster |
| Arguments: take wrap | 8 × 3, float64 | 855.0 | 410.0 | 2.09× faster |
| greater equal | 3 elements | 249.3 | 119.5 | 2.09× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,100.0 | 5,800.0 | 2.09× faster |
| normalize | 1,024 elements | 1,861.9 | 892.3 | 2.09× faster |
| split | 3 elements | 4,347.5 | 2,083.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,600.0 | 2,200.0 | 2.09× faster |
| floor divide | 3 elements | 263.0 | 125.7 | 2.09× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 500.0 | 2.10× faster |
| isnan | 3 elements | 247.0 | 117.5 | 2.10× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 12,000.0 | 5,700.0 | 2.11× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 190.0 | 2.11× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 5,600.0 | 2.11× faster |
| not equal | 3 elements | 247.3 | 117.2 | 2.11× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,800.0 | 1,800.0 | 2.11× faster |
| Arguments: astype dtype | 8 × 3, float64 | 275.0 | 130.0 | 2.12× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,600.0 | 1,700.0 | 2.12× faster |
| 3D vector component-wise division | pre-existing rows | 258.7 | 122.0 | 2.12× faster |
| logical or | 3 elements | 252.2 | 118.8 | 2.12× faster |
| Output reuse: divide | 8 × 3, float64 | 425.0 | 200.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,700.0 | 5,500.0 | 2.13× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 11,700.0 | 5,500.0 | 2.13× faster |
| Array method: max | 1,024 elements | 503.9 | 236.7 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,300.0 | 1,550.0 | 2.13× faster |
| integer operator.add | 1,024 elements, int64 | 486.2 | 228.2 | 2.13× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| logical not | 1,024 elements | 710.3 | 332.7 | 2.13× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,700.0 | 2,200.0 | 2.14× faster |
| hypot | 3 elements | 244.2 | 114.1 | 2.14× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,500.0 | 2,100.0 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 10,500.0 | 4,900.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| empty like | 1,024 elements | 237.0 | 110.0 | 2.15× faster |
| bitwise and | 3 elements | 244.6 | 113.5 | 2.16× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,900.0 | 3,200.0 | 2.16× faster |
| isscalar | 1,024 elements | 528.5 | 245.0 | 2.16× faster |
| minimum | 3 elements | 245.2 | 113.6 | 2.16× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,040.0 | 480.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| ceil | 3 elements | 220.6 | 101.8 | 2.17× faster |
| maximum | 3 elements | 245.9 | 113.4 | 2.17× faster |
| isinf | 3 elements | 256.0 | 118.0 | 2.17× faster |
| Output reuse: exp | 512 × 3, float64 | 4,610.0 | 2,120.0 | 2.17× faster |
| 2D vector component-wise division | pre-existing rows | 259.5 | 119.3 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,440.0 | 1,120.0 | 2.18× faster |
| bitwise or | 3 elements | 242.6 | 111.3 | 2.18× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,650.0 | 2.18× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,100.0 | 2.18× faster |
| left shift | 3 elements | 255.0 | 116.8 | 2.18× faster |
| Output reuse: left shift | 512 × 3, int64 | 830.0 | 380.0 | 2.18× faster |
| Output reuse: right shift | 512 × 3, int64 | 830.0 | 380.0 | 2.18× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,900.0 | 2,700.0 | 2.19× faster |
| logical and | 3 elements | 251.7 | 115.1 | 2.19× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,850.0 | 1,300.0 | 2.19× faster |
| integer floor divide | 3 elements, int64 | 241.2 | 110.0 | 2.19× faster |
| size | 3 elements | 196.5 | 89.5 | 2.20× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,300.0 | 5,600.0 | 2.20× faster |
| isscalar | 3 elements | 537.5 | 244.5 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place left shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| in-place right shift | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| Output reuse: multiply | 8 × 3, float64 | 440.0 | 200.0 | 2.20× faster |
| size | 1,024 elements | 198.0 | 90.0 | 2.20× faster |
| tan | 1,024 elements | 4,587.3 | 2,084.2 | 2.20× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,300.0 | 2.21× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,500.0 | 4,300.0 | 2.21× faster |
| integer greater | 3 elements, int64 | 254.2 | 115.0 | 2.21× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| right shift | 3 elements | 241.5 | 109.2 | 2.21× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| integer less equal | 3 elements, int64 | 244.1 | 110.1 | 2.22× faster |
| sin | 1,024 elements | 3,932.5 | 1,771.8 | 2.22× faster |
| tan | 3 elements | 228.0 | 102.6 | 2.22× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,290.0 | 580.0 | 2.22× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| integer greater equal | 3 elements, int64 | 258.4 | 115.8 | 2.23× faster |
| integer equal | 3 elements, int64 | 243.9 | 109.2 | 2.23× faster |
| integer subtract | 3 elements, int64 | 246.2 | 110.1 | 2.24× faster |
| integer operator.negative | 1,024 elements, int64 | 406.2 | 181.6 | 2.24× faster |
| greater | 3 elements | 249.0 | 111.3 | 2.24× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,700.0 | 2,100.0 | 2.24× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,250.0 | 2.24× faster |
| bitwise xor | 3 elements | 247.9 | 110.6 | 2.24× faster |
| less equal | 3 elements | 249.3 | 111.2 | 2.24× faster |
| integer not equal | 3 elements, int64 | 244.3 | 108.9 | 2.24× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,800.0 | 5,700.0 | 2.25× faster |
| cos | 3 elements | 233.9 | 104.1 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,150.0 | 1,400.0 | 2.25× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 5,400.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 400.0 | 2.25× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 800.0 | 2.25× faster |
| Array method: min | 1,024 elements | 505.6 | 224.4 | 2.25× faster |
| Output reuse: add | 8 × 3, float64 | 440.0 | 195.0 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 440.0 | 195.0 | 2.26× faster |
| Output reuse: subtract | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| integer positive | 3 elements, int64 | 220.2 | 97.2 | 2.27× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,950.0 | 1,300.0 | 2.27× faster |
| positive | 3 elements | 220.6 | 97.2 | 2.27× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,750.0 | 1,210.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,600.0 | 5,100.0 | 2.27× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 11,600.0 | 5,100.0 | 2.27× faster |
| integer less | 3 elements, int64 | 253.4 | 111.4 | 2.27× faster |
| integer operator.bitwise and | 3 elements, int64 | 270.3 | 118.6 | 2.28× faster |
| less | 3 elements | 250.1 | 109.7 | 2.28× faster |
| sin | 3 elements | 225.5 | 98.9 | 2.28× faster |
| integer add | 3 elements, int64 | 240.6 | 105.5 | 2.28× faster |
| Output reuse: fmax | 8 × 3, float64 | 435.0 | 190.0 | 2.29× faster |
| integer multiply | 3 elements, int64 | 240.6 | 105.0 | 2.29× faster |
| Output reuse: take | 512 × 3, float64 | 2,120.0 | 925.0 | 2.29× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,515.0 | 660.0 | 2.30× faster |
| integer power | 3 elements, int64 | 256.5 | 111.6 | 2.30× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,540.0 | 670.0 | 2.30× faster |
| column stack | 3 elements | 1,146.0 | 498.5 | 2.30× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,900.0 | 4,300.0 | 2.30× faster |
| integer abs | 3 elements, int64 | 219.6 | 95.3 | 2.30× faster |
| vstack | 1,024 elements | 1,655.0 | 716.5 | 2.31× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,065.0 | 460.0 | 2.32× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: maximum | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| arccos | 3 elements | 222.4 | 96.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| equal | 3 elements | 260.6 | 111.7 | 2.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| bitwise not | 3 elements | 217.2 | 92.8 | 2.34× faster |
| integer remainder | 3 elements, int64 | 247.6 | 105.7 | 2.34× faster |
| integer mod | 3 elements, int64 | 259.8 | 110.8 | 2.34× faster |
| logical not | 3 elements | 227.9 | 97.0 | 2.35× faster |
| invert | 1,024 elements | 448.6 | 190.7 | 2.35× faster |
| 2D vector absolute value | pre-existing rows | 216.5 | 92.0 | 2.35× faster |
| copysign | 1,024 elements | 741.0 | 314.5 | 2.36× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| bitwise invert | 3 elements | 228.0 | 96.7 | 2.36× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 550.0 | 2.36× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,650.0 | 2.36× faster |
| invert | 3 elements | 219.6 | 92.8 | 2.37× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,045.0 | 440.0 | 2.38× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 950.0 | 400.0 | 2.38× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,200.0 | 2.38× faster |
| integer operator.power | 3 elements, int64 | 274.0 | 115.0 | 2.38× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,100.0 | 1,300.0 | 2.38× faster |
| integer minimum | 3 elements, int64 | 239.4 | 100.3 | 2.39× faster |
| nonzero | 3 elements | 428.5 | 179.5 | 2.39× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,150.0 | 900.0 | 2.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,700.0 | 5,300.0 | 2.40× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,950.0 | 2,900.0 | 2.40× faster |
| operator.floordiv | 3 elements | 273.2 | 113.9 | 2.40× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 500.0 | 2.40× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| integer operator.less equal | 3 elements, int64 | 265.0 | 110.2 | 2.40× faster |
| integer positive | 1,024 elements, int64 | 440.9 | 183.1 | 2.41× faster |
| integer maximum | 3 elements, int64 | 241.3 | 100.1 | 2.41× faster |
| result type | 1,024 elements | 172.7 | 71.6 | 2.41× faster |
| integer operator.equal | 3 elements, int64 | 265.3 | 109.6 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 439.5 | 181.5 | 2.42× faster |
| result type | 3 elements | 165.2 | 68.2 | 2.42× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,700.0 | 700.0 | 2.43× faster |
| round.decimals | 3 elements | 1,584.5 | 652.0 | 2.43× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,020.0 | 830.0 | 2.43× faster |
| Output reuse: stack | 512 × 3, float64 | 5,015.0 | 2,060.0 | 2.43× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,900.0 | 2.44× faster |
| integer operator.less | 3 elements, int64 | 271.5 | 111.4 | 2.44× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,415.0 | 990.0 | 2.44× faster |
| operator.left shift | 3 elements | 269.4 | 110.3 | 2.44× faster |
| integer operator.not equal | 3 elements, int64 | 267.6 | 109.5 | 2.44× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| operator.right shift | 3 elements | 267.0 | 109.2 | 2.45× faster |
| operator.xor | 3 elements | 271.0 | 110.5 | 2.45× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,700.0 | 1,100.0 | 2.45× faster |
| integer operator.greater equal | 3 elements, int64 | 268.3 | 109.3 | 2.45× faster |
| diag | 32 elements | 969.5 | 394.5 | 2.46× faster |
| sign | 3 elements | 230.7 | 93.8 | 2.46× faster |
| integer negative | 3 elements, int64 | 230.6 | 93.6 | 2.46× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,500.0 | 2.47× faster |
| bitwise not | 1,024 elements | 447.5 | 181.2 | 2.47× faster |
| integer operator.bitwise or | 3 elements, int64 | 272.5 | 110.3 | 2.47× faster |
| Arguments: tobytes order | 512 × 3, float64 | 840.0 | 340.0 | 2.47× faster |
| integer abs | 1,024 elements, int64 | 464.9 | 188.1 | 2.47× faster |
| integer absolute | 3 elements, int64 | 224.2 | 90.6 | 2.47× faster |
| searchsorted | 1,024 elements | 9,211.5 | 3,717.5 | 2.48× faster |
| bitwise invert | 1,024 elements | 448.7 | 181.0 | 2.48× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 5,000.0 | 2.48× faster |
| repeat | 1,024 elements | 1,875.0 | 755.0 | 2.48× faster |
| 3D vector absolute value | pre-existing rows | 218.6 | 87.9 | 2.49× faster |
| abs | 3 elements | 235.0 | 94.4 | 2.49× faster |
| integer operator.subtract | 3 elements, int64 | 269.8 | 108.3 | 2.49× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,500.0 | 4,200.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,000.0 | 800.0 | 2.50× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,000.0 | 800.0 | 2.50× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 180.0 | 2.50× faster |
| Array method: prod | 3 elements | 440.5 | 176.0 | 2.50× faster |
| vstack | 3 elements | 1,257.0 | 501.5 | 2.51× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 7,680.0 | 3,060.0 | 2.51× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.0 | 4,200.0 | 2.51× faster |
| unravel index | 3 elements | 534.5 | 212.5 | 2.52× faster |
| negative | 3 elements | 221.4 | 88.0 | 2.52× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 4,050.0 | 2.52× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,600.0 | 4,200.0 | 2.52× faster |
| integer operator.invert | 1,024 elements, int64 | 475.2 | 188.2 | 2.52× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| absolute | 3 elements | 222.5 | 87.8 | 2.53× faster |
| around.decimals | 3 elements | 1,628.0 | 642.0 | 2.54× faster |
| integer operator.positive | 1,024 elements, int64 | 462.6 | 182.3 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D vector unary plus | pre-existing rows | 237.5 | 93.5 | 2.54× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 4,800.0 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,100.0 | 2.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 3,950.0 | 1,550.0 | 2.55× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| Output reuse: round | 8 × 3, float64 | 740.0 | 290.0 | 2.55× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.multiply | 3 elements, int64 | 265.0 | 103.5 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 13,200.0 | 5,150.0 | 2.56× faster |
| arcsinh | 1,024 elements | 6,934.0 | 2,705.0 | 2.56× faster |
| integer operator.greater | 3 elements, int64 | 281.1 | 109.6 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,500.0 | 3,700.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,900.0 | 1,900.0 | 2.58× faster |
| integer operator.add | 3 elements, int64 | 266.0 | 103.1 | 2.58× faster |
| cos | 1,024 elements | 4,210.3 | 1,631.5 | 2.58× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,200.0 | 2.58× faster |
| sqrt | 3 elements | 226.2 | 87.5 | 2.59× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,060.0 | 410.0 | 2.59× faster |
| diag | 3 elements | 761.5 | 293.5 | 2.59× faster |
| integer operator.remainder | 3 elements, int64 | 270.0 | 104.0 | 2.60× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,851.0 | 711.0 | 2.60× faster |
| shape | 3 elements | 181.0 | 69.5 | 2.60× faster |
| integer operator.absolute | 3 elements, int64 | 239.9 | 92.1 | 2.60× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,300.0 | 2.61× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,000.0 | 4,600.0 | 2.61× faster |
| reshape | 1,024 elements | 506.0 | 193.5 | 2.61× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,550.0 | 2.62× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| integer operator.invert | 3 elements, int64 | 236.4 | 90.3 | 2.62× faster |
| bool | scalar 1,024 | 186.0 | 71.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 800.0 | 2.62× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,050.0 | 400.0 | 2.62× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,050.0 | 400.0 | 2.62× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,340.0 | 510.0 | 2.63× faster |
| array equiv | 1,024 elements | 1,331.0 | 506.5 | 2.63× faster |
| integer operator.negative | 3 elements, int64 | 242.1 | 91.9 | 2.63× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,100.0 | 2.64× faster |
| shape | 1,024 elements | 182.0 | 69.0 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,750.0 | 1,800.0 | 2.64× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,250.0 | 2.64× faster |
| where(condition): 2d | 512 × 2 | 4,145.0 | 1,570.0 | 2.64× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,850.0 | 700.0 | 2.64× faster |
| integer operator.absolute | 1,024 elements, int64 | 465.6 | 176.0 | 2.65× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,085.0 | 410.0 | 2.65× faster |
| integer operator.positive | 3 elements, int64 | 237.8 | 89.8 | 2.65× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 1,000.0 | 2.65× faster |
| full | 1,024 elements | 737.5 | 278.0 | 2.65× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,090.0 | 410.0 | 2.66× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,830.0 | 1,440.0 | 2.66× faster |
| Output reuse: sum | 512 × 3, float64 | 4,770.0 | 1,790.0 | 2.66× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 900.0 | 2.67× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 900.0 | 2.67× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,550.0 | 1,700.0 | 2.68× faster |
| bool | scalar 3 | 187.5 | 70.0 | 2.68× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 297.5 | 111.0 | 2.68× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,740.0 | 1,390.0 | 2.69× faster |
| arccos | 1,024 elements | 4,280.1 | 1,590.0 | 2.69× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 1,940.0 | 720.0 | 2.69× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,110.0 | 410.0 | 2.71× faster |
| array equal | 1,024 elements | 1,117.5 | 412.5 | 2.71× faster |
| eye | 2 × 2 | 747.0 | 275.5 | 2.71× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 700.0 | 2.71× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 1,900.0 | 700.0 | 2.71× faster |
| eye | 32 × 32 | 1,090.0 | 401.0 | 2.72× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,260.0 | 830.0 | 2.72× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,090.0 | 400.0 | 2.72× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,000.0 | 2,200.0 | 2.73× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,550.0 | 1,300.0 | 2.73× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 10,530.0 | 3,840.0 | 2.74× faster |
| Array method: max | 3 elements | 398.2 | 145.0 | 2.75× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 400.0 | 2.75× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 400.0 | 2.75× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 16,100.0 | 5,850.0 | 2.75× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,640.0 | 595.0 | 2.76× faster |
| 3D vector unary plus | pre-existing rows | 248.2 | 90.0 | 2.76× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,050.0 | 2.76× faster |
| transpose | 16 × 64 | 309.5 | 112.0 | 2.76× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,700.0 | 1,700.0 | 2.76× faster |
| 3D vector negation | pre-existing rows | 239.3 | 86.2 | 2.78× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 850.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,500.0 | 900.0 | 2.78× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 1,850.0 | 665.0 | 2.78× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,270.0 | 815.0 | 2.79× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,400.0 | 2.79× faster |
| transpose | 1 × 3 | 312.0 | 112.0 | 2.79× faster |
| Arguments: reshape copy | 8 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| Output reuse: positive | 512 × 3, float64 | 810.0 | 290.0 | 2.79× faster |
| Array method: min | 3 elements | 396.5 | 141.7 | 2.80× faster |
| sinh | 1,024 elements | 6,481.0 | 2,313.5 | 2.80× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,350.0 | 4,400.0 | 2.81× faster |
| Array method: any | 3 elements | 731.5 | 260.5 | 2.81× faster |
| 2D vector negation | pre-existing rows | 240.5 | 85.5 | 2.81× faster |
| outer | 1,024 elements | 6,450.0 | 2,291.5 | 2.81× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 660.0 | 2.82× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,930.0 | 5,295.0 | 2.82× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 790.0 | 280.0 | 2.82× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| array equiv | 3 elements | 1,066.5 | 376.0 | 2.84× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| Arguments: unique equal nan | 512 elements | 7,330.0 | 2,580.0 | 2.84× faster |
| Arguments: index range | 512 × 3, float64 | 17,945.0 | 6,315.0 | 2.84× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,700.0 | 950.0 | 2.84× faster |
| full like | 1,024 elements | 868.0 | 304.0 | 2.86× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,300.0 | 2,200.0 | 2.86× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,185.0 | 410.0 | 2.89× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,900.0 | 1,000.0 | 2.90× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 5,950.0 | 2,050.0 | 2.90× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 4,160.0 | 1,430.0 | 2.91× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,690.0 | 580.0 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,750.0 | 600.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,200.0 | 5,200.0 | 2.92× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,000.0 | 4,100.0 | 2.93× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 850.0 | 2.94× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,650.0 | 900.0 | 2.94× faster |
| nanmax | 1,024 elements, finite/NaN | 1,819.5 | 614.0 | 2.96× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 14,849.5 | 5,000.0 | 2.97× faster |
| Arguments: std correction | 512 × 3, float64 | 14,840.0 | 4,995.0 | 2.97× faster |
| sort | 3 elements, non-monotonic | 576.5 | 194.0 | 2.97× faster |
| ones | 1,024 elements | 820.4 | 275.5 | 2.98× faster |
| Arguments: interp period | 512 elements | 9,595.0 | 3,220.0 | 2.98× faster |
| trace | 1 × 3 | 751.5 | 251.5 | 2.99× faster |
| reshape | 3 elements | 519.0 | 173.5 | 2.99× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,700.0 | 900.0 | 3.00× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 650.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,000.0 | 1,000.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,099.5 | 3.00× faster |
| nanmin | 1,024 elements, finite/NaN | 1,844.5 | 614.5 | 3.00× faster |
| nonzero | 1,024 elements | 2,428.0 | 808.0 | 3.00× faster |
| Output reuse: sinh | 512 × 3, float64 | 9,750.0 | 3,230.0 | 3.02× faster |
| Output reuse: std | 512 × 3, float64 | 15,585.0 | 5,160.0 | 3.02× faster |
| Array protocol: reversed | 1,024 int64 elements | 21,395.5 | 7,078.7 | 3.02× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,360.0 | 780.0 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,900.0 | 4,900.0 | 3.04× faster |
| squared distance | 1,024 elements | 1,273.5 | 417.5 | 3.05× faster |
| int64 | scalar 3 | 215.5 | 70.5 | 3.06× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 850.0 | 3.06× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,050.0 | 6,200.0 | 3.07× faster |
| Output reuse: stack | 8 × 3, float64 | 1,690.0 | 550.0 | 3.07× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| array equal | 3 elements | 846.5 | 275.0 | 3.08× faster |
| trace | 32 × 32 | 782.5 | 254.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,850.0 | 600.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| count nonzero | 3 elements | 236.0 | 76.5 | 3.08× faster |
| flatnonzero | 1,024 elements | 2,680.5 | 868.0 | 3.09× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,100.0 | 680.0 | 3.09× faster |
| fliplr | 1,024 elements | 272.0 | 88.0 | 3.09× faster |
| int64 | scalar 1,024 | 215.0 | 69.5 | 3.09× faster |
| intp | scalar 3 | 215.0 | 69.5 | 3.09× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,350.0 | 3.11× faster |
| intp | scalar 1,024 | 216.0 | 69.5 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 6,200.0 | 3.11× faster |
| Arguments: std dtype | 512 × 3, float64 | 15,584.9 | 5,000.0 | 3.12× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,650.0 | 850.0 | 3.12× faster |
| all | 1,024 elements | 1,392.3 | 446.4 | 3.12× faster |
| diff | 1,024 elements | 1,752.0 | 561.5 | 3.12× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 7,200.0 | 2,300.0 | 3.13× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| divmod | 3 elements | 549.8 | 175.2 | 3.14× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 399.3 | 127.2 | 3.14× faster |
| fliplr | 3 elements | 275.5 | 87.5 | 3.15× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 190.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 850.0 | 3.18× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,500.0 | 1,100.0 | 3.18× faster |
| Array protocol: iter | 1,024 int64 elements | 23,111.0 | 7,260.9 | 3.18× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,910.0 | 600.0 | 3.18× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,625.0 | 510.0 | 3.19× faster |
| stack | 1,024 elements | 1,801.1 | 564.3 | 3.19× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,400.0 | 1,999.5 | 3.20× faster |
| Output reuse: clip | 8 × 3, float64 | 1,410.0 | 440.0 | 3.20× faster |
| Array protocol: iter | 3 int64 elements | 453.4 | 141.4 | 3.21× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 16,400.0 | 5,100.0 | 3.22× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 7,400.0 | 2,300.0 | 3.22× faster |
| cumprod | 1,024 elements | 4,414.8 | 1,371.9 | 3.22× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,100.0 | 650.0 | 3.23× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,100.0 | 3.24× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 14,900.0 | 4,600.0 | 3.24× faster |
| frombuffer.offset | 3 elements | 413.0 | 127.5 | 3.24× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 800.0 | 3.25× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,500.0 | 2,000.0 | 3.25× faster |
| flatnonzero | 3 elements | 760.0 | 233.5 | 3.25× faster |
| random.randint | 1,024 elements | 9,072.0 | 2,786.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,850.0 | 2,100.0 | 3.26× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,050.0 | 4,600.0 | 3.27× faster |
| frombuffer.offset | 1,024 elements | 419.5 | 128.0 | 3.28× faster |
| Array method: sum | 1,024 elements | 549.9 | 167.7 | 3.28× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,100.0 | 1,250.0 | 3.28× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,250.0 | 380.0 | 3.29× faster |
| Arguments: index range | 8 × 3, float64 | 1,450.0 | 440.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,300.0 | 3.31× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,650.0 | 800.0 | 3.31× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 16,900.0 | 5,100.0 | 3.31× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,000.0 | 600.0 | 3.33× faster |
| broadcast arrays | 1,024 elements | 925.0 | 277.0 | 3.34× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,700.0 | 2,300.0 | 3.35× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,250.0 | 3.36× faster |
| broadcast arrays | 3 elements | 924.0 | 275.0 | 3.36× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,400.0 | 1,900.0 | 3.37× faster |
| positive | 1,024 elements | 639.1 | 189.7 | 3.37× faster |
| random.rand | 3 elements | 438.0 | 130.0 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| isneginf | 1,024 elements | 1,195.0 | 353.5 | 3.38× faster |
| argmax | 1,024 elements | 1,091.0 | 322.5 | 3.38× faster |
| diff | 3 elements | 1,362.0 | 402.5 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,100.0 | 1,800.0 | 3.39× faster |
| linspace: dtype=float64 | 512 samples | 3,290.0 | 970.0 | 3.39× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,400.0 | 1,000.0 | 3.40× faster |
| matmul | 3 elements | 461.0 | 135.4 | 3.40× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,150.0 | 2,100.0 | 3.40× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,800.0 | 6,100.0 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,250.0 | 950.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,230.0 | 650.0 | 3.43× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,100.0 | 900.0 | 3.44× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,170.0 | 630.0 | 3.44× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,240.0 | 650.0 | 3.45× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 550.0 | 3.45× faster |
| Arguments: searchsorted right | 512 elements | 780.0 | 225.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| Output reuse: mean | 512 × 3, float64 | 5,910.0 | 1,700.0 | 3.48× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 4,000.0 | 1,150.0 | 3.48× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 2,020.0 | 580.0 | 3.48× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,100.0 | 1,750.0 | 3.49× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 7,000.0 | 2,000.0 | 3.50× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,000.0 | 6,000.0 | 3.50× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,050.0 | 300.0 | 3.50× faster |
| Arguments: full like shape | 8 × 3, float64 | 840.0 | 240.0 | 3.50× faster |
| Output reuse: argmax | 8 × 3, float64 | 770.0 | 220.0 | 3.50× faster |
| vecdot | 3 elements | 398.5 | 113.5 | 3.51× faster |
| moveaxis | 1 × 3 | 2,059.0 | 586.0 | 3.51× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| Output reuse: argmin | 8 × 3, float64 | 780.0 | 220.0 | 3.55× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| identity | 32 × 32 | 1,386.0 | 389.0 | 3.56× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,400.0 | 950.0 | 3.58× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,620.0 | 1,570.0 | 3.58× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,185.0 | 610.0 | 3.58× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,100.0 | 1,700.0 | 3.59× faster |
| Array method: any | 1,024 elements | 919.5 | 256.0 | 3.59× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,800.0 | 500.0 | 3.60× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 830.0 | 230.0 | 3.61× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,805.0 | 500.0 | 3.61× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 512.3 | 141.3 | 3.63× faster |
| meshgrid | two 32-element vectors | 7,950.5 | 2,191.0 | 3.63× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,105.0 | 580.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 6,900.0 | 1,900.0 | 3.63× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,780.0 | 490.0 | 3.63× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,200.0 | 1,700.0 | 3.65× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 6,950.0 | 1,900.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Array protocol: repr | 1,024 int64 elements | 20,164.0 | 5,463.2 | 3.69× faster |
| linspace: dtype=int64 | 512 samples | 4,005.0 | 1,085.0 | 3.69× faster |
| Array method: sum | 3 elements | 386.3 | 104.6 | 3.69× faster |
| ravel multi index | 3 elements | 641.0 | 173.5 | 3.69× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 850.0 | 230.0 | 3.70× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,110.0 | 570.0 | 3.70× faster |
| linspace: retstep=True | 512 samples | 3,110.0 | 840.0 | 3.70× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 509.1 | 137.4 | 3.71× faster |
| stack | 3 elements | 1,392.0 | 374.9 | 3.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,600.0 | 700.0 | 3.71× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,710.0 | 460.0 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 515.7 | 138.4 | 3.73× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,100.0 | 1,100.0 | 3.73× faster |
| ones like | 1,024 elements | 1,047.5 | 281.0 | 3.73× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,000.0 | 800.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: radians | 512 × 3, float64 | 1,690.0 | 450.0 | 3.76× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 521.7 | 138.9 | 3.76× faster |
| Arguments: ones like shape | 8 × 3, float64 | 865.0 | 230.0 | 3.76× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,885.0 | 500.0 | 3.77× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,400.0 | 900.0 | 3.78× faster |
| 3D vector addition | indexed row, tuple as right operand | 525.4 | 138.9 | 3.78× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,420.0 | 3,810.0 | 3.78× faster |
| ix  | 1,024 elements | 1,740.9 | 459.9 | 3.79× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,900.0 | 500.0 | 3.80× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| rollaxis | 16 × 64 | 501.5 | 131.0 | 3.83× faster |
| rollaxis | 1 × 3 | 503.5 | 131.5 | 3.83× faster |
| Output reuse: var | 512 × 3, float64 | 14,225.0 | 3,710.0 | 3.83× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 3,100.0 | 3.84× faster |
| linspace: dtype=bool | 512 samples | 3,575.0 | 930.0 | 3.84× faster |
| hstack | 1,024 elements | 1,381.3 | 359.3 | 3.84× faster |
| where | 1,024 elements | 1,058.4 | 275.0 | 3.85× faster |
| broadcast shapes | 1,024 elements | 894.0 | 232.0 | 3.85× faster |
| integer operator.matmul | 3 elements, int64 | 465.6 | 120.5 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,200.0 | 1,600.0 | 3.88× faster |
| moveaxis | 16 × 64 | 2,308.5 | 594.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 900.0 | 3.89× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 3,035.0 | 780.0 | 3.89× faster |
| 2D vector addition | indexed row, tuple as right operand | 509.6 | 130.7 | 3.90× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 1,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,700.0 | 3,000.0 | 3.90× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 3,000.0 | 3.90× faster |
| deg2rad | 1,024 elements | 1,186.5 | 304.2 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 8,990.0 | 2,300.0 | 3.91× faster |
| broadcast shapes | 3 elements | 915.5 | 233.5 | 3.92× faster |
| 2D vector addition | indexed row, tuple as left operand | 529.5 | 134.8 | 3.93× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 504.8 | 128.5 | 3.93× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 280.0 | 3.93× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,150.0 | 800.0 | 3.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,245.0 | 570.0 | 3.94× faster |
| 3D vector addition | indexed row, tuple as left operand | 548.3 | 139.0 | 3.94× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 517.5 | 131.1 | 3.95× faster |
| where | 3 elements | 503.8 | 127.4 | 3.95× faster |
| ix  | 3 elements | 1,770.6 | 446.8 | 3.96× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 526.2 | 132.7 | 3.97× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,290.0 | 1,330.0 | 3.98× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 2,000.0 | 500.0 | 4.00× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,360.0 | 340.0 | 4.00× faster |
| distance | 1,024 elements | 1,727.4 | 431.2 | 4.01× faster |
| take | 3 elements | 686.5 | 171.0 | 4.01× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,970.0 | 1,230.0 | 4.04× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,320.0 | 1,315.0 | 4.05× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,500.0 | 370.0 | 4.05× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,990.0 | 1,230.0 | 4.06× faster |
| expand dims | 3 elements | 1,185.0 | 291.5 | 4.07× faster |
| Arguments: var correction | 512 × 3, float64 | 14,405.0 | 3,540.0 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 538.2 | 132.1 | 4.07× faster |
| radians | 1,024 elements | 1,194.3 | 292.9 | 4.08× faster |
| 2D vector subtraction | existing row, tuple as left operand | 430.9 | 105.2 | 4.10× faster |
| Arguments: searchsorted right | 8 elements | 780.0 | 190.0 | 4.11× faster |
| expand dims | 1,024 elements | 1,184.5 | 288.5 | 4.11× faster |
| matmul | 1,024 elements | 888.8 | 216.3 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| 2D vector addition | existing row, tuple as right operand | 437.5 | 106.3 | 4.12× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 850.0 | 4.12× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,300.0 | 800.0 | 4.12× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 564.4 | 136.6 | 4.13× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 555.9 | 134.3 | 4.14× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,740.0 | 420.0 | 4.14× faster |
| broadcast to | 3 elements | 1,586.5 | 382.5 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 549.3 | 132.1 | 4.16× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 432.9 | 103.7 | 4.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| 2D vector subtraction | existing row, tuple as right operand | 430.8 | 103.0 | 4.18× faster |
| 2D vector addition | existing row, tuple as left operand | 434.9 | 103.9 | 4.19× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,100.0 | 500.0 | 4.20× faster |
| integer divide | 3 elements, int64 | 509.5 | 121.3 | 4.20× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,200.0 | 2,900.0 | 4.21× faster |
| broadcast to | 1,024 elements | 1,621.5 | 384.5 | 4.22× faster |
| identity | 2 × 2 | 1,242.0 | 294.5 | 4.22× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,350.0 | 320.0 | 4.22× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 432.5 | 102.5 | 4.22× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,355.0 | 6,950.0 | 4.22× faster |
| 3D vector subtraction | existing row, tuple as left operand | 448.5 | 105.9 | 4.24× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,600.0 | 850.0 | 4.24× faster |
| Output reuse: amax | 512 × 3, float64 | 8,475.0 | 2,000.0 | 4.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| full like | 3 elements | 601.0 | 141.0 | 4.26× faster |
| isposinf | 1,024 elements | 1,507.0 | 353.0 | 4.27× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,330.0 | 310.0 | 4.29× faster |
| Output reuse: prod | 512 × 3, float64 | 4,300.0 | 1,000.0 | 4.30× faster |
| operator.matmul | 3 elements | 428.5 | 99.5 | 4.31× faster |
| 3D vector addition | existing row, tuple as right operand | 463.3 | 107.3 | 4.32× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 441.2 | 102.0 | 4.33× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,690.0 | 390.0 | 4.33× faster |
| unique: return index | 512 elements | 9,030.0 | 2,080.0 | 4.34× faster |
| integer true divide | 3 elements, int64 | 526.9 | 121.3 | 4.34× faster |
| Arguments: var dtype | 512 × 3, float64 | 15,210.0 | 3,500.0 | 4.35× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 29,105.0 | 6,685.0 | 4.35× faster |
| Arguments: array split axis | 512 × 3, float64 | 3,970.0 | 910.0 | 4.36× faster |
| 3D vector subtraction | existing row, tuple as right operand | 447.2 | 102.5 | 4.36× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 450.8 | 103.1 | 4.37× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,500.0 | 800.0 | 4.38× faster |
| 3D vector addition | existing row, tuple as left operand | 455.8 | 104.1 | 4.38× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 180.0 | 4.39× faster |
| cumsum | 1,024 elements | 4,443.0 | 1,011.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,100.0 | 700.0 | 4.43× faster |
| ptp | 1,024 elements | 1,662.5 | 375.0 | 4.43× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 593.2 | 133.5 | 4.44× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 459.7 | 102.8 | 4.47× faster |
| around | 1,024 elements | 946.5 | 211.5 | 4.48× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,130.0 | 5,815.0 | 4.49× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,050.0 | 900.0 | 4.50× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| full | 3 elements | 506.5 | 112.5 | 4.50× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,390.0 | 530.0 | 4.51× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 471.3 | 104.4 | 4.51× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 445.4 | 98.4 | 4.53× faster |
| Array method: all | 3 elements | 654.7 | 144.3 | 4.54× faster |
| clip | 1,024 elements | 1,628.8 | 357.3 | 4.56× faster |
| integer operator.true divide | 3 elements, int64 | 559.9 | 122.7 | 4.56× faster |
| repeat | 3 elements | 627.5 | 137.5 | 4.56× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,690.0 | 370.0 | 4.57× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,295.0 | 720.0 | 4.58× faster |
| 2D vector cross product | pre-existing rows | 331.9 | 72.5 | 4.58× faster |
| round | 1,024 elements | 868.4 | 189.3 | 4.59× faster |
| zeros like: dtype=float | 8 elements | 780.0 | 170.0 | 4.59× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,470.0 | 320.0 | 4.59× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 28,575.0 | 6,220.0 | 4.59× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,850.0 | 620.0 | 4.60× faster |
| meshgrid | two 3-element vectors | 7,251.5 | 1,576.0 | 4.60× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,385.0 | 1,600.0 | 4.62× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,185.0 | 900.0 | 4.65× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,705.0 | 1,010.0 | 4.66× faster |
| linspace: endpoint=False | 512 samples | 2,890.0 | 620.0 | 4.66× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 210.0 | 4.67× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 464.0 | 99.4 | 4.67× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,880.0 | 400.0 | 4.70× faster |
| argwhere | 1,024 elements | 3,478.5 | 739.2 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 700.0 | 4.71× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 700.0 | 4.71× faster |
| operator.matmul | 1,024 elements | 870.5 | 184.5 | 4.72× faster |
| 3D vector dot product | pre-existing rows | 362.1 | 76.7 | 4.72× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 180.0 | 4.72× faster |
| dot | 3 elements | 353.2 | 73.9 | 4.78× faster |
| interp.unordered | 3 elements | 570.5 | 119.0 | 4.79× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 750.0 | 4.80× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 200.0 | 4.85× faster |
| zeros like: dtype=float | 512 elements | 970.0 | 200.0 | 4.85× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,610.0 | 950.0 | 4.85× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,020.0 | 210.0 | 4.86× faster |
| 2D vector dot product | pre-existing rows | 354.9 | 72.8 | 4.88× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,250.0 | 2,300.0 | 4.89× faster |
| interp | 3 elements | 570.0 | 116.5 | 4.89× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,770.0 | 360.0 | 4.92× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,970.0 | 1,000.0 | 4.97× faster |
| degrees | 1,024 elements | 1,182.3 | 236.8 | 4.99× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| rad2deg | 1,024 elements | 1,188.4 | 237.4 | 5.01× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,010.0 | 200.0 | 5.05× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,040.0 | 205.0 | 5.07× faster |
| dot | 1,024 elements | 835.8 | 164.3 | 5.09× faster |
| array | 1,024 elements | 19,402.0 | 3,804.4 | 5.10× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,560.0 | 500.0 | 5.12× faster |
| Array method: mean | 1,024 elements | 1,609.0 | 314.0 | 5.12× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,460.0 | 480.0 | 5.12× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 2,000.0 | 390.0 | 5.13× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| 3D vector squared length | pre-existing rows | 385.3 | 74.1 | 5.20× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,900.0 | 750.0 | 5.20× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,730.0 | 330.0 | 5.24× faster |
| Output reuse: nanmin | 512 × 3, float64 | 8,990.0 | 1,710.0 | 5.26× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,700.0 | 700.0 | 5.29× faster |
| determinant | 32 × 32 | 6,205.9 | 1,172.3 | 5.29× faster |
| inner | 1,024 elements | 937.5 | 177.0 | 5.30× faster |
| linalg.det | 32 × 32 | 6,222.4 | 1,174.4 | 5.30× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,750.0 | 330.0 | 5.30× faster |
| Output reuse: isneginf | 8 × 3, float64 | 850.0 | 160.0 | 5.31× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,290.0 | 430.0 | 5.33× faster |
| Array method: mean | 3 elements | 1,393.0 | 261.5 | 5.33× faster |
| inner | 3 elements | 487.0 | 91.0 | 5.35× faster |
| squared length | 1,024 elements | 826.5 | 154.0 | 5.37× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,015.0 | 560.0 | 5.38× faster |
| amin | 1,024 elements | 1,033.6 | 191.0 | 5.41× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 240.0 | 5.46× faster |
| std | 1,024 elements | 6,060.5 | 1,108.5 | 5.47× faster |
| Output reuse: nansum | 512 × 3, float64 | 6,910.0 | 1,260.0 | 5.48× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 5,135.0 | 930.0 | 5.52× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,260.0 | 590.0 | 5.53× faster |
| 2D vector squared length | pre-existing rows | 395.7 | 70.0 | 5.65× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,670.0 | 470.0 | 5.68× faster |
| Output reuse: prod | 8 × 3, float64 | 1,250.0 | 220.0 | 5.68× faster |
| argmin | 1,024 elements | 1,076.0 | 188.0 | 5.72× faster |
| diagflat | 32 elements | 2,580.5 | 450.0 | 5.73× faster |
| Output reuse: amax | 8 × 3, float64 | 1,385.0 | 240.0 | 5.77× faster |
| amax | 1,024 elements | 1,090.0 | 187.8 | 5.80× faster |
| Output reuse: all | 8 × 3, float64 | 1,280.0 | 220.0 | 5.82× faster |
| Array protocol: contains | 1,024 int64 elements | 1,185.6 | 203.3 | 5.83× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,060.0 | 180.0 | 5.89× faster |
| ravel multi index | 1,024 elements | 3,789.5 | 643.5 | 5.89× faster |
| around | 3 elements | 739.5 | 125.0 | 5.92× faster |
| squared length | 3 elements | 414.9 | 69.9 | 5.94× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 220.0 | 5.95× faster |
| isclose | 1,024 elements | 10,527.5 | 1,766.5 | 5.96× faster |
| Output reuse: amin | 8 × 3, float64 | 1,375.0 | 230.0 | 5.98× faster |
| Arguments: unique options | 512 elements | 16,585.0 | 2,770.0 | 5.99× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,000.0 | 500.0 | 6.00× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,640.0 | 1,770.0 | 6.01× faster |
| Output reuse: amin | 512 × 3, float64 | 8,490.0 | 1,410.0 | 6.02× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,365.0 | 1,720.0 | 6.03× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,715.0 | 1,280.0 | 6.03× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,665.0 | 1,760.0 | 6.06× faster |
| unique: return index, return counts, return inverse | 512 elements | 17,100.0 | 2,820.0 | 6.06× faster |
| hstack | 3 elements | 900.7 | 148.2 | 6.08× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,050.0 | 500.0 | 6.10× faster |
| ones | 3 elements | 551.0 | 90.0 | 6.12× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,350.0 | 220.0 | 6.14× faster |
| zeros like | 1,024 elements | 921.3 | 149.7 | 6.15× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,685.0 | 430.0 | 6.24× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,805.0 | 445.0 | 6.30× faster |
| Arguments: sort descending | 8 × 3, float64 | 2,025.0 | 320.0 | 6.33× faster |
| argmax | 3 elements | 790.5 | 123.5 | 6.40× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,455.0 | 2,080.0 | 6.47× faster |
| outer | 3 elements | 1,090.0 | 168.5 | 6.47× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,680.0 | 410.0 | 6.54× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,230.0 | 800.0 | 6.54× faster |
| sum | 1,024 elements | 1,110.2 | 169.7 | 6.54× faster |
| argmin | 3 elements | 806.0 | 123.0 | 6.55× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,780.0 | 270.0 | 6.59× faster |
| ones like | 3 elements | 772.0 | 117.0 | 6.60× faster |
| diagflat | 3 elements | 2,327.0 | 351.5 | 6.62× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,060.0 | 160.0 | 6.62× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,260.0 | 190.0 | 6.63× faster |
| random.uniform | 3 elements | 1,195.0 | 179.0 | 6.68× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,275.0 | 190.0 | 6.71× faster |
| ptp | 3 elements | 1,363.0 | 201.0 | 6.78× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,305.0 | 190.0 | 6.87× faster |
| unique: return index | 8 elements | 2,920.0 | 420.0 | 6.95× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,740.0 | 250.0 | 6.96× faster |
| tile | 1,024 elements | 2,228.0 | 320.0 | 6.96× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,720.0 | 3,980.0 | 6.96× faster |
| searchsorted | 3 elements | 675.5 | 96.0 | 7.04× faster |
| argsort | 3 elements, non-monotonic | 944.5 | 134.0 | 7.05× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,890.0 | 410.0 | 7.05× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 7,100.0 | 1,000.0 | 7.10× faster |
| allclose | 1,024 elements | 11,747.5 | 1,651.5 | 7.11× faster |
| linspace: dtype=int64 | 8 samples | 3,320.0 | 465.0 | 7.14× faster |
| linspace: dtype=bool | 8 samples | 3,080.0 | 430.0 | 7.16× faster |
| isneginf | 3 elements | 834.5 | 115.5 | 7.23× faster |
| any | 3 elements | 1,207.0 | 166.5 | 7.25× faster |
| linspace | 1,024 elements | 3,421.3 | 471.6 | 7.25× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,750.0 | 240.0 | 7.29× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,300.0 | 1,000.0 | 7.30× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,395.0 | 3,600.0 | 7.33× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 390.0 | 7.38× faster |
| round | 3 elements | 672.8 | 90.8 | 7.41× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 7,450.0 | 1,000.0 | 7.45× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,410.0 | 1,665.0 | 7.45× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,660.1 | 3,440.0 | 7.46× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,655.0 | 3,410.0 | 7.52× faster |
| prod | 3 elements | 965.5 | 126.0 | 7.66× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,900.0 | 900.0 | 7.67× faster |
| zeros like | 3 elements | 670.7 | 86.5 | 7.75× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,800.0 | 1,000.0 | 7.80× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,505.0 | 3,640.0 | 7.83× faster |
| linspace: retstep=True | 8 samples | 2,665.0 | 340.0 | 7.84× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,100.0 | 140.0 | 7.86× faster |
| nansum | 1,024 elements, finite/NaN | 4,427.5 | 561.5 | 7.89× faster |
| linspace: endpoint=False | 8 samples | 2,450.0 | 310.0 | 7.90× faster |
| cumsum | 3 elements | 1,064.0 | 134.5 | 7.91× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 28,710.0 | 3,610.0 | 7.95× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,570.0 | 3,440.0 | 8.01× faster |
| indices | 2 × 2 | 1,670.0 | 207.5 | 8.05× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 900.0 | 8.11× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,600.0 | 800.0 | 8.25× faster |
| Arguments: interp period | 8 elements | 5,775.0 | 700.0 | 8.25× faster |
| interp.unordered | 1,024 elements | 44,769.0 | 5,391.5 | 8.30× faster |
| amax | 3 elements | 909.8 | 108.8 | 8.36× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,385.0 | 165.0 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 649.3 | 77.2 | 8.41× faster |
| 3D vector squared distance | pre-existing rows | 618.0 | 73.1 | 8.45× faster |
| any | 1,024 elements | 1,400.5 | 165.5 | 8.46× faster |
| mean | 1,024 elements | 1,880.5 | 222.0 | 8.47× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 28,945.1 | 3,410.0 | 8.49× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,400.0 | 750.0 | 8.53× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,880.0 | 220.0 | 8.55× faster |
| interp.periodic | 3 elements | 5,590.0 | 653.5 | 8.55× faster |
| amin | 3 elements | 917.4 | 106.6 | 8.61× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,810.0 | 210.0 | 8.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,900.0 | 800.0 | 8.62× faster |
| 2D vector length (norm) | pre-existing rows | 749.6 | 86.7 | 8.65× faster |
| isposinf | 3 elements | 1,023.5 | 117.5 | 8.71× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,200.0 | 700.0 | 8.86× faster |
| squared distance | 3 elements | 653.1 | 73.6 | 8.87× faster |
| sum | 3 elements | 945.4 | 106.5 | 8.88× faster |
| cumprod | 3 elements | 985.6 | 110.3 | 8.94× faster |
| 3D vector length (norm) | pre-existing rows | 748.5 | 83.4 | 8.97× faster |
| roll | 1,024 elements | 4,533.5 | 504.0 | 9.00× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,815.0 | 200.0 | 9.07× faster |
| cross | 1,024 × 3 | 17,105.5 | 1,862.7 | 9.18× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 6,900.0 | 750.0 | 9.20× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 6,900.0 | 750.0 | 9.20× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,450.0 | 700.0 | 9.21× faster |
| clip | 3 elements | 1,302.7 | 139.0 | 9.37× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,100.0 | 650.0 | 9.38× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,600.0 | 700.0 | 9.43× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,360.0 | 250.0 | 9.44× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,370.0 | 250.0 | 9.48× faster |
| fabs | 1,024 elements | 2,178.0 | 228.0 | 9.55× faster |
| Output reuse: any | 512 × 3, float64 | 4,880.0 | 510.0 | 9.57× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,630.0 | 170.0 | 9.59× faster |
| Output reuse: mean | 8 × 3, float64 | 2,330.0 | 240.0 | 9.71× faster |
| linalg.norm | 3 elements | 775.6 | 79.6 | 9.74× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 6,900.0 | 700.0 | 9.86× faster |
| 2D vector distance | pre-existing rows | 1,031.9 | 103.8 | 9.94× faster |
| 3D vector distance | pre-existing rows | 1,078.5 | 107.9 | 10.00× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,000.0 | 600.0 | 10.00× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 7,000.0 | 700.0 | 10.00× faster |
| distance | 3 elements | 1,057.0 | 103.6 | 10.20× faster |
| all | 3 elements | 1,139.2 | 109.9 | 10.37× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,644.0 | 1,886.5 | 10.41× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,300.0 | 600.0 | 10.50× faster |
| nansum | 3 elements, finite/NaN | 2,319.0 | 219.0 | 10.59× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,080.0 | 290.0 | 10.62× faster |
| Output reuse: all | 512 × 3, float64 | 5,010.0 | 470.0 | 10.66× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,450.0 | 600.0 | 10.75× faster |
| mean | 3 elements | 1,684.0 | 156.0 | 10.79× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,500.0 | 600.0 | 10.83× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,010.0 | 180.0 | 11.17× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,550.0 | 765.0 | 11.18× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,841.5 | 1,655.5 | 11.38× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,950.0 | 600.0 | 11.58× faster |
| Output reuse: std | 8 × 3, float64 | 5,510.0 | 465.0 | 11.85× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,775.0 | 230.0 | 12.07× faster |
| Output reuse: var | 8 × 3, float64 | 5,290.0 | 430.0 | 12.30× faster |
| normalize | 3 elements | 1,153.1 | 91.1 | 12.66× faster |
| linalg.det | 3 × 3 | 1,495.8 | 117.4 | 12.74× faster |
| determinant | 3 × 3 | 1,500.5 | 117.2 | 12.80× faster |
| linspace | 3 elements | 2,491.2 | 190.3 | 13.09× faster |
| mean method: out | 512 × 4 × 3, float64 | 28,870.0 | 2,180.0 | 13.24× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 28,915.0 | 2,180.0 | 13.26× faster |
| 2D vector normalization | pre-existing rows | 1,189.2 | 87.2 | 13.64× faster |
| mean function: out | 512 × 4 × 3, float64 | 27,925.0 | 2,040.0 | 13.69× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 28,390.0 | 2,060.0 | 13.78× faster |
| 3D vector normalization | pre-existing rows | 1,232.3 | 89.1 | 13.83× faster |
| roll | 3 elements | 4,417.0 | 318.5 | 13.87× faster |
| tile | 3 elements | 2,006.0 | 141.5 | 14.18× faster |
| unique: return counts | 8 elements | 5,260.0 | 370.0 | 14.22× faster |
| Arguments: unique equal nan | 8 elements | 5,250.0 | 365.0 | 14.38× faster |
| argwhere | 3 elements | 1,558.6 | 107.6 | 14.49× faster |
| random.randint | 3 elements | 3,539.5 | 240.0 | 14.75× faster |
| nanmax | 3 elements, finite/NaN | 1,675.0 | 109.5 | 15.30× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,075.0 | 525.0 | 15.38× faster |
| Array protocol: contains | 3 int64 elements | 1,010.9 | 64.6 | 15.65× faster |
| Arguments: var correction | 8 × 3, float64 | 5,365.0 | 340.0 | 15.78× faster |
| nanmin | 3 elements, finite/NaN | 1,740.5 | 109.5 | 15.89× faster |
| unique: return index, return counts, return inverse | 8 elements | 9,230.0 | 580.0 | 15.91× faster |
| Arguments: std correction | 8 × 3, float64 | 5,655.0 | 350.0 | 16.16× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,725.0 | 350.0 | 16.36× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,600.0 | 1,560.0 | 16.41× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,950.0 | 360.0 | 16.53× faster |
| Arguments: unique options | 8 elements | 8,640.0 | 520.0 | 16.62× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 28,275.0 | 1,650.0 | 17.14× faster |
| Arguments: std ddof | 8 × 3, float64 | 6,000.0 | 350.0 | 17.14× faster |
| sum function: out | 512 × 4 × 3, float64 | 26,490.0 | 1,530.0 | 17.31× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,655.0 | 320.0 | 17.67× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 28,070.0 | 1,550.0 | 18.11× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,200.0 | 800.0 | 20.25× faster |
| unique | 3 elements | 4,800.0 | 206.6 | 23.23× faster |
| std | 3 elements | 5,184.5 | 218.5 | 23.73× faster |
| unique: axis=0, return counts | 512 × 2 | 136,605.0 | 4,475.0 | 30.53× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,364.9 | 630.0 | 30.74× faster |
| isclose | 3 elements | 8,490.0 | 270.0 | 31.44× faster |
| unique: axis=0, return index | 8 × 2 | 16,055.0 | 510.0 | 31.48× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,655.0 | 4,510.0 | 33.40× faster |
| unique: axis=0, return counts | 8 × 2 | 17,965.0 | 520.0 | 34.55× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 21,930.0 | 630.0 | 34.81× faster |
| unique: axis=0, return index | 512 × 2 | 141,515.0 | 3,830.0 | 36.95× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 202,459.9 | 4,990.0 | 40.57× faster |
| allclose | 3 elements | 9,514.0 | 147.0 | 64.72× faster |
| 3D vector cross product | pre-existing rows | 11,036.5 | 90.3 | 122.22× faster |
| cross | 3 elements | 11,087.5 | 90.5 | 122.51× faster |
| Array protocol: repr | 3 int64 elements | 13,621.0 | 104.4 | 130.47× faster |
| coplanar | 4 points | 15,258.0 | 50.5 | 302.14× faster |
| coplanar | 1,024 points | 734,486.3 | 977.5 | 751.39× faster |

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
