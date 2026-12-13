# nvarray full benchmark (aarch64, linux)

**2026-12-12 21:12 MST** · **3994 benchmark measurements** · **1997 NumPy comparisons**

nvarray faster than NumPy: **1990/1997**
Median nvarray vs NumPy: **2.29× faster** · Average nvarray vs NumPy: **3.95× faster**

Times are medians in nanoseconds. The comparison reports how many times faster or slower nvarray is than NumPy.
Summary statistics use NumPy time divided by nvarray time for each comparable row; average is the arithmetic mean.
Rows are sorted slowest nvarray-to-NumPy ratio first. Rows without a NumPy comparison appear last.
**NumPy wins** marks a row where NumPy is faster than nvarray.

| Operation | Inputs | NumPy (ns) | nvarray (ns) | nvarray vs NumPy |
|:---|:---|---:|---:|:---|
| Array protocol: len **NumPy wins** | 1,024 int64 elements | 53.8 | 55.6 | 1.03× slower |
| asarray **NumPy wins** | 1,024 elements | 66.5 | 68.5 | 1.03× slower |
| ascontiguousarray **NumPy wins** | 3 elements | 67.0 | 69.0 | 1.03× slower |
| asarray **NumPy wins** | 3 elements | 66.0 | 67.5 | 1.02× slower |
| ascontiguousarray **NumPy wins** | 1,024 elements | 67.5 | 68.5 | 1.01× slower |
| Array protocol: len **NumPy wins** | 3 int64 elements | 53.4 | 53.5 | 1.00× slower |
| Arguments: array copy | 512 × 3, float64 | 140.0 | 140.0 | same speed |
| Array method: tobytes | 1,024 elements | 223.5 | 218.1 | 1.02× faster |
| Array method: tolist | 3 elements | 128.3 | 124.4 | 1.03× faster |
| Array method: tolist.rows.int | 1,024 × 3 int64 | 71,920.6 | 68,533.6 | 1.05× faster |
| Array method: tolist | 1,024 elements | 16,313.1 | 15,405.0 | 1.06× faster |
| Array method: tolist.rows | 1,024 × 3 float64 | 85,171.6 | 80,408.6 | 1.06× faster |
| Arguments: asarray copy | 512 × 3, float64 | 150.0 | 140.0 | 1.07× faster |
| Arguments: array copy | 8 × 3, float64 | 140.0 | 130.0 | 1.08× faster |
| Array method: tolistoftuples.int | 1,024 × 3 int64 | 57,623.1 | 53,376.1 | 1.08× faster |
| Array protocol: reversed | 3 int64 elements | 271.3 | 248.8 | 1.09× faster |
| Array method: tolistoftuples | 1,024 × 3 float64 | 71,339.1 | 64,355.6 | 1.11× faster |
| 2D sqrt finite-domain | 48 × 64, float64, reversed | 1,368.7 | 1,225.0 | 1.12× faster |
| Array method: tolist.rows | 3 × 3 float64 | 220.5 | 194.5 | 1.13× faster |
| 2D sqrt finite-domain | 48 × 64, float64, contiguous | 1,271.1 | 1,112.5 | 1.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,450.0 | 1.14× faster |
| Arguments: astype copy | 8 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Arguments: astype copy | 512 × 3, float64 | 160.0 | 140.0 | 1.14× faster |
| Array method: transpose | 1,024 elements | 180.0 | 156.5 | 1.15× faster |
| Arguments: asarray copy | 8 × 3, float64 | 150.0 | 130.0 | 1.15× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,900.0 | 2,500.0 | 1.16× faster |
| Array method: tobytes | 3 elements | 102.1 | 87.7 | 1.16× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 2,400.0 | 1.17× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 2,400.0 | 1.17× faster |
| Array method: transpose | 3 elements | 186.0 | 157.0 | 1.18× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 8 × 8, float64 | 13,265.0 | 11,075.0 | 1.20× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 8 × 8, float64 | 13,010.0 | 10,835.0 | 1.20× faster |
| Output reuse: sqrt | 512 × 3, float64 | 835.0 | 695.0 | 1.20× faster |
| Array method: tolist.rows.int | 3 × 3 int64 | 146.0 | 121.0 | 1.21× faster |
| interp | 1,024 elements | 3,521.0 | 2,918.0 | 1.21× faster |
| fromiter | 1,024 elements | 14,244.5 | 11,717.0 | 1.22× faster |
| Output reuse: sign | 512 × 3, float64 | 1,010.0 | 830.0 | 1.22× faster |
| 2D arccos finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 800.0 | 1.25× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, reversed | 500.0 | 400.0 | 1.25× faster |
| Output reuse: isnan | 512 × 3, float64 | 470.0 | 370.0 | 1.27× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 8 × 8, float64 | 13,050.0 | 10,270.0 | 1.27× faster |
| Arguments: add casting unsafe | 512 × 3, float64 | 1,280.0 | 1,000.0 | 1.28× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D add with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D multiply with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 700.0 | 1.29× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 700.0 | 1.29× faster |
| arange | 1,024 elements | 626.2 | 485.2 | 1.29× faster |
| unique | 1,024 elements | 8,226.0 | 6,360.4 | 1.29× faster |
| Output reuse: isinf | 512 × 3, float64 | 480.0 | 370.0 | 1.30× faster |
| 2D axis 1 sum | 48 × 64 source, float64, reversed | 2,600.0 | 2,000.0 | 1.30× faster |
| zeros | 1,024 elements | 201.7 | 154.7 | 1.30× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,150.0 | 2,400.0 | 1.31× faster |
| squeeze | 1 × 3 | 243.0 | 184.5 | 1.32× faster |
| concatenate | 3 elements | 396.0 | 299.0 | 1.32× faster |
| Array method: reshape | 1,024 elements | 167.7 | 126.6 | 1.32× faster |
| integer operator.matmul | 1,024 elements, int64 | 1,343.3 | 1,009.3 | 1.33× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,200.0 | 2,400.0 | 1.33× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 750.0 | 1.33× faster |
| 2D cos finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arcsin finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D arctan finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D expm1 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D log2 finite-domain | 8 × 12, float64, contiguous | 800.0 | 600.0 | 1.33× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, contiguous | 9,400.0 | 7,000.0 | 1.34× faster |
| arctan | 1,024 elements | 3,469.5 | 2,580.0 | 1.34× faster |
| Array method: ravel | 3 elements | 113.6 | 84.3 | 1.35× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, reversed | 3,100.0 | 2,300.0 | 1.35× faster |
| Array method: ravel | 1,024 elements | 113.5 | 84.2 | 1.35× faster |
| Output reuse: arcsin | 512 × 3, float64 | 6,530.0 | 4,830.0 | 1.35× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, contiguous | 950.0 | 700.0 | 1.36× faster |
| 2D mod with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 700.0 | 1.36× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,500.0 | 1.36× faster |
| Arguments: meshgrid sparse | 8-element and 2-element vectors | 1,000.0 | 735.0 | 1.36× faster |
| multiply | 1,024 elements | 437.2 | 318.2 | 1.37× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,400.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D remainder with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 800.0 | 1.38× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, contiguous | 550.0 | 400.0 | 1.38× faster |
| in-place mod | 1,024 elements | 2,200.0 | 1,600.0 | 1.38× faster |
| sqrt | 1,024 elements | 575.1 | 418.2 | 1.38× faster |
| sign | 1,024 elements | 700.9 | 508.6 | 1.38× faster |
| hypot | 1,024 elements | 4,312.9 | 3,129.4 | 1.38× faster |
| Arguments: meshgrid sparse | 512-element and 2-element vectors | 1,010.0 | 730.0 | 1.38× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 650.0 | 1.38× faster |
| in-place power | 1,024 elements | 900.0 | 650.0 | 1.38× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,500.0 | 6,800.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 2,800.0 | 2,000.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, int64, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, transposed-strided | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, contiguous | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, float64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, int64, reversed | 700.0 | 500.0 | 1.40× faster |
| 2D Boolean mask assignment | 8 × 12, bool, reversed | 700.0 | 500.0 | 1.40× faster |
| sqrt out | 512 elements | 470.0 | 335.0 | 1.40× faster |
| minimum | 1,024 elements | 442.0 | 315.0 | 1.40× faster |
| divide | 1,024 elements | 455.2 | 323.9 | 1.41× faster |
| atleast 1d | 1,024 elements | 205.5 | 146.0 | 1.41× faster |
| count nonzero | 1,024 elements | 508.5 | 361.0 | 1.41× faster |
| flip | 3 elements | 368.0 | 260.5 | 1.41× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 2,050.0 | 1.41× faster |
| 2D sin finite-domain | 8 × 12, float64, contiguous | 850.0 | 600.0 | 1.42× faster |
| flip | 1,024 elements | 366.5 | 258.5 | 1.42× faster |
| 2D log finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 7,400.0 | 1.42× faster |
| divmod | 1,024 elements | 5,194.6 | 3,659.1 | 1.42× faster |
| Output reuse: divmod | 8 × 3, float64 | 810.0 | 570.0 | 1.42× faster |
| atleast 1d | 3 elements | 205.5 | 144.0 | 1.43× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 5,000.0 | 3,500.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D add with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D subtract with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D multiply with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D true divide with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D power with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D less equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 700.0 | 1.43× faster |
| 2D log1p finite-domain | 8 × 12, float64, contiguous | 1,000.0 | 700.0 | 1.43× faster |
| 2D where with reversed rows | 8 × 12 source, float64, reversed | 1,000.0 | 700.0 | 1.43× faster |
| operator.floordiv | 1,024 elements | 1,215.5 | 850.6 | 1.43× faster |
| Output reuse: divmod | 512 × 3, float64 | 7,470.0 | 5,200.0 | 1.44× faster |
| add | 1,024 elements | 439.9 | 304.5 | 1.44× faster |
| Arguments: fromiter count | 512 Python integers | 6,950.0 | 4,810.0 | 1.44× faster |
| 2D log2 finite-domain | 48 × 64, float64, reversed | 10,700.0 | 7,400.0 | 1.45× faster |
| log | 1,024 elements | 3,658.0 | 2,522.0 | 1.45× faster |
| maximum | 1,024 elements | 456.1 | 314.3 | 1.45× faster |
| Output reuse: isfinite | 512 × 3, float64 | 450.0 | 310.0 | 1.45× faster |
| 2D exp finite-domain | 8 × 12, float64, contiguous | 800.0 | 550.0 | 1.45× faster |
| Arguments: vecdot axes keepdims | 8 × 3, float64 | 700.0 | 480.0 | 1.46× faster |
| operator.divmod | 1,024 elements | 1,913.2 | 1,311.9 | 1.46× faster |
| true divide | 1,024 elements | 483.5 | 331.5 | 1.46× faster |
| integer floor divide | 1,024 elements, int64 | 1,181.6 | 809.4 | 1.46× faster |
| 2D remainder with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 650.0 | 1.46× faster |
| random.seed | seed value | 1,391.0 | 951.0 | 1.46× faster |
| log2 | 1,024 elements | 3,681.0 | 2,511.5 | 1.47× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 750.0 | 1.47× faster |
| 2D arccos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 750.0 | 1.47× faster |
| greater | 1,024 elements | 404.7 | 275.9 | 1.47× faster |
| Output reuse: abs | 512 × 3, float64 | 470.0 | 320.0 | 1.47× faster |
| Arguments: concatenate dtype | 512 × 3, float64 | 1,250.0 | 850.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 1,900.0 | 1.47× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,900.0 | 1.47× faster |
| logical xor | 1,024 elements | 858.2 | 581.4 | 1.48× faster |
| Output reuse: logical not | 8 × 3, float64 | 310.0 | 210.0 | 1.48× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,400.0 | 2,300.0 | 1.48× faster |
| concatenate | 1,024 elements | 728.5 | 492.0 | 1.48× faster |
| Output reuse: signbit | 512 × 3, float64 | 430.0 | 290.0 | 1.48× faster |
| Output reuse: arccos | 512 × 3, float64 | 6,770.0 | 4,560.0 | 1.48× faster |
| Output reuse: square | 512 × 3, float64 | 490.0 | 330.0 | 1.48× faster |
| Output reuse: log | 512 × 3, float64 | 5,570.0 | 3,750.0 | 1.49× faster |
| arcsin | 1,024 elements | 4,100.0 | 2,760.0 | 1.49× faster |
| Output reuse: arctan | 512 × 3, float64 | 5,230.0 | 3,520.0 | 1.49× faster |
| var | 1,024 elements | 5,676.0 | 3,815.0 | 1.49× faster |
| arctan2 | 1,024 elements | 8,400.0 | 5,641.3 | 1.49× faster |
| 2D log2 finite-domain | 48 × 64, float64, contiguous | 10,500.0 | 7,050.0 | 1.49× faster |
| subtract | 1,024 elements | 455.5 | 305.7 | 1.49× faster |
| sin out | 512 elements | 2,240.0 | 1,500.0 | 1.49× faster |
| Output reuse: hypot | 512 × 3, float64 | 5,000.0 | 3,340.0 | 1.50× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, contiguous, axis 1 | 900.0 | 600.0 | 1.50× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,300.0 | 2,200.0 | 1.50× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 4,800.0 | 3,200.0 | 1.50× faster |
| 2D subtract with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D floor divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D mod with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, contiguous | 1,200.0 | 800.0 | 1.50× faster |
| 2D power with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,200.0 | 800.0 | 1.50× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D not equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical and with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D logical or with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 900.0 | 600.0 | 1.50× faster |
| 2D tan finite-domain | 8 × 12, float64, contiguous | 900.0 | 600.0 | 1.50× faster |
| 2D where with reversed rows | 8 × 12 source, int64, contiguous | 1,050.0 | 700.0 | 1.50× faster |
| 2D where with reversed rows | 48 × 64 source, bool, transposed-strided | 2,400.0 | 1,600.0 | 1.50× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, bool, contiguous | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, float64, reversed | 600.0 | 400.0 | 1.50× faster |
| 2D negative-stride slice assignment | 8 × 12, int64, reversed | 600.0 | 400.0 | 1.50× faster |
| Output reuse: degrees | 8 × 3, float64 | 330.0 | 220.0 | 1.50× faster |
| Output reuse: log2 | 512 × 3, float64 | 5,565.0 | 3,710.0 | 1.50× faster |
| nvarray | 3 elements | 129.9 | 86.5 | 1.50× faster |
| empty | 1,024 elements | 150.2 | 99.8 | 1.51× faster |
| Array protocol: unpickle | 1,024 int64 elements | 2,770.2 | 1,839.1 | 1.51× faster |
| Array method: prod | 1,024 elements | 2,029.0 | 1,347.0 | 1.51× faster |
| vector norm: ord=3, axis=0 | 512 elements | 5,860.0 | 3,890.0 | 1.51× faster |
| integer operator.remainder | 1,024 elements, int64 | 1,665.2 | 1,102.8 | 1.51× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,450.0 | 1.52× faster |
| vector norm: ord=-2, axis=0 | 512 elements | 5,830.0 | 3,840.0 | 1.52× faster |
| Output reuse: bitwise or | 512 × 3, int64 | 790.0 | 520.0 | 1.52× faster |
| 2D reflected floor division | 48 × 64 int64, contiguous, scalar 17 | 3,800.0 | 2,500.0 | 1.52× faster |
| random.rand | 1,024 elements | 4,001.5 | 2,631.0 | 1.52× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,200.0 | 2,100.0 | 1.52× faster |
| Output reuse: arctan2 | 512 × 3, float64 | 11,020.0 | 7,230.0 | 1.52× faster |
| float64 | scalar 1,024 | 123.5 | 81.0 | 1.52× faster |
| empty | 3 elements | 124.2 | 81.4 | 1.53× faster |
| 2D arccos finite-domain | 48 × 64, float64, reversed | 13,600.0 | 8,900.0 | 1.53× faster |
| 2D log finite-domain | 48 × 64, float64, reversed | 10,700.0 | 7,000.0 | 1.53× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,700.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, contiguous, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| 2D reflected matrix multiplication | 48 × 64 int64, reversed, 3 × 48 left operand | 5,200.0 | 3,400.0 | 1.53× faster |
| float64 | scalar 3 | 124.0 | 81.0 | 1.53× faster |
| integer divmod | 1,024 elements, int64 | 1,875.9 | 1,225.2 | 1.53× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 4,750.0 | 3,100.0 | 1.53× faster |
| Output reuse: add | 512 × 3, float64 | 690.0 | 450.0 | 1.53× faster |
| Array method: reshape | 3 elements | 176.3 | 114.7 | 1.54× faster |
| integer mod | 1,024 elements, int64 | 1,699.4 | 1,104.8 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,000.0 | 650.0 | 1.54× faster |
| 2D not equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,000.0 | 650.0 | 1.54× faster |
| Arguments: vecdot axes keepdims | 512 × 3, float64 | 2,910.0 | 1,890.0 | 1.54× faster |
| Output reuse: power | 512 × 3, float64 | 10,120.0 | 6,570.0 | 1.54× faster |
| 2D where with reversed rows | 48 × 64 source, float64, reversed | 3,700.0 | 2,400.0 | 1.54× faster |
| Output reuse: trunc | 512 × 3, float64 | 510.0 | 330.0 | 1.55× faster |
| 2D arccos finite-domain | 48 × 64, float64, contiguous | 13,300.0 | 8,600.0 | 1.55× faster |
| Output reuse: rint | 512 × 3, float64 | 480.0 | 310.0 | 1.55× faster |
| Output reuse: bitwise and | 512 × 3, int64 | 790.0 | 510.0 | 1.55× faster |
| Output reuse: bitwise xor | 512 × 3, int64 | 790.0 | 510.0 | 1.55× faster |
| where(condition): 1d | 8 elements | 310.0 | 200.0 | 1.55× faster |
| Arguments: stack axis | 512 × 3, float64 | 3,710.0 | 2,390.0 | 1.55× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, contiguous, axis 0 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask selection | 8 × 12 source, float64, transposed-strided | 700.0 | 450.0 | 1.56× faster |
| 2D reflected XOR | 48 × 64 int64, contiguous, scalar 17 | 1,400.0 | 900.0 | 1.56× faster |
| 2D Boolean mask assignment | 8 × 12, bool, contiguous | 700.0 | 450.0 | 1.56× faster |
| Output reuse: floor | 512 × 3, float64 | 490.0 | 315.0 | 1.56× faster |
| Output reuse: subtract | 512 × 3, float64 | 700.0 | 450.0 | 1.56× faster |
| Arguments: take clip | 512 × 3, float64 | 1,860.0 | 1,195.0 | 1.56× faster |
| integer remainder | 1,024 elements, int64 | 1,704.7 | 1,094.9 | 1.56× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,600.0 | 1.56× faster |
| Output reuse: ceil | 512 × 3, float64 | 500.0 | 320.0 | 1.56× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| 2D prod reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 2,300.0 | 1.57× faster |
| less | 1,024 elements | 407.8 | 260.5 | 1.57× faster |
| 2D mean reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, reversed | 4,700.0 | 3,000.0 | 1.57× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D subtract with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D multiply with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D true divide with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D less equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 700.0 | 1.57× faster |
| 2D log1p finite-domain | 8 × 12, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 48 × 64 source, int64, contiguous | 3,300.0 | 2,100.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D where with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 700.0 | 1.57× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 700.0 | 1.57× faster |
| Output reuse: vecdot | 512 × 3, float64 | 2,690.0 | 1,710.0 | 1.57× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/int64, reversed inputs, strided output | 950.0 | 600.0 | 1.58× faster |
| Arguments: fromiter count | 8 Python integers | 570.0 | 360.0 | 1.58× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,700.0 | 1.59× faster |
| Output reuse: multiply | 512 × 3, float64 | 700.0 | 440.0 | 1.59× faster |
| iterable | 1,024 elements | 117.0 | 73.5 | 1.59× faster |
| Arguments: transpose axes | 8 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| Arguments: transpose axes | 512 × 3, float64 | 430.0 | 270.0 | 1.59× faster |
| Arguments: round decimals | 512 × 3, float64 | 2,230.0 | 1,400.0 | 1.59× faster |
| integer minimum | 1,024 elements, int64 | 421.6 | 264.6 | 1.59× faster |
| integer greater equal | 1,024 elements, int64 | 416.3 | 261.2 | 1.59× faster |
| Output reuse: negative | 512 × 3, float64 | 495.0 | 310.0 | 1.60× faster |
| integer maximum | 1,024 elements, int64 | 423.0 | 264.6 | 1.60× faster |
| integer less equal | 1,024 elements, int64 | 396.5 | 247.9 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, contiguous, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, int64, reversed, axis 0 | 800.0 | 500.0 | 1.60× faster |
| 2D Boolean mask selection | 8 × 12 source, bool, contiguous | 800.0 | 500.0 | 1.60× faster |
| in-place floor divide | 3 elements | 800.0 | 500.0 | 1.60× faster |
| in-place mod | 3 elements | 800.0 | 500.0 | 1.60× faster |
| Output reuse: radians | 8 × 3, float64 | 320.0 | 200.0 | 1.60× faster |
| subtract | 3 elements | 241.8 | 151.0 | 1.60× faster |
| integer less | 1,024 elements, int64 | 398.6 | 248.6 | 1.60× faster |
| Arguments: sort descending | 512 × 3, float64 | 6,940.0 | 4,320.0 | 1.61× faster |
| Array protocol: unpickle | 3 int64 elements | 2,522.9 | 1,569.8 | 1.61× faster |
| equal | 1,024 elements | 406.2 | 252.7 | 1.61× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,250.0 | 5,750.0 | 1.61× faster |
| 2D where with reversed rows | 48 × 64 source, int64, reversed | 3,700.0 | 2,300.0 | 1.61× faster |
| var | 3 elements | 5,189.5 | 3,221.5 | 1.61× faster |
| Output reuse: floor divide | 512 × 3, float64 | 7,530.0 | 4,670.0 | 1.61× faster |
| nvarray | 1,024 elements | 217.8 | 134.9 | 1.61× faster |
| 2D where with reversed rows | 8 × 12 source, bool, contiguous | 1,050.0 | 650.0 | 1.62× faster |
| fromiter | 3 elements | 456.5 | 282.5 | 1.62× faster |
| isnan | 1,024 elements | 391.5 | 242.0 | 1.62× faster |
| indices | 32 × 32 | 2,369.5 | 1,464.5 | 1.62× faster |
| integer greater | 1,024 elements, int64 | 400.2 | 247.3 | 1.62× faster |
| Arguments: bincount weights | 512 elements | 940.0 | 580.0 | 1.62× faster |
| iterable | 3 elements | 117.5 | 72.5 | 1.62× faster |
| Arguments: asarray dtype | 512 × 3, float64 | 730.0 | 450.0 | 1.62× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, contiguous, axis 0 | 1,300.0 | 800.0 | 1.62× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 800.0 | 1.62× faster |
| Arguments: bincount weights | 8 elements | 390.0 | 240.0 | 1.62× faster |
| Arguments: divmod partial out | 8 × 3, float64 | 910.0 | 560.0 | 1.62× faster |
| less equal | 1,024 elements | 424.7 | 261.3 | 1.63× faster |
| Array method: copy | 1,024 elements | 327.0 | 201.0 | 1.63× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 3,500.0 | 2,150.0 | 1.63× faster |
| vecdot | 1,024 elements | 858.0 | 527.0 | 1.63× faster |
| remainder | 1,024 elements | 5,104.7 | 3,131.3 | 1.63× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,300.0 | 5,700.0 | 1.63× faster |
| sum method: dtype=bool | 8 × 4 × 3, float64 | 1,240.0 | 760.0 | 1.63× faster |
| bincount | 3 elements | 253.0 | 155.0 | 1.63× faster |
| Arguments: diff boundaries | 512 × 3, float64 | 15,480.0 | 9,460.0 | 1.64× faster |
| Output reuse: bitwise xor | 8 × 3, int64 | 500.0 | 305.0 | 1.64× faster |
| floor divide | 1,024 elements | 4,879.2 | 2,972.6 | 1.64× faster |
| pow | 1,024 elements | 6,811.8 | 4,149.2 | 1.64× faster |
| Arguments: astype dtype | 512 × 3, float64 | 600.0 | 365.0 | 1.64× faster |
| isinf | 1,024 elements | 398.0 | 242.0 | 1.64× faster |
| 2D function less-than with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 850.0 | 1.65× faster |
| zeros | 3 elements | 136.1 | 82.6 | 1.65× faster |
| 2D remainder with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D mod with broadcast output | 512 × 3, float64/int64, contiguous | 9,400.0 | 5,700.0 | 1.65× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 3,300.0 | 2,000.0 | 1.65× faster |
| Arguments: ascontiguousarray dtype | 8 × 3, float64 | 380.0 | 230.0 | 1.65× faster |
| round.decimals | 1,024 elements | 2,263.0 | 1,361.5 | 1.66× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 2,100.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/float64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D less with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/int64, contiguous | 1,000.0 | 600.0 | 1.67× faster |
| 2D arctan finite-domain | 48 × 64, float64, contiguous | 9,500.0 | 5,700.0 | 1.67× faster |
| 2D arctan finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D expm1 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D log2 finite-domain | 8 × 12, float64, reversed | 1,000.0 | 600.0 | 1.67× faster |
| 2D where with reversed rows | 8 × 12 source, bool, transposed-strided | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected left shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected right shift | 48 × 64 int64, contiguous, scalar 17 | 1,500.0 | 900.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, contiguous, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| 2D reflected matrix multiplication | 8 × 12 int64, reversed, 3 × 8 left operand | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise and | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| in-place bitwise xor | 1,024 elements | 1,000.0 | 600.0 | 1.67× faster |
| Output reuse: square | 8 × 3, float64 | 300.0 | 180.0 | 1.67× faster |
| Output reuse: remainder | 512 × 3, float64 | 7,440.0 | 4,460.0 | 1.67× faster |
| integer operator.less | 1,024 elements, int64 | 413.9 | 248.1 | 1.67× faster |
| Output reuse: logical not | 512 × 3, float64 | 985.0 | 590.0 | 1.67× faster |
| mod | 1,024 elements | 5,133.9 | 3,073.9 | 1.67× faster |
| integer equal | 1,024 elements, int64 | 413.9 | 247.7 | 1.67× faster |
| integer operator.greater equal | 1,024 elements, int64 | 415.5 | 248.4 | 1.67× faster |
| Output reuse: log2 | 8 × 3, float64 | 385.0 | 230.0 | 1.67× faster |
| degrees | 3 elements | 217.3 | 129.8 | 1.67× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,150.0 | 1.67× faster |
| integer operator.equal | 1,024 elements, int64 | 415.1 | 247.8 | 1.68× faster |
| 2D expm1 finite-domain | 48 × 64, float64, contiguous | 11,400.0 | 6,800.0 | 1.68× faster |
| vector norm: ord=1, axis=0 | 512 elements | 1,370.0 | 815.0 | 1.68× faster |
| 2D expm1 finite-domain | 48 × 64, float64, reversed | 11,600.0 | 6,900.0 | 1.68× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 9,100.0 | 5,400.0 | 1.69× faster |
| Output reuse: maximum | 512 × 3, float64 | 860.0 | 510.0 | 1.69× faster |
| Output reuse: minimum | 512 × 3, float64 | 860.0 | 510.0 | 1.69× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,600.0 | 1.69× faster |
| rad2deg | 3 elements | 218.0 | 129.1 | 1.69× faster |
| 2D greater equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D not equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 650.0 | 1.69× faster |
| 2D where with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 650.0 | 1.69× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 650.0 | 1.69× faster |
| add | 3 elements | 245.6 | 145.1 | 1.69× faster |
| Output reuse: round | 512 × 3, float64 | 965.0 | 570.0 | 1.69× faster |
| Array method: astype | 1,024 elements | 478.1 | 282.1 | 1.69× faster |
| Output reuse: log | 8 × 3, float64 | 390.0 | 230.0 | 1.70× faster |
| deg2rad | 3 elements | 215.1 | 126.7 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, contiguous, axis 0 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, contiguous, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, float64, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, reversed, axis 1 | 850.0 | 500.0 | 1.70× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 3,400.0 | 2,000.0 | 1.70× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 5,100.0 | 3,000.0 | 1.70× faster |
| Output reuse: bitwise and | 8 × 3, int64 | 510.0 | 300.0 | 1.70× faster |
| frombuffer.writable | 1,024 elements | 212.5 | 125.0 | 1.70× faster |
| fabs | 3 elements | 233.0 | 137.0 | 1.70× faster |
| left shift | 1,024 elements | 533.5 | 313.6 | 1.70× faster |
| 2D arctan finite-domain | 48 × 64, float64, reversed | 9,700.0 | 5,700.0 | 1.70× faster |
| radians | 3 elements | 214.8 | 126.2 | 1.70× faster |
| 2D floor divide with broadcast output | 512 × 3, float64/int64, contiguous | 9,200.0 | 5,400.0 | 1.70× faster |
| around.decimals | 1,024 elements | 2,209.0 | 1,296.0 | 1.70× faster |
| Array method: flatten | 1,024 elements | 321.3 | 188.4 | 1.71× faster |
| Output reuse: signbit | 8 × 3, float64 | 290.0 | 170.0 | 1.71× faster |
| integer operator.greater | 1,024 elements, int64 | 423.9 | 248.4 | 1.71× faster |
| Output reuse: logical xor | 512 × 3, float64 | 1,280.0 | 750.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 3,500.0 | 2,050.0 | 1.71× faster |
| square | 3 elements | 234.0 | 137.0 | 1.71× faster |
| 2D log1p finite-domain | 48 × 64, float64, contiguous | 14,700.0 | 8,600.0 | 1.71× faster |
| take | 1,024 elements | 1,346.5 | 787.5 | 1.71× faster |
| Output reuse: divide | 512 × 3, float64 | 770.0 | 450.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D prod reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D power with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,200.0 | 700.0 | 1.71× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,400.0 | 1,400.0 | 1.71× faster |
| 2D axis 1 take | 48 × 64 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, reversed | 3,600.0 | 2,100.0 | 1.71× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, contiguous | 1,200.0 | 700.0 | 1.71× faster |
| 2D reflected floor division | 48 × 64 int64, reversed, scalar 17 | 4,200.0 | 2,450.0 | 1.71× faster |
| in-place power | 3 elements | 600.0 | 350.0 | 1.71× faster |
| Array method: copy | 3 elements | 169.9 | 99.0 | 1.72× faster |
| prod | 1,024 elements | 2,229.5 | 1,297.5 | 1.72× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,550.0 | 1.72× faster |
| array split | 1,024 elements | 4,389.0 | 2,549.0 | 1.72× faster |
| Array method: all | 1,024 elements | 829.9 | 481.3 | 1.72× faster |
| greater equal | 1,024 elements | 431.8 | 250.4 | 1.72× faster |
| Output reuse: arctan | 8 × 3, float64 | 380.0 | 220.0 | 1.73× faster |
| Output reuse: concatenate | 8 × 3, float64 | 570.0 | 330.0 | 1.73× faster |
| frombuffer.writable | 3 elements | 216.0 | 125.0 | 1.73× faster |
| vector norm: ord=2, axis=0 | 512 elements | 1,590.0 | 920.0 | 1.73× faster |
| power | 1,024 elements | 7,167.4 | 4,135.8 | 1.73× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, contiguous | 2,600.0 | 1,500.0 | 1.73× faster |
| power | 3 elements | 275.0 | 158.1 | 1.74× faster |
| array | 3 elements | 228.4 | 131.3 | 1.74× faster |
| trunc | 3 elements | 242.0 | 139.0 | 1.74× faster |
| Output reuse: bitwise or | 8 × 3, int64 | 505.0 | 290.0 | 1.74× faster |
| operator.left shift | 1,024 elements | 528.3 | 302.1 | 1.75× faster |
| 2D sum reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D greater equal with broadcast output | 8 × 3, float64/int64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D equal with broadcast output | 8 × 3, int64/float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D sin finite-domain | 8 × 12, float64, reversed | 1,050.0 | 600.0 | 1.75× faster |
| 2D log10 finite-domain | 8 × 12, float64, contiguous | 1,050.0 | 600.0 | 1.75× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, contiguous | 1,400.0 | 800.0 | 1.75× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, reversed | 3,500.0 | 2,000.0 | 1.75× faster |
| 2D reflected right shift | 8 × 12 int64, contiguous, scalar 17 | 700.0 | 400.0 | 1.75× faster |
| fmax | 3 elements | 266.5 | 152.0 | 1.75× faster |
| integer not equal | 1,024 elements, int64 | 434.3 | 247.7 | 1.75× faster |
| integer operator.bitwise and | 1,024 elements, int64 | 484.4 | 276.2 | 1.75× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 11,250.0 | 6,400.0 | 1.76× faster |
| fmin | 3 elements | 266.5 | 151.5 | 1.76× faster |
| where(condition): 2d | 8 × 2 | 475.0 | 270.0 | 1.76× faster |
| bitwise and | 1,024 elements | 513.6 | 291.8 | 1.76× faster |
| atleast 2d | 3 elements | 391.0 | 222.0 | 1.76× faster |
| Output reuse: sign | 8 × 3, float64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: arctan2 | 8 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| Output reuse: invert | 8 × 3, int64 | 300.0 | 170.0 | 1.76× faster |
| Output reuse: less equal | 512 × 3, float64 | 600.0 | 340.0 | 1.76× faster |
| integer operator.bitwise or | 1,024 elements, int64 | 486.1 | 275.3 | 1.77× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, reversed | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D reflected divmod | 48 × 64 int64, contiguous, scalar 17 | 5,300.0 | 3,000.0 | 1.77× faster |
| 2D log1p finite-domain | 48 × 64, float64, reversed | 15,200.0 | 8,600.0 | 1.77× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, contiguous | 2,300.0 | 1,300.0 | 1.77× faster |
| integer operator.less equal | 1,024 elements, int64 | 439.4 | 248.1 | 1.77× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,900.0 | 2,200.0 | 1.77× faster |
| Arguments: take clip | 8 × 3, float64 | 780.0 | 440.0 | 1.77× faster |
| sin out | 8 elements | 320.0 | 180.0 | 1.78× faster |
| 2D reflected XOR | 8 × 12 int64, contiguous, scalar 17 | 800.0 | 450.0 | 1.78× faster |
| 2D tan finite-domain | 48 × 64, float64, reversed | 12,100.0 | 6,800.0 | 1.78× faster |
| Array method: flatten | 3 elements | 175.6 | 98.6 | 1.78× faster |
| integer multiply | 1,024 elements, int64 | 616.5 | 346.1 | 1.78× faster |
| copysign | 3 elements | 262.0 | 147.0 | 1.78× faster |
| fmin | 1,024 elements | 492.0 | 276.0 | 1.78× faster |
| diagonal | 1 × 3 | 502.0 | 281.5 | 1.78× faster |
| 3D vector subtraction | pre-existing rows | 268.2 | 150.3 | 1.78× faster |
| 2D vector addition | pre-existing rows | 264.6 | 148.2 | 1.79× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,400.0 | 1.79× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,500.0 | 1,400.0 | 1.79× faster |
| operator.xor | 1,024 elements | 517.3 | 289.4 | 1.79× faster |
| 2D tan finite-domain | 48 × 64, float64, contiguous | 11,800.0 | 6,600.0 | 1.79× faster |
| Output reuse: equal | 512 × 3, float64 | 590.0 | 330.0 | 1.79× faster |
| log | 3 elements | 237.0 | 132.5 | 1.79× faster |
| fmax | 1,024 elements | 493.5 | 275.5 | 1.79× faster |
| multiply | 3 elements | 257.2 | 143.5 | 1.79× faster |
| 2D vector component-wise multiplication | pre-existing rows | 266.4 | 148.5 | 1.79× faster |
| 2D cos finite-domain | 48 × 64, float64, reversed | 11,400.0 | 6,350.0 | 1.80× faster |
| Output reuse: log1p | 512 × 3, float64 | 7,720.0 | 4,300.0 | 1.80× faster |
| mod | 3 elements | 259.4 | 144.4 | 1.80× faster |
| diagonal | 32 × 32 | 507.5 | 282.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, float64, contiguous, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 4 × 3, bool, reversed, axis 0 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, bool, contiguous, axis 1 | 900.0 | 500.0 | 1.80× faster |
| concatenate unequal 2D shapes | 8 × 3 and 8 × 2, int64, reversed, axis 1 | 900.0 | 500.0 | 1.80× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, reversed | 3,600.0 | 2,000.0 | 1.80× faster |
| 2D reflected floor division | 8 × 12 int64, contiguous, scalar 17 | 900.0 | 500.0 | 1.80× faster |
| Arguments: empty like shape | 8 × 3, float64 | 360.0 | 200.0 | 1.80× faster |
| Output reuse: take | 8 × 3, float64 | 1,080.0 | 600.0 | 1.80× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, contiguous | 9,550.0 | 5,300.0 | 1.80× faster |
| exp | 1,024 elements | 3,203.0 | 1,776.0 | 1.80× faster |
| not equal | 1,024 elements | 446.9 | 247.5 | 1.81× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 11,200.0 | 6,200.0 | 1.81× faster |
| Output reuse: vecdot | 8 × 3, float64 | 560.0 | 310.0 | 1.81× faster |
| integer subtract | 1,024 elements, int64 | 487.8 | 270.0 | 1.81× faster |
| 2D vector subtraction | pre-existing rows | 264.9 | 146.6 | 1.81× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 8 × 8, float64 | 1,970.0 | 1,090.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 3,800.0 | 2,100.0 | 1.81× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 3,800.0 | 2,100.0 | 1.81× faster |
| Arguments: asarray dtype | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Arguments: empty like shape | 512 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| Output reuse: exp | 8 × 3, float64 | 380.0 | 210.0 | 1.81× faster |
| 2D mod with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,600.0 | 5,300.0 | 1.81× faster |
| bitwise or | 1,024 elements | 502.7 | 277.4 | 1.81× faster |
| sqrt out | 8 elements | 290.0 | 160.0 | 1.81× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,600.0 | 1.81× faster |
| Output reuse: rint | 8 × 3, float64 | 290.0 | 160.0 | 1.81× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 10,800.0 | 5,950.0 | 1.82× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 10,900.0 | 6,000.0 | 1.82× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 4,000.0 | 2,200.0 | 1.82× faster |
| 2D reflected divmod | 48 × 64 int64, reversed, scalar 17 | 5,000.0 | 2,750.0 | 1.82× faster |
| Arguments: frombuffer count offset | count=8, offset=8, float64 bytes | 400.0 | 220.0 | 1.82× faster |
| Arguments: method reshape copy | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| Output reuse: isnan | 8 × 3, float64 | 300.0 | 165.0 | 1.82× faster |
| Output reuse: less | 512 × 3, float64 | 600.0 | 330.0 | 1.82× faster |
| atleast 2d | 1,024 elements | 386.5 | 212.5 | 1.82× faster |
| 3D vector addition | pre-existing rows | 269.4 | 148.1 | 1.82× faster |
| right shift | 1,024 elements | 553.0 | 303.6 | 1.82× faster |
| Output reuse: negative | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| Output reuse: sqrt | 8 × 3, float64 | 310.0 | 170.0 | 1.82× faster |
| pow | 3 elements | 273.6 | 149.9 | 1.83× faster |
| logical and | 1,024 elements | 753.4 | 412.6 | 1.83× faster |
| Output reuse: log1p | 8 × 3, float64 | 420.0 | 230.0 | 1.83× faster |
| 2D exp finite-domain | 48 × 64, float64, reversed | 9,500.0 | 5,200.0 | 1.83× faster |
| unique with inverse indices | 512 elements, float64, reversed | 12,150.0 | 6,650.0 | 1.83× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, contiguous | 5,300.0 | 2,900.0 | 1.83× faster |
| 2D remainder with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 9,700.0 | 5,300.0 | 1.83× faster |
| ceil | 1,024 elements | 383.4 | 209.4 | 1.83× faster |
| 3D vector component-wise multiplication | pre-existing rows | 267.3 | 145.8 | 1.83× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,850.0 | 2,100.0 | 1.83× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,500.0 | 1.83× faster |
| 2D greater with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical and with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, float64/int64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical or with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, float64/int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D logical xor with broadcast output | 8 × 3, int64/float64, reversed inputs, strided output | 1,100.0 | 600.0 | 1.83× faster |
| 2D cos finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D tan finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsin finite-domain | 8 × 12, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D sinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D axis 1 take | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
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
| 2D operator less-than with reversed rows | 8 × 12 source, float64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, contiguous | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, reversed | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 600.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,200.0 | 1,200.0 | 1.83× faster |
| integer operator.not equal | 1,024 elements, int64 | 478.8 | 261.1 | 1.83× faster |
| logical or | 1,024 elements | 748.5 | 407.8 | 1.84× faster |
| Arguments: concatenate dtype | 8 × 3, float64 | 570.0 | 310.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,500.0 | 1,900.0 | 1.84× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, reversed | 3,500.0 | 1,900.0 | 1.84× faster |
| Array protocol: pickle | 1,024 int64 elements | 4,391.4 | 2,379.7 | 1.85× faster |
| 2D logical and with broadcast output | 8 × 3, float64/int64, contiguous | 1,200.0 | 650.0 | 1.85× faster |
| 2D operator addition with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, contiguous | 2,400.0 | 1,300.0 | 1.85× faster |
| 2D reflected right shift | 48 × 64 int64, reversed, scalar 17 | 2,400.0 | 1,300.0 | 1.85× faster |
| fmin.different | 1,024 elements | 474.0 | 256.5 | 1.85× faster |
| 2D cos finite-domain | 48 × 64, float64, contiguous | 11,100.0 | 6,000.0 | 1.85× faster |
| ndim | 3 elements | 168.5 | 91.0 | 1.85× faster |
| Output reuse: right shift | 8 × 3, int64 | 500.0 | 270.0 | 1.85× faster |
| Output reuse: expm1 | 512 × 3, float64 | 6,150.0 | 3,320.0 | 1.85× faster |
| Output reuse: trunc | 8 × 3, float64 | 315.0 | 170.0 | 1.85× faster |
| Arguments: ascontiguousarray dtype | 512 × 3, float64 | 890.0 | 480.0 | 1.85× faster |
| ndim | 1,024 elements | 168.0 | 90.5 | 1.86× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,900.0 | 2,100.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,400.0 | 1.86× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, contiguous | 1,300.0 | 700.0 | 1.86× faster |
| 2D function less-than with reversed rows | 48 × 64 source, int64, transposed-strided | 2,600.0 | 1,400.0 | 1.86× faster |
| Arguments: frombuffer count offset | count=512, offset=8, float64 bytes | 390.0 | 210.0 | 1.86× faster |
| 2D exp finite-domain | 48 × 64, float64, contiguous | 9,300.0 | 5,000.0 | 1.86× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, contiguous | 2,700.0 | 1,450.0 | 1.86× faster |
| split | 1,024 elements | 4,893.0 | 2,626.5 | 1.86× faster |
| unique: return counts | 512 elements | 7,195.0 | 3,860.0 | 1.86× faster |
| integer operator.multiply | 1,024 elements, int64 | 635.9 | 341.1 | 1.86× faster |
| operator.right shift | 1,024 elements | 593.8 | 318.3 | 1.87× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,500.0 | 1.87× faster |
| remainder | 3 elements | 255.9 | 137.0 | 1.87× faster |
| log2 | 3 elements | 244.0 | 130.5 | 1.87× faster |
| random.uniform | 1,024 elements | 4,763.0 | 2,545.5 | 1.87× faster |
| bitwise xor | 1,024 elements | 518.4 | 276.6 | 1.87× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,600.0 | 1.88× faster |
| 2D reflected left shift | 8 × 12 int64, contiguous, scalar 17 | 750.0 | 400.0 | 1.88× faster |
| Output reuse: isinf | 8 × 3, float64 | 300.0 | 160.0 | 1.88× faster |
| true divide | 3 elements | 238.7 | 127.3 | 1.88× faster |
| log10 | 3 elements | 244.0 | 130.0 | 1.88× faster |
| Output reuse: abs | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| Output reuse: isfinite | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| Output reuse: fabs | 8 × 3, float64 | 310.0 | 165.0 | 1.88× faster |
| Output reuse: greater | 512 × 3, float64 | 620.0 | 330.0 | 1.88× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 10,900.0 | 5,800.0 | 1.88× faster |
| Arguments: argsort descending | 512 × 3, float64 | 8,345.0 | 4,440.0 | 1.88× faster |
| expm1 | 3 elements | 244.5 | 130.0 | 1.88× faster |
| exp | 3 elements | 239.0 | 127.0 | 1.88× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| 2D function addition with reversed rows | 48 × 64 source, float64, reversed | 3,200.0 | 1,700.0 | 1.88× faster |
| Output reuse: floor | 8 × 3, float64 | 320.0 | 170.0 | 1.88× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, float64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, int64, reversed, axis 0 | 1,700.0 | 900.0 | 1.89× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 5,100.0 | 2,700.0 | 1.89× faster |
| Output reuse: left shift | 8 × 3, int64 | 510.0 | 270.0 | 1.89× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,400.0 | 5,500.0 | 1.89× faster |
| empty like | 3 elements | 209.0 | 110.5 | 1.89× faster |
| trunc | 1,024 elements | 433.5 | 229.0 | 1.89× faster |
| floor | 1,024 elements | 377.4 | 199.3 | 1.89× faster |
| frombuffer | 3 elements | 231.5 | 122.0 | 1.90× faster |
| log1p | 3 elements | 242.0 | 127.5 | 1.90× faster |
| frombuffer | 1,024 elements | 233.5 | 123.0 | 1.90× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,450.0 | 5,500.0 | 1.90× faster |
| integer operator.subtract | 1,024 elements, int64 | 511.5 | 268.8 | 1.90× faster |
| bincount | 1,024 elements | 1,252.5 | 658.0 | 1.90× faster |
| Output reuse: expm1 | 8 × 3, float64 | 400.0 | 210.0 | 1.90× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, transposed-strided | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, int64, contiguous | 2,100.0 | 1,100.0 | 1.91× faster |
| Output reuse: greater equal | 512 × 3, float64 | 630.0 | 330.0 | 1.91× faster |
| isfinite | 1,024 elements | 392.5 | 205.5 | 1.91× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 10,700.0 | 5,600.0 | 1.91× faster |
| 2D std reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,900.0 | 5,700.0 | 1.91× faster |
| arctan | 3 elements | 241.0 | 126.0 | 1.91× faster |
| Output reuse: log10 | 8 × 3, float64 | 440.0 | 230.0 | 1.91× faster |
| interp.periodic | 1,024 elements | 24,806.5 | 12,950.0 | 1.92× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, contiguous | 2,300.0 | 1,200.0 | 1.92× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,150.0 | 600.0 | 1.92× faster |
| sum method: dtype=bool | 512 × 4 × 3, float64 | 29,165.0 | 15,190.0 | 1.92× faster |
| Output reuse: fmin | 512 × 3, float64 | 845.0 | 440.0 | 1.92× faster |
| arcsin | 3 elements | 243.0 | 126.5 | 1.92× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| 2D function addition with reversed rows | 48 × 64 source, int64, contiguous | 2,500.0 | 1,300.0 | 1.92× faster |
| logical not | 1,024 elements | 673.7 | 350.2 | 1.92× faster |
| signbit | 1,024 elements | 369.5 | 192.0 | 1.92× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,350.0 | 1.93× faster |
| Output reuse: floor divide | 8 × 3, float64 | 520.0 | 270.0 | 1.93× faster |
| square | 1,024 elements | 426.0 | 221.0 | 1.93× faster |
| divide | 3 elements | 237.7 | 123.3 | 1.93× faster |
| mean function: dtype=bool | 512 × 4 × 3, float64 | 30,775.0 | 15,960.0 | 1.93× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,400.0 | 1.93× faster |
| Arguments: take wrap | 8 × 3, float64 | 810.0 | 420.0 | 1.93× faster |
| integer divide | 1,024 elements, int64 | 1,265.1 | 655.8 | 1.93× faster |
| Arguments: stack dtype | 512 × 3, float64 | 2,325.0 | 1,205.0 | 1.93× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, contiguous | 5,600.0 | 2,900.0 | 1.93× faster |
| Output reuse: fmax | 512 × 3, float64 | 850.0 | 440.0 | 1.93× faster |
| sum function: dtype=bool | 512 × 4 × 3, float64 | 30,820.0 | 15,950.0 | 1.93× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D logical or with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D operator addition with reversed rows | 48 × 64 source, bool, reversed | 2,900.0 | 1,500.0 | 1.93× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,100.0 | 1,600.0 | 1.94× faster |
| 2D amax reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,100.0 | 1,600.0 | 1.94× faster |
| Arguments: tobytes order | 8 × 3, float64 | 310.0 | 160.0 | 1.94× faster |
| integer true divide | 1,024 elements, int64 | 1,206.5 | 622.6 | 1.94× faster |
| Output reuse: positive | 8 × 3, float64 | 320.0 | 165.0 | 1.94× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 10,100.0 | 5,200.0 | 1.94× faster |
| rint | 3 elements | 238.0 | 122.5 | 1.94× faster |
| Output reuse: cos | 512 × 3, float64 | 5,800.0 | 2,985.0 | 1.94× faster |
| unique with inverse indices | 512 elements, float64, contiguous | 12,050.0 | 6,200.0 | 1.94× faster |
| array split | 3 elements | 3,896.5 | 2,002.5 | 1.95× faster |
| Output reuse: clip | 512 × 3, float64 | 1,830.0 | 940.0 | 1.95× faster |
| logical xor | 3 elements | 246.8 | 126.7 | 1.95× faster |
| integer power | 1,024 elements, int64 | 1,479.3 | 759.3 | 1.95× faster |
| 2D sin finite-domain | 48 × 64, float64, contiguous | 11,700.0 | 6,000.0 | 1.95× faster |
| log1p | 1,024 elements | 5,538.5 | 2,838.0 | 1.95× faster |
| Output reuse: tan | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Output reuse: arcsin | 8 × 3, float64 | 410.0 | 210.0 | 1.95× faster |
| Arguments: fmin zero out | 512 × 3, float64 | 860.0 | 440.0 | 1.95× faster |
| 2D sqrt finite-domain | 8 × 12, float64, contiguous | 228.6 | 116.9 | 1.96× faster |
| integer pow | 1,024 elements, int64 | 1,483.2 | 758.4 | 1.96× faster |
| logical or | 3 elements | 245.5 | 125.2 | 1.96× faster |
| 2D mean reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 5,100.0 | 2,600.0 | 1.96× faster |
| Arguments: astype dtype | 8 × 3, float64 | 255.0 | 130.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 10,600.0 | 5,400.0 | 1.96× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, contiguous | 2,750.0 | 1,400.0 | 1.96× faster |
| 2D var reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 11,200.0 | 5,700.0 | 1.96× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,300.0 | 5,750.0 | 1.97× faster |
| 2D log10 finite-domain | 48 × 64, float64, contiguous | 17,100.0 | 8,700.0 | 1.97× faster |
| Output reuse: invert | 512 × 3, int64 | 570.0 | 290.0 | 1.97× faster |
| negative | 1,024 elements | 372.9 | 189.5 | 1.97× faster |
| Output reuse: tan | 512 × 3, float64 | 6,120.0 | 3,110.0 | 1.97× faster |
| 2D amin reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,350.0 | 1,700.0 | 1.97× faster |
| Output reuse: sin | 512 × 3, float64 | 6,180.0 | 3,134.9 | 1.97× faster |
| squeeze | 1 × 16 × 64 | 246.5 | 125.0 | 1.97× faster |
| Arguments: fmax zero out | 512 × 3, float64 | 870.0 | 440.0 | 1.98× faster |
| 2D std reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,300.0 | 5,700.0 | 1.98× faster |
| where(condition): 1d | 512 elements | 1,150.0 | 580.0 | 1.98× faster |
| fmin.different | 3 elements | 240.0 | 121.0 | 1.98× faster |
| integer operator.power | 1,024 elements, int64 | 1,505.3 | 758.7 | 1.98× faster |
| absolute | 1,024 elements | 375.4 | 189.1 | 1.99× faster |
| sinh | 3 elements | 249.5 | 125.5 | 1.99× faster |
| 2D log10 finite-domain | 48 × 64, float64, reversed | 17,400.0 | 8,750.0 | 1.99× faster |
| Array method: tolistoftuples | 3 × 3 float64 | 371.0 | 186.0 | 1.99× faster |
| linalg.norm | 1,024 elements | 1,196.8 | 598.8 | 2.00× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 11,000.0 | 5,500.0 | 2.00× faster |
| 2D var reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 11,600.0 | 5,800.0 | 2.00× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,600.0 | 1,800.0 | 2.00× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D greater with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D not equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D logical and with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,400.0 | 2.00× faster |
| 2D exp finite-domain | 8 × 12, float64, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D axis 1 take | 48 × 64 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D axis 1 take | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, float64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D Boolean mask selection | 48 × 64 source, int64, transposed-strided | 3,200.0 | 1,600.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, contiguous | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, reversed | 1,000.0 | 500.0 | 2.00× faster |
| 2D first-axis integer gather | 48 × 64 source, bool, transposed-strided | 1,000.0 | 500.0 | 2.00× faster |
| 2D where with reversed rows | 48 × 64 source, int64, transposed-strided | 3,000.0 | 1,500.0 | 2.00× faster |
| 2D operator addition with reversed rows | 48 × 64 source, float64, transposed-strided | 2,300.0 | 1,150.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,100.0 | 550.0 | 2.00× faster |
| 2D operator less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,400.0 | 1,200.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, bool, contiguous | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, reversed | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D function less-than with reversed rows | 48 × 64 source, float64, transposed-strided | 2,600.0 | 1,300.0 | 2.00× faster |
| 2D function less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected floor division | 8 × 12 int64, reversed, scalar 17 | 1,200.0 | 600.0 | 2.00× faster |
| 2D reflected XOR | 8 × 12 int64, reversed, scalar 17 | 1,000.0 | 500.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, float64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, int64, contiguous | 800.0 | 400.0 | 2.00× faster |
| 2D paired-integer assignment | 8 × 12, bool, contiguous | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise and | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise or | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place bitwise xor | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 3 elements | 800.0 | 400.0 | 2.00× faster |
| in-place left shift | 1,024 elements | 1,000.0 | 500.0 | 2.00× faster |
| Arguments: concatenate axis | 8 × 3, float64 | 560.0 | 280.0 | 2.00× faster |
| Output reuse: sin | 8 × 3, float64 | 410.0 | 205.0 | 2.00× faster |
| Output reuse: cos | 8 × 3, float64 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: ceil | 8 × 3, float64 | 320.0 | 160.0 | 2.00× faster |
| Output reuse: power | 8 × 3, float64 | 590.0 | 295.0 | 2.00× faster |
| Output reuse: dot | 8 × 3, float64 and 3 × 1 | 400.0 | 200.0 | 2.00× faster |
| Output reuse: not equal | 512 × 3, float64 | 660.0 | 330.0 | 2.00× faster |
| log10 | 1,024 elements | 5,438.5 | 2,707.0 | 2.01× faster |
| floor divide | 3 elements | 253.6 | 125.9 | 2.01× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, contiguous | 5,850.0 | 2,900.0 | 2.02× faster |
| abs | 1,024 elements | 373.2 | 185.0 | 2.02× faster |
| signbit | 3 elements | 235.5 | 116.5 | 2.02× faster |
| operator.divmod | 3 elements | 569.9 | 281.6 | 2.02× faster |
| integer divmod | 3 elements, int64 | 539.6 | 266.2 | 2.03× faster |
| column stack | 1,024 elements | 1,710.5 | 843.0 | 2.03× faster |
| Array method: min | 1,024 elements | 455.6 | 224.3 | 2.03× faster |
| sum method: dtype=int64 | 8 × 4 × 3, float64 | 1,220.0 | 600.0 | 2.03× faster |
| integer add | 1,024 elements, int64 | 489.2 | 240.4 | 2.03× faster |
| Output reuse: remainder | 8 × 3, float64 | 510.0 | 250.0 | 2.04× faster |
| arcsinh | 3 elements | 257.5 | 126.0 | 2.04× faster |
| integer operator.true divide | 1,024 elements, int64 | 1,263.0 | 617.2 | 2.05× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 4,300.0 | 2,100.0 | 2.05× faster |
| Output reuse: arccos | 8 × 3, float64 | 410.0 | 200.0 | 2.05× faster |
| isnan | 3 elements | 242.0 | 118.0 | 2.05× faster |
| mean method: dtype=bool | 512 × 4 × 3, float64 | 31,200.0 | 15,195.0 | 2.05× faster |
| 2D floor divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,700.0 | 1,800.0 | 2.06× faster |
| Arguments: add output broadcast | 512 × 3, float64 | 1,460.0 | 710.0 | 2.06× faster |
| 2D Boolean mask selection | 48 × 64 source, bool, transposed-strided | 3,400.0 | 1,650.0 | 2.06× faster |
| Array protocol: pickle | 3 int64 elements | 3,931.9 | 1,906.9 | 2.06× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,300.0 | 1,600.0 | 2.06× faster |
| bitwise and | 3 elements | 241.8 | 117.1 | 2.06× faster |
| Array method: max | 1,024 elements | 484.7 | 234.6 | 2.07× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,100.0 | 1,500.0 | 2.07× faster |
| 2D where with reversed rows | 48 × 64 source, float64, transposed-strided | 3,100.0 | 1,500.0 | 2.07× faster |
| Output reuse: log10 | 512 × 3, float64 | 7,970.0 | 3,855.0 | 2.07× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,000.0 | 5,800.0 | 2.07× faster |
| 2D sin finite-domain | 48 × 64, float64, reversed | 12,000.0 | 5,800.0 | 2.07× faster |
| expm1 | 1,024 elements | 4,036.0 | 1,949.0 | 2.07× faster |
| 2D amax reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,400.0 | 2.07× faster |
| arange | 3 elements | 271.0 | 130.7 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,350.0 | 2.07× faster |
| 2D multiply with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,350.0 | 2.07× faster |
| Output reuse: logical and | 512 × 3, float64 | 1,910.0 | 920.0 | 2.08× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D true divide with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,300.0 | 2.08× faster |
| 2D axis 1 sum | 48 × 64 source, int64, transposed-strided | 2,700.0 | 1,300.0 | 2.08× faster |
| rint | 1,024 elements | 437.5 | 210.5 | 2.08× faster |
| Output reuse: left shift | 512 × 3, int64 | 790.0 | 380.0 | 2.08× faster |
| Output reuse: right shift | 512 × 3, int64 | 790.0 | 380.0 | 2.08× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,900.0 | 5,700.0 | 2.09× faster |
| copy | 1,024 elements | 518.0 | 248.0 | 2.09× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 11,600.0 | 5,550.0 | 2.09× faster |
| copy | 3 elements | 324.0 | 155.0 | 2.09× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 4,600.0 | 2,200.0 | 2.09× faster |
| Output reuse: sinh | 8 × 3, float64 | 460.0 | 220.0 | 2.09× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,400.0 | 2,100.0 | 2.10× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, contiguous, axis 0 | 1,050.0 | 500.0 | 2.10× faster |
| in-place right shift | 1,024 elements | 1,050.0 | 500.0 | 2.10× faster |
| normalize | 1,024 elements | 1,882.2 | 894.2 | 2.10× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D prod reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,000.0 | 1,900.0 | 2.11× faster |
| 2D less equal with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,950.0 | 1,400.0 | 2.11× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, contiguous | 2,950.0 | 1,400.0 | 2.11× faster |
| left shift | 3 elements | 248.3 | 117.4 | 2.11× faster |
| isscalar | 3 elements | 532.0 | 251.5 | 2.12× faster |
| in-place floor divide | 1,024 elements | 1,800.0 | 850.0 | 2.12× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 12,300.0 | 5,800.0 | 2.12× faster |
| split | 3 elements | 4,427.5 | 2,086.5 | 2.12× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, reversed | 6,800.0 | 3,200.0 | 2.12× faster |
| 2D mean reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 4,900.0 | 2,300.0 | 2.13× faster |
| isfinite | 3 elements | 251.5 | 118.0 | 2.13× faster |
| logical and | 3 elements | 246.5 | 115.6 | 2.13× faster |
| integer power | 3 elements, int64 | 238.4 | 111.8 | 2.13× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,200.0 | 1,500.0 | 2.13× faster |
| isscalar | 1,024 elements | 529.5 | 248.0 | 2.14× faster |
| Array method: astype | 3 elements | 229.3 | 107.3 | 2.14× faster |
| hypot | 3 elements | 245.4 | 114.8 | 2.14× faster |
| bitwise or | 3 elements | 241.5 | 112.8 | 2.14× faster |
| 2D amin reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D less with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,000.0 | 1,400.0 | 2.14× faster |
| 2D axis 1 sum | 48 × 64 source, bool, transposed-strided | 3,000.0 | 1,400.0 | 2.14× faster |
| sum method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,030.0 | 480.0 | 2.15× faster |
| integer pow | 3 elements, int64 | 252.9 | 117.8 | 2.15× faster |
| floor | 3 elements | 229.2 | 106.7 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,900.0 | 1,350.0 | 2.15× faster |
| arctan2 | 3 elements | 259.5 | 120.8 | 2.15× faster |
| maximum | 3 elements | 256.3 | 119.1 | 2.15× faster |
| ceil | 3 elements | 232.3 | 107.9 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, float64/int64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D subtract with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D multiply with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,800.0 | 1,300.0 | 2.15× faster |
| 2D axis 1 sum | 48 × 64 source, float64, transposed-strided | 2,800.0 | 1,300.0 | 2.15× faster |
| isinf | 3 elements | 251.0 | 116.5 | 2.15× faster |
| integer remainder | 3 elements, int64 | 239.6 | 111.2 | 2.15× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,100.0 | 5,600.0 | 2.16× faster |
| integer floor divide | 3 elements, int64 | 238.7 | 110.3 | 2.16× faster |
| variable-count repeat | 8 elements, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| concatenate unequal 2D shapes | 512 × 3 and 256 × 3, bool, reversed, axis 0 | 1,300.0 | 600.0 | 2.17× faster |
| 2D sinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D log10 finite-domain | 8 × 12, float64, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 48 × 64 source, int64, contiguous | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, bool, reversed | 1,300.0 | 600.0 | 2.17× faster |
| 2D axis 1 take | 8 × 12 source, int64, transposed-strided | 1,300.0 | 600.0 | 2.17× faster |
| 2D reflected divmod | 8 × 12 int64, contiguous, scalar 17 | 1,300.0 | 600.0 | 2.17× faster |
| bitwise xor | 3 elements | 254.4 | 117.4 | 2.17× faster |
| integer negative | 1,024 elements, int64 | 392.2 | 180.6 | 2.17× faster |
| 2D reflected XOR | 48 × 64 int64, reversed, scalar 17 | 2,500.0 | 1,150.0 | 2.17× faster |
| 2D logical xor with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,700.0 | 1,700.0 | 2.18× faster |
| 3D vector component-wise division | pre-existing rows | 272.0 | 124.7 | 2.18× faster |
| variable-count repeat | 8 elements, float64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| variable-count repeat | 8 elements, int64, contiguous | 1,200.0 | 550.0 | 2.18× faster |
| empty like | 1,024 elements | 242.5 | 111.0 | 2.18× faster |
| size | 3 elements | 209.0 | 95.5 | 2.19× faster |
| Output reuse: exp | 512 × 3, float64 | 4,860.0 | 2,220.0 | 2.19× faster |
| minimum | 3 elements | 248.4 | 113.4 | 2.19× faster |
| greater equal | 3 elements | 249.5 | 113.9 | 2.19× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, contiguous | 2,850.0 | 1,300.0 | 2.19× faster |
| integer less | 3 elements, int64 | 241.9 | 110.1 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, reversed | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D where with reversed rows | 48 × 64 source, float64, contiguous | 3,300.0 | 1,500.0 | 2.20× faster |
| 2D operator addition with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, float64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, int64, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D operator less-than with reversed rows | 8 × 12 source, bool, transposed-strided | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected left shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| 2D reflected right shift | 8 × 12 int64, reversed, scalar 17 | 1,100.0 | 500.0 | 2.20× faster |
| in-place bitwise or | 1,024 elements | 1,100.0 | 500.0 | 2.20× faster |
| arccos | 3 elements | 221.4 | 100.6 | 2.20× faster |
| tan | 3 elements | 229.4 | 104.2 | 2.20× faster |
| not equal | 3 elements | 260.1 | 118.1 | 2.20× faster |
| Output reuse: arcsinh | 8 × 3, float64 | 485.0 | 220.0 | 2.20× faster |
| integer greater | 3 elements, int64 | 241.5 | 109.5 | 2.21× faster |
| integer equal | 3 elements, int64 | 253.2 | 114.8 | 2.21× faster |
| Output reuse: divide | 8 × 3, float64 | 420.0 | 190.0 | 2.21× faster |
| sin | 3 elements | 220.2 | 99.5 | 2.21× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, contiguous | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D less with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D less equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D greater with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,100.0 | 1,400.0 | 2.21× faster |
| 2D arcsin finite-domain | 48 × 64, float64, reversed | 12,400.0 | 5,600.0 | 2.21× faster |
| 2D vector component-wise division | pre-existing rows | 272.4 | 123.0 | 2.21× faster |
| integer negative | 3 elements, int64 | 217.7 | 98.3 | 2.21× faster |
| integer operator.add | 1,024 elements, int64 | 508.9 | 229.4 | 2.22× faster |
| less equal | 3 elements | 249.0 | 112.1 | 2.22× faster |
| 2D equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,350.0 | 2.22× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, reversed | 1,000.0 | 450.0 | 2.22× faster |
| 2D arcsin finite-domain | 48 × 64, float64, contiguous | 12,150.0 | 5,450.0 | 2.23× faster |
| 2D divide with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 2,900.0 | 1,300.0 | 2.23× faster |
| tan | 1,024 elements | 4,433.5 | 1,984.9 | 2.23× faster |
| diff | 1,024 elements | 1,762.5 | 789.0 | 2.23× faster |
| integer not equal | 3 elements, int64 | 243.5 | 108.9 | 2.24× faster |
| integer absolute | 3 elements, int64 | 214.1 | 95.5 | 2.24× faster |
| size | 1,024 elements | 212.5 | 94.5 | 2.25× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 4,500.0 | 2,000.0 | 2.25× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,900.0 | 4,400.0 | 2.25× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, contiguous | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D axis 1 take | 8 × 12 source, float64, reversed | 1,350.0 | 600.0 | 2.25× faster |
| 2D reflected left shift | 48 × 64 int64, reversed, scalar 17 | 2,700.0 | 1,200.0 | 2.25× faster |
| 2D paired-integer assignment | 8 × 12, int64, reversed | 900.0 | 400.0 | 2.25× faster |
| Arguments: fmax zero out | 8 × 3, float64 | 450.0 | 200.0 | 2.25× faster |
| greater | 3 elements | 252.2 | 111.7 | 2.26× faster |
| integer mod | 3 elements, int64 | 239.4 | 105.9 | 2.26× faster |
| Output reuse: maximum | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: minimum | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| Output reuse: fmax | 8 × 3, float64 | 430.0 | 190.0 | 2.26× faster |
| 2D std reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 12,000.0 | 5,300.0 | 2.26× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 10,200.0 | 4,500.0 | 2.27× faster |
| integer add | 3 elements, int64 | 240.0 | 105.8 | 2.27× faster |
| Output reuse: take | 512 × 3, float64 | 2,090.0 | 920.0 | 2.27× faster |
| integer operator.power | 3 elements, int64 | 262.2 | 115.1 | 2.28× faster |
| integer positive | 3 elements, int64 | 223.7 | 98.1 | 2.28× faster |
| bitwise not | 3 elements | 224.7 | 98.5 | 2.28× faster |
| in-place right shift | 3 elements | 800.0 | 350.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 12,350.0 | 5,400.0 | 2.29× faster |
| integer multiply | 3 elements, int64 | 241.4 | 105.4 | 2.29× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 9,400.0 | 4,100.0 | 2.29× faster |
| column stack | 3 elements | 1,123.5 | 490.0 | 2.29× faster |
| 2D var reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 11,700.0 | 5,100.0 | 2.29× faster |
| integer less equal | 3 elements, int64 | 253.3 | 110.3 | 2.30× faster |
| 2D prod reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 4,600.0 | 2,000.0 | 2.30× faster |
| Arguments: round decimals | 8 × 3, float64 | 1,520.0 | 660.0 | 2.30× faster |
| sum method: axis=(0,2) | 8 × 4 × 3, float64 | 1,060.0 | 460.0 | 2.30× faster |
| 2D not equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,300.0 | 2.31× faster |
| 2D logical or with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| 2D logical xor with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,700.0 | 1,600.0 | 2.31× faster |
| Output reuse: stack | 512 × 3, float64 | 4,770.0 | 2,060.0 | 2.32× faster |
| Arguments: fmin zero out | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| Output reuse: subtract | 8 × 3, float64 | 440.0 | 190.0 | 2.32× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 9,500.0 | 4,100.0 | 2.32× faster |
| integer subtract | 3 elements, int64 | 244.3 | 105.4 | 2.32× faster |
| Output reuse: hypot | 8 × 3, float64 | 510.0 | 220.0 | 2.32× faster |
| 2D true divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,250.0 | 1,400.0 | 2.32× faster |
| equal | 3 elements | 260.5 | 112.2 | 2.32× faster |
| Output reuse: fmin | 8 × 3, float64 | 430.0 | 185.0 | 2.32× faster |
| bitwise invert | 3 elements | 217.7 | 93.6 | 2.33× faster |
| cos | 3 elements | 230.9 | 99.2 | 2.33× faster |
| integer greater equal | 3 elements, int64 | 256.4 | 110.0 | 2.33× faster |
| 2D prod reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,200.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 900.0 | 2.33× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,100.0 | 900.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, int64, reversed | 1,400.0 | 600.0 | 2.33× faster |
| 2D axis 1 take | 8 × 12 source, bool, transposed-strided | 1,400.0 | 600.0 | 2.33× faster |
| 2D reflected divmod | 8 × 12 int64, reversed, scalar 17 | 1,400.0 | 600.0 | 2.33× faster |
| sign | 3 elements | 219.8 | 94.2 | 2.33× faster |
| right shift | 3 elements | 257.4 | 110.0 | 2.34× faster |
| less | 3 elements | 258.6 | 110.2 | 2.35× faster |
| integer operator.negative | 1,024 elements, int64 | 423.9 | 180.6 | 2.35× faster |
| logical not | 3 elements | 218.8 | 93.2 | 2.35× faster |
| vector norm: ord=-1, axis=0 | 512 elements | 2,420.0 | 1,030.0 | 2.35× faster |
| Arguments: method reshape copy | 8 × 3, float64 | 400.0 | 170.0 | 2.35× faster |
| 2D add with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,400.0 | 2.36× faster |
| integer abs | 3 elements, int64 | 214.7 | 91.0 | 2.36× faster |
| Arguments: tobytes order | 512 × 3, float64 | 850.0 | 360.0 | 2.36× faster |
| result type | 1,024 elements | 170.1 | 72.0 | 2.36× faster |
| variable-count repeat | 8 elements, int64, reversed | 1,300.0 | 550.0 | 2.36× faster |
| Arguments: reshape copy | 512 × 3, float64 | 1,030.0 | 435.0 | 2.37× faster |
| Output reuse: add | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| Output reuse: multiply | 8 × 3, float64 | 450.0 | 190.0 | 2.37× faster |
| vstack | 1,024 elements | 1,651.5 | 697.0 | 2.37× faster |
| sin | 1,024 elements | 4,033.0 | 1,700.6 | 2.37× faster |
| integer operator.less | 3 elements, int64 | 263.5 | 111.1 | 2.37× faster |
| integer maximum | 3 elements, int64 | 239.7 | 101.0 | 2.37× faster |
| copysign | 1,024 elements | 742.0 | 312.5 | 2.37× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, reversed | 950.0 | 400.0 | 2.38× faster |
| integer operator.less equal | 3 elements, int64 | 263.5 | 110.4 | 2.39× faster |
| Arguments: take wrap | 512 × 3, float64 | 2,770.0 | 1,160.0 | 2.39× faster |
| Output reuse: copysign | 8 × 3, float64 | 430.0 | 180.0 | 2.39× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 12,200.0 | 5,100.0 | 2.39× faster |
| integer operator.greater equal | 3 elements, int64 | 264.4 | 110.5 | 2.39× faster |
| integer minimum | 3 elements, int64 | 239.7 | 100.1 | 2.39× faster |
| vstack | 3 elements | 1,215.0 | 507.0 | 2.40× faster |
| integer positive | 1,024 elements, int64 | 438.2 | 182.7 | 2.40× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,400.0 | 1,000.0 | 2.40× faster |
| 2D logical or with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,500.0 | 2.40× faster |
| sqrt | 3 elements | 222.5 | 92.7 | 2.40× faster |
| integer operator.bitwise or | 3 elements, int64 | 266.2 | 110.8 | 2.40× faster |
| bitwise not | 1,024 elements | 441.2 | 183.0 | 2.41× faster |
| Output reuse: round | 8 × 3, float64 | 760.0 | 315.0 | 2.41× faster |
| result type | 3 elements | 166.9 | 69.1 | 2.42× faster |
| sum method: out | 8 × 4 × 3, float64 | 1,015.0 | 420.0 | 2.42× faster |
| invert | 3 elements | 226.1 | 93.5 | 2.42× faster |
| vector norm: ord=0, axis=0 | 512 elements | 2,010.0 | 830.0 | 2.42× faster |
| integer absolute | 1,024 elements, int64 | 431.2 | 177.9 | 2.42× faster |
| integer operator.greater | 3 elements, int64 | 266.2 | 109.7 | 2.43× faster |
| 2D divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D true divide with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 3,400.0 | 1,400.0 | 2.43× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 4,500.0 | 1,850.0 | 2.43× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, reversed, axis 1 | 3,900.0 | 1,600.0 | 2.44× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 10,000.0 | 4,100.0 | 2.44× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,200.0 | 900.0 | 2.44× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,200.0 | 900.0 | 2.44× faster |
| 2D divide with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,350.0 | 2.44× faster |
| 2D first-axis integer gather | 48 × 64 source, float64, contiguous | 1,100.0 | 450.0 | 2.44× faster |
| Output reuse: less | 8 × 3, float64 | 440.0 | 180.0 | 2.44× faster |
| 3D vector absolute value | pre-existing rows | 228.2 | 93.2 | 2.45× faster |
| invert | 1,024 elements | 443.7 | 180.9 | 2.45× faster |
| positive | 3 elements | 229.6 | 93.4 | 2.46× faster |
| Output reuse: isneginf | 512 × 3, float64 | 1,280.0 | 520.0 | 2.46× faster |
| integer operator.negative | 3 elements, int64 | 237.1 | 96.3 | 2.46× faster |
| operator.floordiv | 3 elements | 267.6 | 108.6 | 2.46× faster |
| searchsorted | 1,024 elements | 9,129.5 | 3,704.5 | 2.46× faster |
| 2D vector absolute value | pre-existing rows | 228.0 | 92.5 | 2.46× faster |
| integer operator.bitwise and | 3 elements, int64 | 282.8 | 114.6 | 2.47× faster |
| absolute | 3 elements | 219.9 | 89.1 | 2.47× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 850.0 | 2.47× faster |
| operator.xor | 3 elements | 270.3 | 109.4 | 2.47× faster |
| repeat | 1,024 elements | 1,867.0 | 754.5 | 2.47× faster |
| 2D std reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 9,900.0 | 4,000.0 | 2.48× faster |
| integer abs | 1,024 elements, int64 | 442.7 | 178.4 | 2.48× faster |
| 2D logical and with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,600.0 | 1,450.0 | 2.48× faster |
| integer operator.remainder | 3 elements, int64 | 260.3 | 104.7 | 2.49× faster |
| variable-count repeat | 512 elements, float64, contiguous | 10,200.0 | 4,100.0 | 2.49× faster |
| Array method: max | 3 elements | 361.2 | 144.9 | 2.49× faster |
| abs | 3 elements | 221.4 | 88.7 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, float64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, contiguous, axis 1 | 4,000.0 | 1,600.0 | 2.50× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 6,000.0 | 2,400.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,250.0 | 1,300.0 | 2.50× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,750.0 | 1,100.0 | 2.50× faster |
| 2D greater equal with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 3,000.0 | 1,200.0 | 2.50× faster |
| 2D axis 1 take | 48 × 64 source, bool, reversed | 1,750.0 | 700.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 48 × 64 source, int64, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, contiguous | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, reversed | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, float64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, int64, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| 2D first-axis integer gather | 8 × 12 source, bool, transposed-strided | 1,000.0 | 400.0 | 2.50× faster |
| variable-count repeat | 512 elements, float64, reversed | 10,550.0 | 4,200.0 | 2.51× faster |
| Output reuse: not equal | 8 × 3, float64 | 440.0 | 175.0 | 2.51× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, int64, reversed, axis 1 | 3,900.0 | 1,550.0 | 2.52× faster |
| 2D greater with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,350.0 | 2.52× faster |
| Array method: min | 3 elements | 357.8 | 141.9 | 2.52× faster |
| variable-count repeat | 512 elements, int64, reversed | 10,600.0 | 4,200.0 | 2.52× faster |
| integer operator.not equal | 3 elements, int64 | 277.1 | 109.7 | 2.53× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 4,800.0 | 1,900.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,400.0 | 950.0 | 2.53× faster |
| unravel index | 3 elements | 532.0 | 210.5 | 2.53× faster |
| nonzero | 3 elements | 418.5 | 165.5 | 2.53× faster |
| integer operator.multiply | 3 elements, int64 | 263.5 | 104.1 | 2.53× faster |
| negative | 3 elements | 230.6 | 91.1 | 2.53× faster |
| integer operator.invert | 1,024 elements, int64 | 476.5 | 188.1 | 2.53× faster |
| 2D logical and with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,800.0 | 1,500.0 | 2.53× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D amax reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D subtract with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| 2D multiply with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,300.0 | 1,300.0 | 2.54× faster |
| around.decimals | 3 elements | 1,574.5 | 619.5 | 2.54× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,800.0 | 1,100.0 | 2.55× faster |
| integer operator.equal | 3 elements, int64 | 279.0 | 109.6 | 2.55× faster |
| variable-count repeat | 512 elements, int64, contiguous | 10,200.0 | 4,000.0 | 2.55× faster |
| Array method: prod | 3 elements | 445.0 | 174.5 | 2.55× faster |
| Output reuse: concatenate | 512 × 3, float64 | 3,550.0 | 1,390.0 | 2.55× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 2,300.0 | 900.0 | 2.56× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 2,300.0 | 900.0 | 2.56× faster |
| integer operator.positive | 1,024 elements, int64 | 463.6 | 181.2 | 2.56× faster |
| integer operator.add | 3 elements, int64 | 265.0 | 103.5 | 2.56× faster |
| operator.left shift | 3 elements | 283.7 | 110.8 | 2.56× faster |
| Output reuse: copysign | 512 × 3, float64 | 1,050.0 | 410.0 | 2.56× faster |
| integer operator.invert | 3 elements, int64 | 243.1 | 94.9 | 2.56× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,050.0 | 800.0 | 2.56× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 10,000.0 | 3,900.0 | 2.56× faster |
| arcsinh | 1,024 elements | 6,984.5 | 2,723.0 | 2.57× faster |
| round.decimals | 3 elements | 1,589.5 | 619.5 | 2.57× faster |
| Arguments: unique equal nan | 512 elements | 7,005.0 | 2,730.0 | 2.57× faster |
| 2D var reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 9,500.0 | 3,700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 700.0 | 2.57× faster |
| 2D less with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D greater equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,400.0 | 2.57× faster |
| 2D axis 1 sum | 8 × 12 source, float64, reversed | 1,800.0 | 700.0 | 2.57× faster |
| 2D paired-integer assignment | 8 × 12, bool, reversed | 900.0 | 350.0 | 2.57× faster |
| integer operator.absolute | 1,024 elements, int64 | 475.1 | 184.5 | 2.58× faster |
| Arguments: full like shape | 512 × 3, float64 | 1,110.0 | 430.0 | 2.58× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,400.0 | 4,800.0 | 2.58× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=False | 11,900.0 | 4,600.0 | 2.59× faster |
| cos | 1,024 elements | 4,253.7 | 1,644.1 | 2.59× faster |
| diag | 32 elements | 1,050.5 | 406.0 | 2.59× faster |
| 2D any reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,200.0 | 850.0 | 2.59× faster |
| Output reuse: equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| Output reuse: greater equal | 8 × 3, float64 | 440.0 | 170.0 | 2.59× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,850.0 | 1,100.0 | 2.59× faster |
| operator.right shift | 3 elements | 282.6 | 108.7 | 2.60× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,600.0 | 1,000.0 | 2.60× faster |
| 2D arcsinh finite-domain | 8 × 12, float64, reversed | 1,300.0 | 500.0 | 2.60× faster |
| unravel index | 1,024 elements | 1,856.0 | 713.0 | 2.60× faster |
| integer operator.subtract | 3 elements, int64 | 281.4 | 108.0 | 2.61× faster |
| 3D vector unary plus | pre-existing rows | 235.6 | 90.4 | 2.61× faster |
| 2D amin reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,400.0 | 1,300.0 | 2.62× faster |
| 2D vector unary plus | pre-existing rows | 236.8 | 90.5 | 2.62× faster |
| 2D vector negation | pre-existing rows | 237.5 | 90.7 | 2.62× faster |
| Arguments: zeros like shape | 512 × 3, float64 | 1,100.0 | 420.0 | 2.62× faster |
| bool | scalar 3 | 186.0 | 71.0 | 2.62× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 0, keepdims=True | 12,850.0 | 4,900.0 | 2.62× faster |
| where(condition): 2d | 512 × 2 | 4,160.0 | 1,585.0 | 2.62× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,100.0 | 800.0 | 2.62× faster |
| full | 1,024 elements | 730.5 | 278.0 | 2.63× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, contiguous | 2,900.0 | 1,100.0 | 2.64× faster |
| reshape | 1,024 elements | 536.5 | 203.5 | 2.64× faster |
| bitwise invert | 1,024 elements | 491.1 | 186.2 | 2.64× faster |
| shape | 3 elements | 194.0 | 73.5 | 2.64× faster |
| array equiv | 1,024 elements | 1,332.0 | 504.0 | 2.64× faster |
| integer operator.positive | 3 elements, int64 | 247.3 | 93.5 | 2.64× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 4,500.0 | 1,700.0 | 2.65× faster |
| Output reuse: less equal | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Output reuse: greater | 8 × 3, float64 | 450.0 | 170.0 | 2.65× faster |
| Arguments: concatenate axis | 512 × 3, float64 | 3,630.0 | 1,370.0 | 2.65× faster |
| 2D amax reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,650.0 | 1,000.0 | 2.65× faster |
| Output reuse: positive | 512 × 3, float64 | 835.0 | 315.0 | 2.65× faster |
| eye | 32 × 32 | 1,013.0 | 382.0 | 2.65× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, contiguous | 6,900.0 | 2,600.0 | 2.65× faster |
| shape | 1,024 elements | 194.0 | 73.0 | 2.66× faster |
| 2D paired-integer assignment | 8 × 12, float64, reversed | 800.0 | 300.0 | 2.67× faster |
| integer operator.absolute | 3 elements, int64 | 233.1 | 87.3 | 2.67× faster |
| bool | scalar 1,024 | 191.0 | 71.5 | 2.67× faster |
| sum method: dtype=float64 | 8 × 4 × 3, float64 | 1,100.0 | 410.0 | 2.68× faster |
| Arguments: index range | 512 × 3, float64 | 17,955.0 | 6,655.0 | 2.70× faster |
| 2D amin reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,700.0 | 1,000.0 | 2.70× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 700.0 | 2.71× faster |
| Array method: any | 3 elements | 715.5 | 263.5 | 2.72× faster |
| Arguments: stack dtype | 8 × 3, float64 | 1,575.0 | 580.0 | 2.72× faster |
| array equal | 1,024 elements | 1,128.5 | 413.5 | 2.73× faster |
| Output reuse: arcsinh | 512 × 3, float64 | 11,090.0 | 4,060.0 | 2.73× faster |
| transpose | 16 × 64 | 306.0 | 112.0 | 2.73× faster |
| arccos | 1,024 elements | 4,600.1 | 1,679.6 | 2.74× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 6,300.0 | 2,300.0 | 2.74× faster |
| Array method: tolistoftuples.int | 3 × 3 int64 | 289.0 | 105.5 | 2.74× faster |
| 3D vector negation | pre-existing rows | 237.2 | 86.5 | 2.74× faster |
| sum function: dtype=bool | 8 × 4 × 3, float64 | 2,060.0 | 750.0 | 2.75× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 790.0 | 2.75× faster |
| Output reuse: outer | 8-element and 2-element vectors, float64 | 1,210.0 | 440.0 | 2.75× faster |
| transpose | 1 × 3 | 309.0 | 112.0 | 2.76× faster |
| Arguments: ones like shape | 512 × 3, float64 | 1,160.0 | 420.0 | 2.76× faster |
| 2D all reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,350.0 | 850.0 | 2.76× faster |
| 2D not equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,600.0 | 1,300.0 | 2.77× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,500.0 | 900.0 | 2.78× faster |
| 2D axis 1 sum | 48 × 64 source, int64, contiguous | 2,500.0 | 900.0 | 2.78× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 8 × 8, float64 | 1,860.0 | 665.0 | 2.80× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 8 × 8, float64 | 2,170.0 | 775.0 | 2.80× faster |
| Arguments: diff boundaries | 8 × 3, float64 | 8,150.0 | 2,910.0 | 2.80× faster |
| Output reuse: outer | 512-element and 2-element vectors, float64 | 3,950.0 | 1,410.0 | 2.80× faster |
| outer | 1,024 elements | 6,444.5 | 2,299.0 | 2.80× faster |
| Arguments: reshape copy | 8 × 3, float64 | 785.0 | 280.0 | 2.80× faster |
| eye | 2 × 2 | 763.0 | 271.5 | 2.81× faster |
| 2D mean reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 4,500.0 | 1,600.0 | 2.81× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 8 × 8, float64 | 2,280.0 | 810.0 | 2.81× faster |
| Arguments: add output broadcast | 8 × 3, float64 | 760.0 | 270.0 | 2.81× faster |
| Arguments: stack axis | 8 × 3, float64 | 1,605.0 | 570.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,400.0 | 4,400.0 | 2.82× faster |
| 2D std reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,400.0 | 4,400.0 | 2.82× faster |
| diag | 3 elements | 849.5 | 300.5 | 2.83× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,700.0 | 600.0 | 2.83× faster |
| 2D axis 1 take | 48 × 64 source, bool, transposed-strided | 1,700.0 | 600.0 | 2.83× faster |
| sinh | 1,024 elements | 6,532.5 | 2,305.0 | 2.83× faster |
| 3D vector batch norm along axis 1 | 512 × 3, int64, reversed | 7,100.0 | 2,500.0 | 2.84× faster |
| full like | 1,024 elements | 862.0 | 303.5 | 2.84× faster |
| 2D sum reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,700.0 | 950.0 | 2.84× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 2,000.0 | 700.0 | 2.86× faster |
| ones | 1,024 elements | 800.1 | 279.8 | 2.86× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,200.0 | 5,300.0 | 2.87× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 2,300.0 | 800.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 12,650.0 | 4,400.0 | 2.88× faster |
| 2D var reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 12,100.0 | 4,200.0 | 2.88× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,600.0 | 900.0 | 2.89× faster |
| array equiv | 3 elements | 1,058.0 | 366.0 | 2.89× faster |
| Array method: sum | 1,024 elements | 513.6 | 176.4 | 2.91× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,750.0 | 600.0 | 2.92× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 650.0 | 2.92× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 650.0 | 2.92× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 15,250.0 | 5,200.0 | 2.93× faster |
| 2D axis 1 sum | 48 × 64 source, float64, contiguous | 2,650.0 | 900.0 | 2.94× faster |
| Output reuse: stack | 8 × 3, float64 | 1,710.0 | 580.0 | 2.95× faster |
| all | 1,024 elements | 1,311.3 | 442.0 | 2.97× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 14,850.0 | 5,000.0 | 2.97× faster |
| trace | 32 × 32 | 755.5 | 253.5 | 2.98× faster |
| Output reuse: isposinf | 512 × 3, float64 | 1,550.0 | 520.0 | 2.98× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 8 × 8, float64 | 2,240.0 | 750.0 | 2.99× faster |
| Output reuse: sum | 512 × 3, float64 | 5,120.0 | 1,710.0 | 2.99× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 3,900.0 | 1,300.0 | 3.00× faster |
| 2D mean reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 6,000.0 | 2,000.0 | 3.00× faster |
| 2D amin reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 2,400.0 | 800.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 700.0 | 3.00× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,950.0 | 650.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 2,400.0 | 800.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D all reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,800.0 | 600.0 | 3.00× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=True | 2,700.0 | 900.0 | 3.00× faster |
| 2D any reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,800.0 | 600.0 | 3.00× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,300.0 | 5,100.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, contiguous | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, int64, reversed | 1,800.0 | 600.0 | 3.00× faster |
| 2D axis 1 sum | 8 × 12 source, float64, transposed-strided | 1,800.0 | 600.0 | 3.00× faster |
| Output reuse: matmul | 8 × 3, float64 and 3 × 1 | 600.0 | 200.0 | 3.00× faster |
| Arguments: std dtype | 512 × 3, float64 | 14,800.0 | 4,930.0 | 3.00× faster |
| stack | 1,024 elements | 1,821.5 | 605.6 | 3.01× faster |
| sort | 3 elements, non-monotonic | 598.0 | 198.5 | 3.01× faster |
| Arguments: std correction | 512 × 3, float64 | 14,745.0 | 4,890.0 | 3.02× faster |
| matrix norm: ord=None, axis=(2,0) | 2 × 3 × 3, float64 | 1,840.0 | 610.0 | 3.02× faster |
| Arguments: interp period | 512 elements | 9,725.0 | 3,220.0 | 3.02× faster |
| nanmax | 1,024 elements, finite/NaN | 1,853.0 | 613.5 | 3.02× faster |
| array equal | 3 elements | 848.5 | 280.5 | 3.02× faster |
| count nonzero | 3 elements | 231.5 | 76.5 | 3.03× faster |
| Output reuse: sinh | 512 × 3, float64 | 10,270.0 | 3,390.0 | 3.03× faster |
| Array protocol: reversed | 1,024 int64 elements | 22,349.5 | 7,369.7 | 3.03× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 15,800.0 | 5,200.0 | 3.04× faster |
| Output reuse: clip | 8 × 3, float64 | 1,430.0 | 470.0 | 3.04× faster |
| Output reuse: std | 512 × 3, float64 | 14,780.0 | 4,850.0 | 3.05× faster |
| reshape | 3 elements | 558.0 | 182.5 | 3.06× faster |
| trace | 1 × 3 | 755.5 | 247.0 | 3.06× faster |
| int64 | scalar 1,024 | 214.5 | 70.0 | 3.06× faster |
| intp | scalar 1,024 | 213.0 | 69.5 | 3.06× faster |
| int64 | scalar 3 | 213.5 | 69.5 | 3.07× faster |
| nonzero | 1,024 elements | 2,421.5 | 787.5 | 3.07× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 2,000.0 | 650.0 | 3.08× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 2,000.0 | 650.0 | 3.08× faster |
| intp | scalar 3 | 214.0 | 69.5 | 3.08× faster |
| 2D sinh finite-domain | 48 × 64, float64, contiguous | 19,100.0 | 6,200.0 | 3.08× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,850.0 | 600.0 | 3.08× faster |
| nanmin | 1,024 elements, finite/NaN | 1,888.5 | 612.0 | 3.09× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,800.0 | 2,200.0 | 3.09× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 8 × 8, float64 | 2,040.0 | 660.0 | 3.09× faster |
| fliplr | 1,024 elements | 289.0 | 93.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sum reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=False | 2,800.0 | 900.0 | 3.11× faster |
| 2D sinh finite-domain | 48 × 64, float64, reversed | 19,300.0 | 6,200.0 | 3.11× faster |
| fliplr | 3 elements | 290.0 | 92.5 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,200.0 | 3.14× faster |
| squared distance | 1,024 elements | 1,325.6 | 422.1 | 3.14× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,250.0 | 2,300.0 | 3.15× faster |
| Array protocol: iter | 3 int64 elements | 445.9 | 141.4 | 3.15× faster |
| Array protocol: iter | 1,024 int64 elements | 22,021.0 | 6,977.1 | 3.16× faster |
| flatnonzero | 1,024 elements | 2,700.5 | 854.0 | 3.16× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D sum reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D prod reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amin reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D amax reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D all reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, int64, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| 2D axis 1 sum | 8 × 12 source, bool, transposed-strided | 1,900.0 | 600.0 | 3.17× faster |
| Arguments: std ddof | 512 × 3, float64 | 14,935.0 | 4,700.0 | 3.18× faster |
| 2D std reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,300.0 | 4,800.0 | 3.19× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,200.0 | 1,000.0 | 3.20× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,400.0 | 2,000.0 | 3.20× faster |
| 2D axis 1 sum | 48 × 64 source, int64, reversed | 3,200.0 | 1,000.0 | 3.20× faster |
| Array method: any | 1,024 elements | 872.5 | 272.0 | 3.21× faster |
| frombuffer.offset | 1,024 elements | 431.5 | 134.5 | 3.21× faster |
| 2D sqrt finite-domain | 8 × 12, float64, reversed | 390.3 | 121.3 | 3.22× faster |
| frombuffer.offset | 3 elements | 434.5 | 135.0 | 3.22× faster |
| 2D less equal with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 3,550.0 | 1,100.0 | 3.23× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 2,100.0 | 650.0 | 3.23× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, contiguous | 4,200.0 | 1,300.0 | 3.23× faster |
| 2D axis 1 take | 48 × 64 source, float64, transposed-strided | 2,100.0 | 650.0 | 3.23× faster |
| divmod | 3 elements | 553.5 | 170.8 | 3.24× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D all reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D all reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,600.0 | 800.0 | 3.25× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 1,950.0 | 600.0 | 3.25× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,950.0 | 600.0 | 3.25× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 15,000.0 | 4,600.0 | 3.26× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,900.0 | 2,100.0 | 3.29× faster |
| positive | 1,024 elements | 612.9 | 186.5 | 3.29× faster |
| 2D var reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 15,800.0 | 4,800.0 | 3.29× faster |
| Arguments: moveaxis axes | 8 × 3, float64 | 2,140.0 | 650.0 | 3.29× faster |
| Array protocol: repr | 1,024 int64 elements | 18,945.5 | 5,753.1 | 3.29× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 3,300.0 | 1,000.0 | 3.30× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,600.0 | 2,000.0 | 3.30× faster |
| matrix norm: ord=-inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,155.0 | 650.0 | 3.32× faster |
| matmul | 3 elements | 468.3 | 141.2 | 3.32× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,300.0 | 2,200.0 | 3.32× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D sum reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D prod reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amin reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D amax reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 2,000.0 | 600.0 | 3.33× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 6,000.0 | 1,800.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, contiguous | 2,000.0 | 600.0 | 3.33× faster |
| 2D axis 1 sum | 8 × 12 source, bool, reversed | 2,000.0 | 600.0 | 3.33× faster |
| vector norm: ord=-inf, axis=0 | 512 elements | 1,270.0 | 380.0 | 3.34× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 3,350.0 | 1,000.0 | 3.35× faster |
| Arguments: moveaxis axes | 512 × 3, float64 | 2,145.0 | 640.0 | 3.35× faster |
| argmax | 1,024 elements | 1,076.5 | 320.5 | 3.36× faster |
| broadcast arrays | 1,024 elements | 991.0 | 294.5 | 3.37× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,400.0 | 1,900.0 | 3.37× faster |
| cumprod | 1,024 elements | 4,424.6 | 1,313.3 | 3.37× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 2,700.0 | 800.0 | 3.38× faster |
| 2D where with reversed rows | 48 × 64 source, bool, contiguous | 2,700.0 | 800.0 | 3.38× faster |
| Array method: sum | 3 elements | 353.7 | 104.8 | 3.38× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 6,100.0 | 1,800.0 | 3.39× faster |
| random.randint | 1,024 elements | 9,339.0 | 2,755.5 | 3.39× faster |
| diff | 3 elements | 1,384.0 | 407.5 | 3.40× faster |
| broadcast arrays | 3 elements | 987.5 | 290.5 | 3.40× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 3,400.0 | 1,000.0 | 3.40× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,800.0 | 2,000.0 | 3.40× faster |
| linspace: dtype=float64 | 512 samples | 3,300.0 | 970.0 | 3.40× faster |
| sum function: dtype=int64 | 8 × 4 × 3, float64 | 1,940.0 | 570.0 | 3.40× faster |
| flatnonzero | 3 elements | 776.5 | 227.5 | 3.41× faster |
| 2D prod reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,050.0 | 600.0 | 3.42× faster |
| 2D any reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 2,050.0 | 600.0 | 3.42× faster |
| 2D remainder with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D mod with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,100.0 | 1,200.0 | 3.42× faster |
| 2D axis 1 take | 48 × 64 source, int64, transposed-strided | 2,050.0 | 600.0 | 3.42× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 6,500.0 | 1,900.0 | 3.42× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 6,500.0 | 1,900.0 | 3.42× faster |
| moveaxis | 16 × 64 | 2,012.0 | 587.5 | 3.42× faster |
| moveaxis | 1 × 3 | 2,004.5 | 585.0 | 3.43× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 7,200.0 | 2,100.0 | 3.43× faster |
| isneginf | 1,024 elements | 1,214.5 | 353.0 | 3.44× faster |
| Arguments: clip aliases | 512 × 3, float64 | 2,100.0 | 610.0 | 3.44× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=True | 3,100.0 | 900.0 | 3.44× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 6,200.0 | 1,800.0 | 3.44× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 6,900.0 | 2,000.0 | 3.45× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, contiguous | 20,700.0 | 6,000.0 | 3.45× faster |
| 2D arcsinh finite-domain | 48 × 64, float64, reversed | 21,049.5 | 6,100.0 | 3.45× faster |
| random.rand | 3 elements | 472.5 | 136.5 | 3.46× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 3,300.0 | 950.0 | 3.47× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 0, keepdims=True | 6,600.0 | 1,900.0 | 3.47× faster |
| matrix norm: ord=inf, axis=(1,2) | 2 × 3 × 3, float64 | 2,050.0 | 590.0 | 3.47× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,300.0 | 2,100.0 | 3.48× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D amin reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 2,100.0 | 600.0 | 3.50× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,500.0 | 1,000.0 | 3.50× faster |
| 2D any reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 2,100.0 | 600.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=False | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 0, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D any reduction | 48 × 64, int64, contiguous, axis 1, keepdims=True | 2,800.0 | 800.0 | 3.50× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=True | 7,350.0 | 2,100.0 | 3.50× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, reversed inputs, strided output | 4,200.0 | 1,200.0 | 3.50× faster |
| matrix norm: ord=None, axis=(1,2) | 2 × 3 × 3, float64 | 1,780.0 | 505.0 | 3.52× faster |
| matrix norm: ord=fro, axis=(1,2) | 2 × 3 × 3, float64 | 1,800.0 | 510.0 | 3.53× faster |
| matrix norm: ord=1, axis=(1,2) | 2 × 3 × 3, float64 | 2,030.0 | 575.0 | 3.53× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=False | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D mean reduction | 48 × 64, float64, contiguous, axis 1, keepdims=True | 3,900.0 | 1,100.0 | 3.55× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,550.0 | 1,000.0 | 3.55× faster |
| 2D sum reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,200.0 | 900.0 | 3.56× faster |
| 2D axis 1 take | 48 × 64 source, float64, reversed | 2,500.0 | 700.0 | 3.57× faster |
| 2D power with broadcast output | 512 × 3, int64/int64, contiguous | 4,300.0 | 1,200.0 | 3.58× faster |
| identity | 32 × 32 | 1,466.5 | 409.0 | 3.59× faster |
| stack | 3 elements | 1,340.0 | 373.6 | 3.59× faster |
| vecdot | 3 elements | 402.0 | 112.0 | 3.59× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,800.0 | 500.0 | 3.60× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 0, keepdims=False | 3,600.0 | 1,000.0 | 3.60× faster |
| 2D axis 1 sum | 8 × 12 source, float64, contiguous | 1,800.0 | 500.0 | 3.60× faster |
| meshgrid | two 32-element vectors | 7,954.0 | 2,207.5 | 3.60× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 0, keepdims=False | 3,250.0 | 900.0 | 3.61× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 0, keepdims=True | 3,250.0 | 900.0 | 3.61× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 0, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| 2D std reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,500.0 | 1,800.0 | 3.61× faster |
| 3D vector subtraction | indexed row, tuple as right operand | 522.6 | 144.3 | 3.62× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 6,900.0 | 1,900.0 | 3.63× faster |
| 2D sum reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 2,000.0 | 550.0 | 3.64× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 550.0 | 3.64× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=True | 3,100.0 | 850.0 | 3.65× faster |
| Arguments: clip bounds | 512 × 3, float64 | 1,790.0 | 490.0 | 3.65× faster |
| Arguments: index range | 8 × 3, float64 | 1,535.0 | 420.0 | 3.65× faster |
| Output reuse: mean | 512 × 3, float64 | 6,225.0 | 1,700.0 | 3.66× faster |
| 2D mean reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| 2D mean reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 3,300.0 | 900.0 | 3.67× faster |
| Arguments: index tuple | 512 × 3, float64 | 1,100.0 | 300.0 | 3.67× faster |
| 3D vector subtraction | indexed row, tuple as left operand | 522.0 | 142.1 | 3.67× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=False | 7,000.0 | 1,900.0 | 3.68× faster |
| 2D vector subtraction | indexed row, tuple as left operand | 499.6 | 135.1 | 3.70× faster |
| 2D prod reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 1,850.0 | 500.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,700.0 | 1,000.0 | 3.70× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 0, keepdims=True | 7,400.0 | 2,000.0 | 3.70× faster |
| linspace: dtype=int64 | 512 samples | 3,985.0 | 1,075.0 | 3.71× faster |
| integer operator.matmul | 3 elements, int64 | 449.9 | 121.2 | 3.71× faster |
| 3D vector component-wise multiplication | indexed row, tuple as left operand | 522.8 | 140.8 | 3.71× faster |
| Arguments: add casting unsafe | 8 × 3, float64 | 780.0 | 210.0 | 3.71× faster |
| ones like | 1,024 elements | 1,044.5 | 281.0 | 3.72× faster |
| Output reuse: argmax | 512 × 3, float64 | 2,120.0 | 570.0 | 3.72× faster |
| 2D vector component-wise division | indexed row, tuple as left operand | 493.0 | 131.6 | 3.75× faster |
| ravel multi index | 3 elements | 644.5 | 172.0 | 3.75× faster |
| 2D where with reversed rows | 48 × 64 source, bool, reversed | 3,000.0 | 800.0 | 3.75× faster |
| Output reuse: cumsum | 512 × 3, float64 | 4,660.0 | 1,240.0 | 3.76× faster |
| Arguments: searchsorted right | 512 elements | 790.0 | 210.0 | 3.76× faster |
| Output reuse: argmin | 8 × 3, float64 | 790.0 | 210.0 | 3.76× faster |
| Output reuse: radians | 512 × 3, float64 | 1,770.0 | 470.0 | 3.77× faster |
| Arguments: diff order axis | 512 × 3, float64 | 5,640.0 | 1,490.0 | 3.79× faster |
| ix  | 1,024 elements | 1,681.9 | 443.9 | 3.79× faster |
| 2D vector component-wise multiplication | indexed row, tuple as left operand | 509.0 | 134.3 | 3.79× faster |
| sum function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 1,820.0 | 480.0 | 3.79× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D sum reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D prod reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D amin reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D amax reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D all reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 1,900.0 | 500.0 | 3.80× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 1,900.0 | 500.0 | 3.80× faster |
| 2D vector addition | indexed row, tuple as left operand | 507.4 | 133.4 | 3.80× faster |
| rollaxis | 16 × 64 | 496.5 | 130.5 | 3.80× faster |
| Arguments: var correction | 512 × 3, float64 | 14,350.0 | 3,770.0 | 3.81× faster |
| where | 1,024 elements | 1,107.7 | 291.0 | 3.81× faster |
| Arguments: var dtype | 512 × 3, float64 | 14,225.0 | 3,735.0 | 3.81× faster |
| Output reuse: argmax | 8 × 3, float64 | 800.0 | 210.0 | 3.81× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 6,100.0 | 1,600.0 | 3.81× faster |
| identity | 2 × 2 | 1,125.0 | 295.0 | 3.81× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, reversed, axis 1 | 4,200.0 | 1,100.0 | 3.82× faster |
| Arguments: cumprod dtype | 512 × 3, float64 | 5,310.0 | 1,390.0 | 3.82× faster |
| Arguments: cumsum dtype | 512 × 3, float64 | 5,315.0 | 1,390.0 | 3.82× faster |
| where | 3 elements | 517.4 | 135.2 | 3.83× faster |
| mean method: dtype=bool | 8 × 4 × 3, float64 | 2,875.0 | 750.0 | 3.83× faster |
| linspace: dtype=bool | 512 samples | 3,565.0 | 930.0 | 3.83× faster |
| Output reuse: cumprod | 512 × 3, float64 | 4,740.0 | 1,235.0 | 3.84× faster |
| 2D vector component-wise division | indexed row, tuple as right operand | 497.1 | 129.5 | 3.84× faster |
| expand dims | 3 elements | 1,178.5 | 307.0 | 3.84× faster |
| 3D vector component-wise division | indexed row, tuple as left operand | 510.2 | 132.6 | 3.85× faster |
| 2D vector subtraction | indexed row, tuple as right operand | 503.8 | 130.9 | 3.85× faster |
| 2D var reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 6,550.0 | 1,700.0 | 3.85× faster |
| rollaxis | 1 × 3 | 504.0 | 130.5 | 3.86× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 0, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=False | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, float64, reversed, axis 1, keepdims=True | 3,100.0 | 800.0 | 3.88× faster |
| 2D mean reduction | 6 × 9, bool, contiguous, axis 0, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| 2D all reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 900.0 | 3.89× faster |
| Arguments: index tuple | 8 × 3, float64 | 1,110.0 | 285.0 | 3.89× faster |
| linspace: retstep=True | 512 samples | 3,080.0 | 790.0 | 3.90× faster |
| Output reuse: nanmax | 512 × 3, float64 | 9,000.0 | 2,300.0 | 3.91× faster |
| 3D vector addition | indexed row, tuple as left operand | 525.6 | 134.2 | 3.92× faster |
| ix  | 3 elements | 1,663.6 | 423.5 | 3.93× faster |
| 3D vector component-wise division | indexed row, tuple as right operand | 512.1 | 130.1 | 3.94× faster |
| matrix norm: ord=-1, axis=(1,2) | 2 × 3 × 3, float64 | 2,130.0 | 540.0 | 3.94× faster |
| broadcast shapes | 3 elements | 964.5 | 244.5 | 3.94× faster |
| 3D vector addition | indexed row, tuple as right operand | 521.3 | 131.7 | 3.96× faster |
| take | 3 elements | 682.0 | 172.0 | 3.97× faster |
| 2D vector subtraction | existing row, tuple as left operand | 420.8 | 106.1 | 3.97× faster |
| Output reuse: var | 512 × 3, float64 | 14,505.0 | 3,645.0 | 3.98× faster |
| 3D vector component-wise division | existing row, tuple as left operand | 432.7 | 108.4 | 3.99× faster |
| 2D vector component-wise division | existing row, tuple as left operand | 413.9 | 103.6 | 4.00× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=True | 3,600.0 | 900.0 | 4.00× faster |
| 2D any reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 2,000.0 | 500.0 | 4.00× faster |
| Arguments: searchsorted right | 8 elements | 760.0 | 190.0 | 4.00× faster |
| Arguments: full like shape | 8 × 3, float64 | 920.0 | 230.0 | 4.00× faster |
| 2D vector addition | indexed row, tuple as right operand | 522.6 | 130.4 | 4.01× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, reversed inputs, strided output | 12,100.0 | 3,000.0 | 4.03× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, reversed inputs, strided output | 11,700.0 | 2,900.0 | 4.03× faster |
| expand dims | 1,024 elements | 1,242.0 | 307.5 | 4.04× faster |
| Arguments: ones like shape | 8 × 3, float64 | 910.0 | 225.0 | 4.04× faster |
| distance | 1,024 elements | 1,774.3 | 438.0 | 4.05× faster |
| Arguments: zeros like shape | 8 × 3, float64 | 935.0 | 230.0 | 4.07× faster |
| deg2rad | 1,024 elements | 1,187.9 | 292.2 | 4.07× faster |
| 2D power with broadcast output | 512 × 3, float64/int64, contiguous | 11,800.0 | 2,900.0 | 4.07× faster |
| radians | 1,024 elements | 1,239.1 | 304.3 | 4.07× faster |
| 2D vector component-wise multiplication | indexed row, tuple as right operand | 538.7 | 131.8 | 4.09× faster |
| sum function: axis=(0,2) | 8 × 4 × 3, float64 | 1,840.0 | 450.0 | 4.09× faster |
| Arguments: var ddof | 512 × 3, float64 | 14,360.0 | 3,510.0 | 4.09× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 4,100.0 | 1,000.0 | 4.10× faster |
| 2D vector component-wise multiplication | existing row, tuple as left operand | 428.3 | 104.4 | 4.10× faster |
| vector norm: ord=inf, axis=0 | 512 elements | 1,600.0 | 390.0 | 4.10× faster |
| 2D power with broadcast output | 512 × 3, int64/float64, contiguous | 11,900.0 | 2,900.0 | 4.10× faster |
| mean method: dtype=int64 | 512 × 4 × 3, float64 | 28,805.0 | 7,010.0 | 4.11× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 900.0 | 4.11× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=True | 3,700.0 | 900.0 | 4.11× faster |
| Output reuse: cumprod | 8 × 3, float64 | 1,445.0 | 350.0 | 4.13× faster |
| 3D vector addition | existing row, tuple as right operand | 444.2 | 107.4 | 4.14× faster |
| matmul | 1,024 elements | 912.0 | 219.8 | 4.15× faster |
| 2D vector subtraction | existing row, tuple as right operand | 446.0 | 107.4 | 4.15× faster |
| 3D vector component-wise multiplication | indexed row, tuple as right operand | 553.2 | 132.9 | 4.16× faster |
| broadcast to | 1,024 elements | 1,720.5 | 413.0 | 4.17× faster |
| hstack | 1,024 elements | 1,413.3 | 339.2 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, contiguous | 2,500.0 | 600.0 | 4.17× faster |
| 3D vector batch norm along axis 1 | 8 × 3, int64, reversed | 2,500.0 | 600.0 | 4.17× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,750.0 | 900.0 | 4.17× faster |
| Arguments: argsort descending | 8 × 3, float64 | 1,250.0 | 300.0 | 4.17× faster |
| 3D vector subtraction | existing row, tuple as left operand | 444.6 | 106.4 | 4.18× faster |
| concatenate unequal 2D shapes | 512 × 3 and 512 × 2, bool, contiguous, axis 1 | 4,600.0 | 1,100.0 | 4.18× faster |
| mean function: dtype=int64 | 512 × 4 × 3, float64 | 29,165.0 | 6,930.0 | 4.21× faster |
| 2D vector addition | existing row, tuple as right operand | 453.8 | 107.8 | 4.21× faster |
| 2D vector component-wise multiplication | existing row, tuple as right operand | 433.9 | 103.0 | 4.21× faster |
| Array method: all | 3 elements | 641.5 | 152.2 | 4.21× faster |
| 2D amin reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 2D amax reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D all reduction | 48 × 64, bool, reversed, axis 0, keepdims=True | 3,800.0 | 900.0 | 4.22× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 0, keepdims=False | 3,800.0 | 900.0 | 4.22× faster |
| 3D vector component-wise division | existing row, tuple as right operand | 444.4 | 104.7 | 4.24× faster |
| Output reuse: argmin | 512 × 3, float64 | 2,420.0 | 570.0 | 4.25× faster |
| broadcast shapes | 1,024 elements | 1,045.0 | 246.0 | 4.25× faster |
| full | 3 elements | 479.0 | 112.5 | 4.26× faster |
| Output reuse: cumsum | 8 × 3, float64 | 1,450.0 | 340.0 | 4.26× faster |
| zeros like: dtype=bool | 8 elements | 790.0 | 185.0 | 4.27× faster |
| 3D vector component-wise multiplication | existing row, tuple as left operand | 447.9 | 104.7 | 4.28× faster |
| isposinf | 1,024 elements | 1,506.5 | 352.0 | 4.28× faster |
| 2D axis 1 sum | 48 × 64 source, bool, contiguous | 3,000.0 | 700.0 | 4.29× faster |
| 2D vector component-wise division | existing row, tuple as right operand | 427.0 | 99.2 | 4.30× faster |
| integer divide | 3 elements, int64 | 524.5 | 121.8 | 4.31× faster |
| around | 1,024 elements | 934.0 | 216.5 | 4.31× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D any reduction | 48 × 64, bool, reversed, axis 0, keepdims=False | 3,900.0 | 900.0 | 4.33× faster |
| 2D axis 1 take | 48 × 64 source, int64, reversed | 2,600.0 | 600.0 | 4.33× faster |
| 2D vector addition | existing row, tuple as left operand | 451.5 | 104.1 | 4.34× faster |
| full like | 3 elements | 609.5 | 140.5 | 4.34× faster |
| sum function: out | 8 × 4 × 3, float64 | 1,780.0 | 410.0 | 4.34× faster |
| broadcast to | 3 elements | 1,749.0 | 402.5 | 4.35× faster |
| 3D vector subtraction | existing row, tuple as right operand | 468.0 | 107.5 | 4.35× faster |
| 3D vector component-wise multiplication | existing row, tuple as right operand | 448.6 | 103.0 | 4.36× faster |
| 2D vector cross product | pre-existing rows | 334.5 | 76.8 | 4.36× faster |
| Arguments: index memoryview | 512 × 3, float64 | 4,360.0 | 1,000.0 | 4.36× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=False | 3,500.0 | 800.0 | 4.38× faster |
| Arguments: nansum dtype | 512 × 3, float64 | 7,370.0 | 1,680.0 | 4.39× faster |
| unique: return index | 512 elements | 8,650.0 | 1,970.0 | 4.39× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, contiguous | 2,200.0 | 500.0 | 4.40× faster |
| Arguments: array split axis | 8 × 3, float64 | 4,009.9 | 910.0 | 4.41× faster |
| cumsum | 1,024 elements | 4,466.0 | 1,012.0 | 4.41× faster |
| sum method: dtype=int64 | 512 × 4 × 3, float64 | 26,435.0 | 5,990.0 | 4.41× faster |
| ptp | 1,024 elements | 1,653.5 | 373.5 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=False | 3,100.0 | 700.0 | 4.43× faster |
| 2D sum reduction | 48 × 64, bool, contiguous, axis 1, keepdims=True | 3,100.0 | 700.0 | 4.43× faster |
| integer true divide | 3 elements, int64 | 544.2 | 122.6 | 4.44× faster |
| 2D all reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 4,000.0 | 900.0 | 4.44× faster |
| 3D vector addition | existing row, tuple as left operand | 468.2 | 105.0 | 4.46× faster |
| Output reuse: amax | 512 × 3, float64 | 8,940.0 | 2,000.0 | 4.47× faster |
| operator.matmul | 3 elements | 447.0 | 100.0 | 4.47× faster |
| clip | 1,024 elements | 1,659.8 | 370.8 | 4.48× faster |
| Arguments: array split axis | 512 × 3, float64 | 4,030.0 | 900.0 | 4.48× faster |
| 2D any reduction | 48 × 64, float64, reversed, axis 1, keepdims=True | 3,600.0 | 800.0 | 4.50× faster |
| 3D vector dot product | pre-existing rows | 349.1 | 77.5 | 4.50× faster |
| integer operator.true divide | 3 elements, int64 | 533.7 | 117.6 | 4.54× faster |
| mean function: dtype=bool | 8 × 4 × 3, float64 | 3,280.0 | 720.0 | 4.56× faster |
| sum function: dtype=int64 | 512 × 4 × 3, float64 | 27,110.0 | 5,945.0 | 4.56× faster |
| mean method: dtype=int64 | 8 × 4 × 3, float64 | 2,830.0 | 620.0 | 4.56× faster |
| meshgrid | two 3-element vectors | 7,340.5 | 1,601.0 | 4.58× faster |
| mean method: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,310.0 | 500.0 | 4.62× faster |
| 2D vector dot product | pre-existing rows | 355.2 | 76.8 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=False | 3,700.0 | 800.0 | 4.62× faster |
| 2D any reduction | 48 × 64, int64, reversed, axis 1, keepdims=True | 3,700.0 | 800.0 | 4.62× faster |
| zeros like: dtype=int | 8 elements | 790.0 | 170.0 | 4.65× faster |
| Output reuse: degrees | 512 × 3, float64 | 1,770.0 | 380.0 | 4.66× faster |
| Output reuse: dot | 512 × 3, float64 and 3 × 1 | 1,680.0 | 360.0 | 4.67× faster |
| linspace: endpoint=False | 512 samples | 3,060.0 | 655.0 | 4.67× faster |
| zeros like: dtype=bool | 512 elements | 850.0 | 180.0 | 4.72× faster |
| Arguments: cumsum axis | 512 × 3, float64 | 4,545.0 | 960.0 | 4.73× faster |
| sum function: dtype=float64 | 8 × 4 × 3, float64 | 1,800.0 | 380.0 | 4.74× faster |
| Arguments: prod dtype | 512 × 3, float64 | 4,985.0 | 1,050.0 | 4.75× faster |
| operator.matmul | 1,024 elements | 871.5 | 183.0 | 4.76× faster |
| round | 1,024 elements | 864.1 | 180.5 | 4.79× faster |
| zeros like: dtype=float | 8 elements | 815.0 | 170.0 | 4.79× faster |
| Output reuse: prod | 512 × 3, float64 | 4,560.0 | 950.0 | 4.80× faster |
| argwhere | 1,024 elements | 3,730.2 | 773.2 | 4.82× faster |
| unique with inverse indices | 512 elements, int64, contiguous | 11,100.0 | 2,300.0 | 4.83× faster |
| unique with inverse indices | 512 elements, int64, reversed | 11,100.0 | 2,300.0 | 4.83× faster |
| interp | 3 elements | 596.5 | 123.5 | 4.83× faster |
| dot | 3 elements | 356.6 | 73.1 | 4.88× faster |
| Output reuse: logical xor | 8 × 3, float64 | 980.0 | 200.0 | 4.90× faster |
| zeros like | 1,024 elements | 971.6 | 196.7 | 4.94× faster |
| array | 1,024 elements | 18,494.0 | 3,724.9 | 4.96× faster |
| zeros like: dtype=int | 512 elements | 970.0 | 195.0 | 4.97× faster |
| 3D vector batch norm along axis 1 | 8 × 3, float64, reversed | 2,500.0 | 500.0 | 5.00× faster |
| Arguments: prod dtype | 8 × 3, float64 | 1,550.0 | 310.0 | 5.00× faster |
| rad2deg | 1,024 elements | 1,179.9 | 234.6 | 5.03× faster |
| degrees | 1,024 elements | 1,187.6 | 235.0 | 5.05× faster |
| interp.unordered | 3 elements | 647.0 | 128.0 | 5.05× faster |
| Output reuse: isneginf | 8 × 3, float64 | 860.0 | 170.0 | 5.06× faster |
| Output reuse: trace | 512 × 3 × 3, float64 | 4,705.0 | 930.0 | 5.06× faster |
| dot | 1,024 elements | 797.6 | 157.3 | 5.07× faster |
| mean method: axis=(0,2) | 8 × 4 × 3, float64 | 2,445.0 | 480.0 | 5.09× faster |
| mean function: dtype=int64 | 8 × 4 × 3, float64 | 3,240.0 | 635.0 | 5.10× faster |
| 2D axis 1 sum | 48 × 64 source, bool, reversed | 3,600.0 | 700.0 | 5.14× faster |
| zeros like: dtype=float | 512 elements | 980.0 | 190.0 | 5.16× faster |
| inner | 1,024 elements | 922.0 | 178.5 | 5.17× faster |
| mean method: out | 8 × 4 × 3, float64 | 2,340.0 | 450.0 | 5.20× faster |
| Output reuse: logical and | 8 × 3, float64 | 1,040.0 | 200.0 | 5.20× faster |
| Array method: mean | 1,024 elements | 1,642.5 | 315.0 | 5.21× faster |
| mean method: dtype=float64 | 8 × 4 × 3, float64 | 2,295.0 | 440.0 | 5.22× faster |
| 2D vector squared length | pre-existing rows | 385.7 | 73.6 | 5.24× faster |
| repeat | 3 elements | 723.0 | 137.5 | 5.26× faster |
| determinant | 32 × 32 | 6,511.1 | 1,238.2 | 5.26× faster |
| Output reuse: logical or | 8 × 3, float64 | 1,000.0 | 190.0 | 5.26× faster |
| Output reuse: nanmin | 512 × 3, float64 | 9,020.0 | 1,710.0 | 5.27× faster |
| Output reuse: matmul | 512 × 3, float64 and 3 × 1 | 1,900.0 | 360.0 | 5.28× faster |
| linalg.det | 32 × 32 | 6,229.4 | 1,179.5 | 5.28× faster |
| vector norm: ord=-inf, axis=0 | 8 elements | 1,060.0 | 200.0 | 5.30× faster |
| squared length | 1,024 elements | 828.2 | 155.7 | 5.32× faster |
| Array method: mean | 3 elements | 1,409.0 | 264.5 | 5.33× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=True | 3,750.0 | 700.0 | 5.36× faster |
| 2D sum reduction | 48 × 64, bool, reversed, axis 1, keepdims=False | 3,800.0 | 700.0 | 5.43× faster |
| Arguments: divmod partial out | 512 × 3, float64 | 7,300.0 | 1,340.0 | 5.45× faster |
| amax | 1,024 elements | 1,033.8 | 188.7 | 5.48× faster |
| amin | 1,024 elements | 1,042.9 | 190.0 | 5.49× faster |
| 3D vector squared length | pre-existing rows | 389.4 | 70.9 | 5.49× faster |
| std | 1,024 elements | 6,064.0 | 1,104.0 | 5.49× faster |
| Arguments: cumsum dtype | 8 × 3, float64 | 1,770.0 | 320.0 | 5.53× faster |
| Arguments: cumprod dtype | 8 × 3, float64 | 1,780.0 | 320.0 | 5.56× faster |
| squared length | 3 elements | 393.1 | 70.4 | 5.58× faster |
| mean function: axis=(0,2), dtype=float64, out | 8 × 4 × 3, float64 | 2,835.0 | 500.0 | 5.67× faster |
| diagflat | 32 elements | 2,621.0 | 455.0 | 5.76× faster |
| Array protocol: contains | 1,024 int64 elements | 1,180.8 | 204.7 | 5.77× faster |
| Output reuse: nansum | 512 × 3, float64 | 7,270.0 | 1,260.0 | 5.77× faster |
| hstack | 3 elements | 896.5 | 155.1 | 5.78× faster |
| argmin | 1,024 elements | 1,067.5 | 184.5 | 5.79× faster |
| Output reuse: amax | 8 × 3, float64 | 1,390.0 | 240.0 | 5.79× faster |
| Output reuse: sum | 8 × 3, float64 | 1,310.0 | 225.0 | 5.82× faster |
| vector norm: ord=1, axis=0 | 8 elements | 1,050.0 | 180.0 | 5.83× faster |
| ravel multi index | 1,024 elements | 3,769.5 | 643.0 | 5.86× faster |
| Arguments: cumsum axis | 8 × 3, float64 | 1,290.0 | 220.0 | 5.86× faster |
| Arguments: nansum dtype | 8 × 3, float64 | 3,175.0 | 540.0 | 5.88× faster |
| ones | 3 elements | 542.8 | 91.6 | 5.93× faster |
| unique: return index, return counts, return inverse | 512 elements | 16,805.0 | 2,830.0 | 5.94× faster |
| Arguments: unique options | 512 elements | 16,580.0 | 2,780.0 | 5.96× faster |
| Output reuse: prod | 8 × 3, float64 | 1,255.0 | 210.0 | 5.98× faster |
| matrix norm: ord=2, axis=(1,2) | 2 × 3 × 3, float64 | 10,115.0 | 1,690.0 | 5.99× faster |
| matrix norm: ord=nuc, axis=(1,2) | 2 × 3 × 3, float64 | 10,380.0 | 1,730.0 | 6.00× faster |
| isclose | 1,024 elements | 11,320.5 | 1,877.5 | 6.03× faster |
| Arguments: diff order axis | 8 × 3, float64 | 2,620.0 | 430.0 | 6.09× faster |
| matrix norm: ord=-2, axis=(1,2) | 2 × 3 × 3, float64 | 10,135.0 | 1,650.0 | 6.14× faster |
| Output reuse: all | 8 × 3, float64 | 1,300.0 | 210.0 | 6.19× faster |
| Output reuse: any | 8 × 3, float64 | 1,310.0 | 210.0 | 6.24× faster |
| Output reuse: isposinf | 8 × 3, float64 | 1,070.0 | 170.0 | 6.29× faster |
| Arguments: sort descending | 8 × 3, float64 | 1,890.0 | 300.0 | 6.30× faster |
| argmax | 3 elements | 779.5 | 123.5 | 6.31× faster |
| Output reuse: amin | 8 × 3, float64 | 1,390.0 | 220.0 | 6.32× faster |
| mean function: axis=(0,2) | 8 × 4 × 3, float64 | 2,980.0 | 470.0 | 6.34× faster |
| Output reuse: amin | 512 × 3, float64 | 8,950.0 | 1,410.0 | 6.35× faster |
| argmin | 3 elements | 783.5 | 123.0 | 6.37× faster |
| sum method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 25,800.0 | 4,035.0 | 6.39× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 3,200.0 | 500.0 | 6.40× faster |
| 2D mean reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 3,200.0 | 500.0 | 6.40× faster |
| mean function: out | 8 × 4 × 3, float64 | 2,890.0 | 450.0 | 6.42× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 512 samples | 13,430.0 | 2,080.0 | 6.46× faster |
| outer | 3 elements | 1,085.5 | 168.0 | 6.46× faster |
| sum | 1,024 elements | 1,112.6 | 171.0 | 6.51× faster |
| Arguments: count nonzero keepdims | 512 × 3, float64 | 5,210.0 | 800.0 | 6.51× faster |
| diagflat | 3 elements | 2,296.5 | 352.0 | 6.52× faster |
| mean function: dtype=float64 | 8 × 4 × 3, float64 | 2,690.0 | 410.0 | 6.56× faster |
| ones like | 3 elements | 769.0 | 117.0 | 6.57× faster |
| Output reuse: trace | 8 × 3 × 3, float64 | 1,250.0 | 190.0 | 6.58× faster |
| Arguments: clip aliases | 8 × 3, float64 | 1,780.0 | 270.0 | 6.59× faster |
| vector norm: ord=inf, axis=0 | 8 elements | 1,335.0 | 200.0 | 6.67× faster |
| ptp | 3 elements | 1,348.5 | 201.5 | 6.69× faster |
| around | 3 elements | 790.0 | 117.5 | 6.72× faster |
| linspace | 1,024 elements | 3,141.7 | 464.1 | 6.77× faster |
| argsort | 3 elements, non-monotonic | 908.5 | 132.5 | 6.86× faster |
| searchsorted | 3 elements | 665.5 | 95.5 | 6.97× faster |
| unique: return index | 8 elements | 2,800.0 | 400.0 | 7.00× faster |
| linspace: dtype=int64 | 8 samples | 3,300.0 | 470.0 | 7.02× faster |
| linspace: dtype=float64 | 8 samples | 2,880.0 | 410.0 | 7.02× faster |
| random.uniform | 3 elements | 1,212.5 | 172.5 | 7.03× faster |
| Output reuse: nanmax | 8 × 3, float64 | 1,760.0 | 250.0 | 7.04× faster |
| tile | 1,024 elements | 2,384.5 | 335.0 | 7.12× faster |
| isneginf | 3 elements | 833.5 | 116.0 | 7.19× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,200.0 | 1,000.0 | 7.20× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,200.0 | 1,000.0 | 7.20× faster |
| any | 3 elements | 1,199.5 | 166.5 | 7.20× faster |
| allclose | 1,024 elements | 12,384.5 | 1,716.0 | 7.22× faster |
| Arguments: index memoryview | 8 × 3, float64 | 1,055.0 | 145.0 | 7.28× faster |
| vector norm: ord=2, axis=0 | 8 elements | 1,310.0 | 180.0 | 7.28× faster |
| round | 3 elements | 668.6 | 91.5 | 7.31× faster |
| linspace: array endpoints, axis=1 | 512 samples | 12,335.0 | 1,660.0 | 7.43× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,750.0 | 900.0 | 7.50× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| 2D std reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,800.0 | 900.0 | 7.56× faster |
| sum method: axis=(0,2) | 512 × 4 × 3, float64 | 25,865.0 | 3,420.0 | 7.56× faster |
| zeros like | 3 elements | 687.9 | 90.8 | 7.58× faster |
| linspace: retstep=True | 8 samples | 2,655.0 | 350.0 | 7.59× faster |
| linspace: dtype=bool | 8 samples | 3,070.0 | 400.0 | 7.67× faster |
| prod | 3 elements | 964.0 | 125.5 | 7.68× faster |
| 2D std reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,700.0 | 1,000.0 | 7.70× faster |
| Output reuse: nanmin | 8 × 3, float64 | 1,779.9 | 230.0 | 7.74× faster |
| sum function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 26,510.0 | 3,410.0 | 7.77× faster |
| mean method: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 27,064.9 | 3,460.0 | 7.82× faster |
| sum function: axis=(0,2) | 512 × 4 × 3, float64 | 27,945.0 | 3,570.0 | 7.83× faster |
| mean method: axis=(0,2) | 512 × 4 × 3, float64 | 27,194.9 | 3,440.0 | 7.91× faster |
| linspace: endpoint=False | 8 samples | 2,460.0 | 310.0 | 7.94× faster |
| nansum | 1,024 elements, finite/NaN | 4,431.5 | 557.5 | 7.95× faster |
| 3D vector squared distance | pre-existing rows | 610.1 | 76.5 | 7.98× faster |
| cumsum | 3 elements | 1,069.5 | 133.5 | 8.01× faster |
| mean function: axis=(0,2) | 512 × 4 × 3, float64 | 29,025.0 | 3,585.0 | 8.10× faster |
| 2D std reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 7,300.0 | 900.0 | 8.11× faster |
| indices | 2 × 2 | 1,668.0 | 205.5 | 8.12× faster |
| interp.unordered | 1,024 elements | 44,110.6 | 5,388.0 | 8.19× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=False | 6,550.0 | 800.0 | 8.19× faster |
| Arguments: interp period | 8 elements | 5,900.0 | 715.0 | 8.25× faster |
| Arguments: clip bounds | 8 × 3, float64 | 1,410.0 | 170.0 | 8.29× faster |
| mean function: axis=(0,2), dtype=float64, out | 512 × 4 × 3, float64 | 28,820.0 | 3,435.0 | 8.39× faster |
| 2D vector squared distance | pre-existing rows | 613.4 | 73.0 | 8.40× faster |
| amin | 3 elements | 901.7 | 107.1 | 8.42× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=True | 6,750.0 | 800.0 | 8.44× faster |
| isposinf | 3 elements | 1,042.0 | 123.0 | 8.47× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=False | 6,800.0 | 800.0 | 8.50× faster |
| 2D var reduction | 6 × 9, int64, contiguous, axis 1, keepdims=True | 6,800.0 | 800.0 | 8.50× faster |
| squared distance | 3 elements | 624.3 | 73.1 | 8.54× faster |
| mean | 1,024 elements | 1,896.0 | 221.5 | 8.56× faster |
| 2D var reduction | 6 × 9, bool, contiguous, axis 1, keepdims=True | 7,300.0 | 850.0 | 8.59× faster |
| any | 1,024 elements | 1,441.0 | 165.5 | 8.71× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=False | 7,000.0 | 800.0 | 8.75× faster |
| interp.periodic | 3 elements | 5,688.0 | 650.0 | 8.75× faster |
| amax | 3 elements | 965.8 | 110.0 | 8.78× faster |
| Output reuse: ptp | 8 × 3, float64 | 1,870.0 | 210.0 | 8.90× faster |
| 3D vector batch norm along axis 1 | 512 × 3, float64, contiguous | 6,250.0 | 700.0 | 8.93× faster |
| cumprod | 3 elements | 990.9 | 110.7 | 8.95× faster |
| Output reuse: logical or | 512 × 3, float64 | 1,910.0 | 210.0 | 9.10× faster |
| 2D var reduction | 6 × 9, int64, reversed, axis 1, keepdims=False | 6,400.0 | 700.0 | 9.14× faster |
| 2D var reduction | 6 × 9, bool, reversed, axis 1, keepdims=True | 7,350.0 | 800.0 | 9.19× faster |
| Arguments: count nonzero keepdims | 8 × 3, float64 | 1,840.0 | 200.0 | 9.20× faster |
| cross | 1,024 × 3 | 16,726.5 | 1,810.4 | 9.24× faster |
| sum | 3 elements | 981.6 | 106.1 | 9.25× faster |
| 2D vector length (norm) | pre-existing rows | 746.5 | 80.5 | 9.27× faster |
| roll | 1,024 elements | 4,542.0 | 489.5 | 9.28× faster |
| linalg.norm | 3 elements | 750.2 | 80.4 | 9.33× faster |
| 2D vector distance | pre-existing rows | 1,039.4 | 111.0 | 9.36× faster |
| 3D vector length (norm) | pre-existing rows | 751.5 | 80.1 | 9.38× faster |
| vector norm: ord=-2, axis=0 | 8 elements | 2,365.0 | 250.0 | 9.46× faster |
| fabs | 1,024 elements | 2,171.0 | 227.5 | 9.54× faster |
| 3D vector distance | pre-existing rows | 1,040.0 | 108.9 | 9.55× faster |
| Output reuse: any | 512 × 3, float64 | 4,905.0 | 510.0 | 9.62× faster |
| vector norm: ord=0, axis=0 | 8 elements | 1,640.0 | 170.0 | 9.65× faster |
| clip | 3 elements | 1,345.2 | 138.8 | 9.69× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,400.0 | 650.0 | 9.85× faster |
| vector norm: ord=3, axis=0 | 8 elements | 2,470.0 | 250.0 | 9.88× faster |
| 2D var reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,050.0 | 600.0 | 10.08× faster |
| sort | 1,024 elements, non-monotonic, repeated | 18,733.0 | 1,849.5 | 10.13× faster |
| Output reuse: mean | 8 × 3, float64 | 2,350.0 | 230.0 | 10.22× faster |
| distance | 3 elements | 1,057.0 | 103.3 | 10.23× faster |
| inner | 3 elements | 1,029.5 | 100.5 | 10.24× faster |
| argsort | 1,024 elements, non-monotonic, repeated | 19,818.0 | 1,929.5 | 10.27× faster |
| unique with inverse indices | 8 elements, int64, contiguous | 6,250.0 | 600.0 | 10.42× faster |
| Output reuse: fabs | 512 × 3, float64 | 3,230.0 | 310.0 | 10.42× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=True | 6,300.0 | 600.0 | 10.50× faster |
| mean | 3 elements | 1,678.0 | 159.5 | 10.52× faster |
| 2D std reduction | 6 × 9, float64, contiguous, axis 1, keepdims=False | 6,400.0 | 600.0 | 10.67× faster |
| nansum | 3 elements, finite/NaN | 2,336.5 | 218.5 | 10.69× faster |
| all | 3 elements | 1,188.6 | 110.3 | 10.78× faster |
| unique with inverse indices | 8 elements, int64, reversed | 6,550.0 | 600.0 | 10.92× faster |
| Output reuse: all | 512 × 3, float64 | 5,160.0 | 470.0 | 10.98× faster |
| linspace: array endpoints, axis=1, endpoint=False, retstep=True, dtype=int64 | 8 samples | 8,500.0 | 770.0 | 11.04× faster |
| vector norm: ord=-1, axis=0 | 8 elements | 2,120.0 | 190.0 | 11.16× faster |
| unique with inverse indices | 8 elements, float64, contiguous | 6,900.0 | 600.0 | 11.50× faster |
| unique with inverse indices | 8 elements, float64, reversed | 6,900.0 | 600.0 | 11.50× faster |
| determinant | 3 × 3 | 1,501.5 | 123.4 | 12.17× faster |
| random.randint | 3 elements | 2,961.0 | 240.5 | 12.31× faster |
| Output reuse: std | 8 × 3, float64 | 5,545.0 | 450.0 | 12.32× faster |
| Output reuse: var | 8 × 3, float64 | 5,295.0 | 425.0 | 12.46× faster |
| Output reuse: nansum | 8 × 3, float64 | 2,790.0 | 220.0 | 12.68× faster |
| linalg.det | 3 × 3 | 1,485.7 | 117.1 | 12.69× faster |
| linspace | 3 elements | 2,479.9 | 194.3 | 12.76× faster |
| roll | 3 elements | 4,186.5 | 321.5 | 13.02× faster |
| normalize | 3 elements | 1,163.7 | 88.8 | 13.10× faster |
| mean method: out | 512 × 4 × 3, float64 | 27,390.0 | 2,080.0 | 13.17× faster |
| mean method: dtype=float64 | 512 × 4 × 3, float64 | 27,380.0 | 2,070.0 | 13.23× faster |
| 3D vector normalization | pre-existing rows | 1,186.0 | 88.5 | 13.40× faster |
| mean function: dtype=float64 | 512 × 4 × 3, float64 | 27,810.0 | 2,050.0 | 13.57× faster |
| mean function: out | 512 × 4 × 3, float64 | 29,274.9 | 2,150.0 | 13.62× faster |
| 2D vector normalization | pre-existing rows | 1,190.4 | 87.2 | 13.65× faster |
| tile | 3 elements | 2,056.0 | 148.5 | 13.85× faster |
| Arguments: unique equal nan | 8 elements | 4,995.0 | 360.0 | 13.88× faster |
| unique: return counts | 8 elements | 5,080.0 | 360.0 | 14.11× faster |
| nanmax | 3 elements, finite/NaN | 1,678.0 | 110.5 | 15.19× faster |
| unique: return index, return counts, return inverse | 8 elements | 8,985.0 | 580.0 | 15.49× faster |
| Arguments: var ddof | 8 × 3, float64 | 5,425.0 | 350.0 | 15.50× faster |
| argwhere | 3 elements | 1,707.5 | 109.2 | 15.64× faster |
| Array protocol: contains | 3 int64 elements | 1,012.2 | 64.6 | 15.67× faster |
| linspace: array endpoints, axis=1 | 8 samples | 8,510.0 | 540.0 | 15.76× faster |
| Arguments: std ddof | 8 × 3, float64 | 5,710.0 | 360.0 | 15.86× faster |
| nanmin | 3 elements, finite/NaN | 1,698.5 | 106.0 | 16.02× faster |
| sum function: dtype=float64 | 512 × 4 × 3, float64 | 26,555.0 | 1,625.0 | 16.34× faster |
| sum method: out | 512 × 4 × 3, float64 | 25,880.0 | 1,570.0 | 16.48× faster |
| Arguments: unique options | 8 elements | 8,775.0 | 530.0 | 16.56× faster |
| sum method: dtype=float64 | 512 × 4 × 3, float64 | 26,110.0 | 1,560.0 | 16.74× faster |
| Arguments: std dtype | 8 × 3, float64 | 5,640.0 | 330.0 | 17.09× faster |
| sum function: out | 512 × 4 × 3, float64 | 27,799.9 | 1,610.0 | 17.27× faster |
| Arguments: var dtype | 8 × 3, float64 | 5,355.0 | 305.0 | 17.56× faster |
| Arguments: var correction | 8 × 3, float64 | 5,710.0 | 320.0 | 17.84× faster |
| Arguments: std correction | 8 × 3, float64 | 5,990.0 | 330.0 | 18.15× faster |
| Output reuse: ptp | 512 × 3, float64 | 16,210.0 | 810.0 | 20.01× faster |
| std | 3 elements | 5,156.0 | 219.5 | 23.49× faster |
| unique | 3 elements | 5,300.0 | 207.6 | 25.53× faster |
| isclose | 3 elements | 8,471.5 | 296.5 | 28.57× faster |
| unique: axis=0, return counts | 512 × 2 | 143,055.0 | 4,480.0 | 31.93× faster |
| Arguments: unique nan rows | 8 × 2, NaN-containing rows | 19,795.0 | 600.0 | 32.99× faster |
| unique: axis=0, return index, return counts, return inverse | 512 × 2 | 150,225.0 | 4,515.0 | 33.27× faster |
| unique: axis=0, return index | 8 × 2 | 16,010.0 | 460.0 | 34.80× faster |
| unique: axis=0, return index, return counts, return inverse | 8 × 2 | 23,290.0 | 650.0 | 35.83× faster |
| unique: axis=0, return index | 512 × 2 | 146,970.0 | 4,035.0 | 36.42× faster |
| Arguments: unique nan rows | 512 × 2, NaN-containing rows | 199,289.9 | 5,255.0 | 37.92× faster |
| unique: axis=0, return counts | 8 × 2 | 19,065.0 | 500.0 | 38.13× faster |
| allclose | 3 elements | 10,044.5 | 157.0 | 63.98× faster |
| 3D vector cross product | pre-existing rows | 11,110.0 | 96.5 | 115.13× faster |
| cross | 3 elements | 11,682.0 | 95.1 | 122.84× faster |
| Array protocol: repr | 3 int64 elements | 12,917.0 | 104.2 | 123.96× faster |
| coplanar | 4 points | 13,599.0 | 51.5 | 264.06× faster |
| coplanar | 1,024 points | 725,503.1 | 974.5 | 744.49× faster |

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
